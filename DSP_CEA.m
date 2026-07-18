classdef DSP_CEA < matlab.apps.AppBase

    properties (Access = public)
        UIFigure        matlab.ui.Figure
        HeaderLabel     matlab.ui.control.Label
        MembersLabel    matlab.ui.control.Label
        PanelAnalysis   matlab.ui.container.Panel
        BtnLoadSpeech   matlab.ui.control.Button
        LblSpeechFile   matlab.ui.control.Label
        BtnDetectLang   matlab.ui.control.Button
        TxtReport       matlab.ui.control.TextArea
        AxesSpeech      matlab.ui.control.UIAxes
        AxesSpectrum    matlab.ui.control.UIAxes
        PanelConv       matlab.ui.container.Panel
        BtnLoadSig1     matlab.ui.control.Button
        LblSig1         matlab.ui.control.Label
        BtnLoadSig2     matlab.ui.control.Button
        LblSig2         matlab.ui.control.Label
        BtnConvolve     matlab.ui.control.Button
        BtnPlay         matlab.ui.control.Button
        BtnSave         matlab.ui.control.Button
        AxesConv        matlab.ui.control.UIAxes
    end

    properties (Access = private)
        SpeechSignal
        SpeechFs
        SpeechFile = ''
        Signal1File = ''
        Signal2File = ''
        ConvOutput
        ConvFs
    end

    methods (Access = private)

        function buildUI(app)
            app.UIFigure = uifigure('Name', 'DSP Complex Engineering Activity', ...
                'Position', [100 80 980 720], 'Color', [0.13 0.13 0.18]);

            app.HeaderLabel = uilabel(app.UIFigure, ...
                'Text', 'DSP Complex Engineering Activity', ...
                'Position', [20 680 940 28], ...
                'FontSize', 16, 'FontWeight', 'bold', ...
                'FontColor', [0.2 0.8 1], 'HorizontalAlignment', 'center');

            app.MembersLabel = uilabel(app.UIFigure, ...
                'Text', '  Ramish Faraz (230660)  ', ...
                'Position', [20 655 940 22], ...
                'FontSize', 12, 'FontColor', [0.9 0.75 0.2], ...
                'HorizontalAlignment', 'center');

            app.PanelAnalysis = uipanel(app.UIFigure, ...
                'Title', ' Speech Analysis & Language Detection', ...
                'Position', [15 340 950 305], ...
                'BackgroundColor', [0.17 0.17 0.23], ...
                'ForegroundColor', [0.85 0.85 0.85], ...
                'FontSize', 12, 'FontWeight', 'bold');

            app.BtnLoadSpeech = uibutton(app.PanelAnalysis, 'push', ...
                'Text', 'Load Speech', ...
                'Position', [15 250 140 32], ...
                'ButtonPushedFcn', @(~,~) app.loadSpeech(), ...
                'BackgroundColor', [0.2 0.5 0.8], 'FontColor', 'white', 'FontWeight', 'bold');

            app.LblSpeechFile = uilabel(app.PanelAnalysis, ...
                'Text', 'No file loaded', ...
                'Position', [165 250 400 32], ...
                'FontColor', [0.7 0.7 0.7]);

            app.BtnDetectLang = uibutton(app.PanelAnalysis, 'push', ...
                'Text', 'Detect Language', ...
                'Position', [15 208 160 32], ...
                'ButtonPushedFcn', @(~,~) app.runDetection(), ...
                'BackgroundColor', [0.2 0.65 0.35], 'FontColor', 'white', 'FontWeight', 'bold');

            app.TxtReport = uitextarea(app.PanelAnalysis, ...
                'Value', {'Results will appear here...'}, ...
                'Position', [15 15 310 185], ...
                'Editable', 'off', ...
                'BackgroundColor', [0.1 0.1 0.14], ...
                'FontColor', [0.6 1 0.6], 'FontSize', 11);

            app.AxesSpeech = uiaxes(app.PanelAnalysis, ...
                'Position', [340 15 290 230], ...
                'BackgroundColor', [0.1 0.1 0.14], ...
                'XColor', [0.7 0.7 0.7], 'YColor', [0.7 0.7 0.7]);
            title(app.AxesSpeech, 'Waveform', 'Color', 'w');
            xlabel(app.AxesSpeech, 'Samples'); ylabel(app.AxesSpeech, 'Amplitude');

            app.AxesSpectrum = uiaxes(app.PanelAnalysis, ...
                'Position', [645 15 290 230], ...
                'BackgroundColor', [0.1 0.1 0.14], ...
                'XColor', [0.7 0.7 0.7], 'YColor', [0.7 0.7 0.7]);
            title(app.AxesSpectrum, 'Frequency Spectrum', 'Color', 'w');
            xlabel(app.AxesSpectrum, 'Frequency (Hz)'); ylabel(app.AxesSpectrum, 'Magnitude');

            app.PanelConv = uipanel(app.UIFigure, ...
                'Title', ' Signal Convolution', ...
                'Position', [15 15 950 315], ...
                'BackgroundColor', [0.17 0.17 0.23], ...
                'ForegroundColor', [0.85 0.85 0.85], ...
                'FontSize', 12, 'FontWeight', 'bold');

            app.BtnLoadSig1 = uibutton(app.PanelConv, 'push', ...
                'Text', 'Load Signal 1', ...
                'Position', [15 265 145 30], ...
                'ButtonPushedFcn', @(~,~) app.loadSignal1(), ...
                'BackgroundColor', [0.5 0.3 0.75], 'FontColor', 'white', 'FontWeight', 'bold');

            app.LblSig1 = uilabel(app.PanelConv, ...
                'Text', 'Signal 1: not loaded', ...
                'Position', [170 265 360 30], 'FontColor', [0.7 0.7 0.7]);

            app.BtnLoadSig2 = uibutton(app.PanelConv, 'push', ...
                'Text', 'Load Signal 2', ...
                'Position', [15 228 145 30], ...
                'ButtonPushedFcn', @(~,~) app.loadSignal2(), ...
                'BackgroundColor', [0.5 0.3 0.75], 'FontColor', 'white', 'FontWeight', 'bold');

            app.LblSig2 = uilabel(app.PanelConv, ...
                'Text', 'Signal 2: not loaded', ...
                'Position', [170 228 360 30], 'FontColor', [0.7 0.7 0.7]);

            app.BtnConvolve = uibutton(app.PanelConv, 'push', ...
                'Text', 'Convolve', ...
                'Position', [15 188 130 32], ...
                'ButtonPushedFcn', @(~,~) app.runConvolution(), ...
                'BackgroundColor', [0.8 0.4 0.1], 'FontColor', 'white', 'FontWeight', 'bold');

            app.BtnPlay = uibutton(app.PanelConv, 'push', ...
                'Text', 'Play Output', ...
                'Position', [155 188 130 32], ...
                'ButtonPushedFcn', @(~,~) app.playOutput(), ...
                'BackgroundColor', [0.15 0.6 0.5], 'FontColor', 'white', 'FontWeight', 'bold');

            app.BtnSave = uibutton(app.PanelConv, 'push', ...
                'Text', 'Save Output', ...
                'Position', [295 188 130 32], ...
                'ButtonPushedFcn', @(~,~) app.saveOutput(), ...
                'BackgroundColor', [0.3 0.3 0.6], 'FontColor', 'white', 'FontWeight', 'bold');

            app.AxesConv = uiaxes(app.PanelConv, ...
                'Position', [15 15 920 165], ...
                'BackgroundColor', [0.1 0.1 0.14], ...
                'XColor', [0.7 0.7 0.7], 'YColor', [0.7 0.7 0.7]);
            title(app.AxesConv, 'Convolved Output', 'Color', 'w');
            xlabel(app.AxesConv, 'Samples'); ylabel(app.AxesConv, 'Amplitude');
        end

        function loadSpeech(app)
            [f, p] = uigetfile({'*.wav;*.mp3;*.flac;*.ogg', 'Audio Files'}, 'Select Speech File');
            if isequal(f, 0), return; end
            app.SpeechFile = fullfile(p, f);
            [app.SpeechSignal, app.SpeechFs] = loadAudio(app.SpeechFile);
            app.LblSpeechFile.Text = f;

            plot(app.AxesSpeech, app.SpeechSignal, 'Color', [0.2 0.7 1], 'LineWidth', 0.8);

            N = length(app.SpeechSignal);
            S = abs(fft(app.SpeechSignal));
            S = S(1:floor(N/2));
            freqs = (0:floor(N/2)-1) * (app.SpeechFs / N);
            plot(app.AxesSpectrum, freqs, S, 'Color', [1 0.5 0.1], 'LineWidth', 0.8);

            app.TxtReport.Value = {'Speech loaded successfully.', ...
                sprintf('Sample Rate: %d Hz', app.SpeechFs), ...
                sprintf('Duration: %.2f s', N / app.SpeechFs)};
        end

        function runDetection(app)
            if isempty(app.SpeechSignal)
                uialert(app.UIFigure, 'Please load a speech file first.', 'No Signal');
                return;
            end
            features = extractFeatures(app.SpeechSignal, app.SpeechFs);
            [lang, report] = detectLanguage(features);

            lines = strsplit(report, '\n');
            lines{end+1} = '';
            if strcmp(lang, 'French')
                lines{end+1} = '>>> Detected: FRENCH <<<';
            else
                lines{end+1} = '>>> Detected: ENGLISH <<<';
            end
            app.TxtReport.Value = lines;
        end

        function loadSignal1(app)
            [f, p] = uigetfile({'*.wav;*.mp3;*.flac;*.ogg', 'Audio Files'}, 'Select Signal 1');
            if isequal(f, 0), return; end
            app.Signal1File = fullfile(p, f);
            app.LblSig1.Text = ['Signal 1: ' f];
        end

        function loadSignal2(app)
            [f, p] = uigetfile({'*.wav;*.mp3;*.flac;*.ogg', 'Audio Files'}, 'Select Signal 2');
            if isequal(f, 0), return; end
            app.Signal2File = fullfile(p, f);
            app.LblSig2.Text = ['Signal 2: ' f];
        end

        function runConvolution(app)
            if isempty(app.Signal1File) || isempty(app.Signal2File)
                uialert(app.UIFigure, 'Load both signals before convolving.', 'Missing Signal');
                return;
            end
            [app.ConvOutput, app.ConvFs] = performConvolution(app.Signal1File, app.Signal2File);
            plot(app.AxesConv, app.ConvOutput, 'Color', [0.4 1 0.4], 'LineWidth', 0.7);
            title(app.AxesConv, sprintf('Convolved Output (%d samples)', length(app.ConvOutput)), 'Color', 'w');
        end

        function playOutput(app)
            if isempty(app.ConvOutput)
                uialert(app.UIFigure, 'No convolved output to play.', 'Nothing to Play');
                return;
            end
            sound(app.ConvOutput, app.ConvFs);
        end

        function saveOutput(app)
            if isempty(app.ConvOutput)
                uialert(app.UIFigure, 'No convolved output to save.', 'Nothing to Save');
                return;
            end
            [f, p] = uiputfile('convolved_output.wav', 'Save Convolved Audio');
            if isequal(f, 0), return; end
            audiowrite(fullfile(p, f), app.ConvOutput, app.ConvFs);
            uialert(app.UIFigure, ['Saved: ' f], 'Saved');
        end

    end

    methods (Access = public)
        function app = DSP_CEA()
            buildUI(app);
            app.UIFigure.Visible = 'on';
        end
    end
end