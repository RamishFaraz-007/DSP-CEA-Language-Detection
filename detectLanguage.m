function [language, report] = detectLanguage(features)

frenchScore = 0;
englishScore = 0;

if features.zcr < 0.12
    frenchScore = frenchScore + 1;
else
    englishScore = englishScore + 1;
end

if features.zcrVar < 0.013
    frenchScore = frenchScore + 1;
else
    englishScore = englishScore + 1;
end

if features.spectralCentroid < 2400
    frenchScore = frenchScore + 1;
else
    englishScore = englishScore + 1;
end

if features.centroidStd < 1100
    frenchScore = frenchScore + 1;
else
    englishScore = englishScore + 1;
end

if features.rolloff < 3500
    frenchScore = frenchScore + 1;
else
    englishScore = englishScore + 1;
end

if features.b3r > 0.22
    frenchScore = frenchScore + 5;
else
    englishScore = englishScore + 5;
end

if frenchScore > englishScore
    language = 'French';
else
    language = 'English';
end

report = sprintf(['ZCR: %.4f | ZCR Var: %.5f\n' ...
                  'Centroid: %.1f Hz | Centroid Std: %.1f\n' ...
                  'Rolloff: %.1f Hz | Mid-Band Energy: %.3f\n' ...
                  'English Score: %d | French Score: %d\n' ...
                  'Detected Language: %s'], ...
                  features.zcr, features.zcrVar, ...
                  features.spectralCentroid, features.centroidStd, ...
                  features.rolloff, features.b3r, ...
                  englishScore, frenchScore, language);
end
