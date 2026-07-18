
function[signal,fs]=loadAudio(filepath)
 
[signal,fs]=audioread(filepath);
 
if size(signal, 2)==2
    signal=mean(signal,2);
end
 
signal=signal/max(abs(signal));
end