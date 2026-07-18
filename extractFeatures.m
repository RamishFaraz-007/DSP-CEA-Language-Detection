function features = extractFeatures(signal, fs)

N = length(signal);
frameLen = round(0.025 * fs);
hop = round(0.010 * fs);

zcrVals = [];
centVals = [];

for start = 1:hop:(N - frameLen)
    frame = signal(start:start+frameLen-1);
    if sum(frame.^2) < 1e-6
        continue;
    end
    zcrVals(end+1) = sum(abs(diff(sign(frame)))) / (2 * frameLen);
    spec = abs(fft(frame));
    spec = spec(1:floor(frameLen/2));
    fq = (0:floor(frameLen/2)-1) * (fs / frameLen);
    centVals(end+1) = sum(fq(:) .* spec(:)) / (sum(spec) + eps);
end

features.zcr = mean(zcrVals);
features.zcrVar = var(zcrVals);
features.spectralCentroid = mean(centVals);
features.centroidStd = std(centVals);

spectrum = abs(fft(signal));
spectrum = spectrum(1:floor(N/2));
freqs = (0:floor(N/2)-1) * (fs / N);
cumSpec = cumsum(spectrum);
rolloffIdx = find(cumSpec >= 0.85 * cumSpec(end), 1);
features.rolloff = freqs(rolloffIdx);

features.energy = sum(signal.^2) / N;

minLag = round(fs / 400);
maxLag = round(fs / 70);
ac = xcorr(signal, 'coeff');
ac = ac(N:end);
[~, lagIdx] = max(ac(minLag:maxLag));
features.pitch = fs / (minLag + lagIdx - 1);

b3mask = freqs >= 1500 & freqs < 3000;
features.b3r = sum(spectrum(b3mask)) / (sum(spectrum) + eps);

end
