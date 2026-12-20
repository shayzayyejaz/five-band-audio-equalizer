% Sampling frequency
fs = 44100;   

% Input test signal  
audio_in = audioread('input.wav');

% Band 1 (Lowpass filter, cutoff 250 Hz)
Fc1 = 250;  
[b1,a1] = butter(10, Fc1/(fs/2),'low');
y1 = filter(b1,a1,audio_in);
freqz(b1,a1,512,fs);
title('Magnitude Response - Lowpass');  
figure, phasez(b1,a1,512,fs);
title('Phase Response - Lowpass');   
% figure, zplane(b1,a1);
% title('Pole Zero Plot - Lowpass');

% Band 2 (Bandpass filter, 250 Hz - 1 kHz)
Fpass1 = 250;
Fpass2 = 1000;
[b2,a2] = butter(10, [Fpass1 Fpass2]/(fs/2),'bandpass');
y2 = filter(b2,a2,audio_in);
freqz(b2,a2,512,fs);
title('Magnitude Response - Bandpass (250Hz - 1kHz)');
figure, phasez(b2,a2,512,fs);
title('Phase Response - Bandpass (250Hz - 1kHz)');  
% figure, zplane(b2,a2);
% title('Pole Zero Plot - Bandpass (250Hz - 1kHz)');

% Band 3 (Bandpass filter, 1 kHz - 4 kHz)
Fpass1 = 1000;
Fpass2 = 4000;
[b3,a3] = butter(10, [Fpass1 Fpass2]/(fs/2),'bandpass');
y3 = filter(b3,a3,audio_in); 
freqz(b3,a3,512,fs);
title('Magnitude Response - Bandpass (1kHz - 4kHz)');
figure, phasez(b3,a3,512,fs); 
title('Phase Response - Bandpass (1kHz - 4kHz)');
% figure, zplane(b3,a3);  
% title('Pole Zero Plot - Bandpass (1kHz - 4kHz)');

% Band 4 (Bandpass filter, 4 kHz - 8 kHz)  
Fpass1 = 4000;
Fpass2 = 8000;
[b4,a4] = butter(10, [Fpass1 Fpass2]/(fs/2),'bandpass');
y4 = filter(b4,a4,audio_in);
freqz(b4,a4,512,fs);
title('Magnitude Response - Bandpass (4kHz - 8kHz)');  
figure, phasez(b4,a4,512,fs);
title('Phase Response - Bandpass (4kHz - 8kHz)');
% figure, zplane(b4,a4);
% title('Pole Zero Plot - Bandpass (4kHz - 8kHz)');

% Band 5 (Bandpass filter, 8 kHz - 19 kHz)
Fpass1 = 8000;
Fpass2 = 19000; 
[b5,a5] = butter(10, [Fpass1 Fpass2]/(fs/2),'bandpass'); 
y5 = filter(b5,a5,audio_in);
freqz(b5,a5,512,fs);
title('Magnitude Response - Bandpass (8kHz - 19kHz)');
figure, phasez(b5,a5,512,fs);
title('Phase Response - Bandpass (8kHz - 19kHz)');
% figure, zplane(b5,a5);   
% title('Pole Zero Plot - Bandpass (8kHz - 19kHz)');

figure;
zplane(b1,a1); title('Pole Zero Plot - Band 1');
zplane(b2,a2); title('Pole Zero Plot - Band 2'); 
zplane(b3,a3); title('Pole Zero Plot - Band 3');
zplane(b4,a4); title('Pole Zero Plot - Band 4');
zplane(b5,a5); title('Pole Zero Plot - Band 5');