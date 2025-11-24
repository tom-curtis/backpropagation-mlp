classdef Node
    properties
        activationFunction
        incomingConnections
        outgoingConnections
        layerIndex
        activation
        delta
    end

    methods
        function obj = Node(activationFunction, layerIndex)
            if nargin > 0
                obj.activationFunction = activationFunction;
                obj.layerIndex = layerIndex;
            end
            obj.incomingConnections = [];
            obj.outgoingConnections = [];
            obj.activation = 0;
            obj.delta = 0;
        end

        function obj = addIncoming(obj, connIndex)
            obj.incomingConnections(end+1) = connIndex;
        end

        function obj = addOutgoing(obj, connIndex)
            obj.outgoingConnections(end+1) = connIndex;
        end
    end
end
