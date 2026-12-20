clear R
N = 32; 

% Construct orthogonal matrix R, 
for i = 0:(N-1)
    for j = 0:(N-1)
        for k = 0:(N-1)
            R(i + 1, j + 1, k + 1) = sqrt(1/N)*cos((2*j+1)*i*k*pi/(2*N)); % trigonometric basis functions
            if 0 < i
                R(i + 1, j + 1, k +1) = sqrt(2) * R(i + 1, j + 1);
            end
        end
    end
end
figure, surf(R);

im = imload('/Users/artemlenskiy/Desktop/cifar-10-batches-mat/cifar10Test/airplane/image45.png');
f = double(lab6_image);
F = R * f * R'; % Find DCT coefficients
% Remove some high-frequency coefficients 
for i = 1:size(F,1)
    for j = 1:size(F,2)
        if(100 < i+j)
            F(i,j) = 0; % Set to zero high freq. coefficients
        end
    end
end

M = F(2,6) * R(:,2) * R(6,:);
figure, surf(M);
% M = zeros(N,N);
% M(1,:) = ones(1, N);
c1st = R' * M * R;
figure, surf(c1st);
f_ = R' * F * R; % Calculate inversre DCT, based on low-pass components 
mse = sum(sum((f - f_).^2))/(N^2);
PSNR = 20*log(max(max(f))/(sqrt(mse)))/log(10);
disp(['PSNR: ', num2str(PSNR)]);
figure, imshow(uint8(f)), title('Original image');
figure, imshow(uint8(f_)), title('Reconstructed image');

figure, surf(uint8(f)), title('Original image');
figure, surf(uint8(f_)), title('Reconstructed image');



