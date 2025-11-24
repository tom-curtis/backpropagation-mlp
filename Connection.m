classdef Connection
    properties
        fromNode
        toNode 
        weight
    end

    methods
        function obj = Connection(fromNode, toNode, weight)
            if nargin > 0
                obj.fromNode = fromNode;
                obj.toNode   = toNode;
                obj.weight   = weight;
            end
        end
    end
end

