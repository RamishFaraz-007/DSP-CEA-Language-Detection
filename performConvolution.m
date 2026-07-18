function [convOut, fs] = performConvolution(file1, file2)

[sig1, fs1] = loadAudio(file1);
[sig2, fs2] = loadAudio(file2);

if fs1 ~= fs2
    sig2 = resample(sig2, fs1, fs2);
end

fs = fs1;

convOut = conv(sig1, sig2);

convOut = convOut / max(abs(convOut) + eps);

end
