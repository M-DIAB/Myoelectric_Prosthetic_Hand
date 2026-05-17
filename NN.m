hiddenLayerSize = 10;
net = patternnet(hiddenLayerSize);


% Set up Division of Data for Training, Validation, Testing
net.divideParam.trainRatio = 90/100;
net.divideParam.valRatio = 5/100;
net.divideParam.testRatio = 5/100;

net.inputs{1}.processFcns={};
net.outputs{2}.processFcns={};
net.layers{1}.transferFcn='tansig';
net.layers{2}.transferFcn='softmax';
% Train the Network
[net,tr] = train(net,inputs,targets);
