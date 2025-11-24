classdef ActivationFunction
    properties
        name
        fHandle
        dfHandle
    end

    methods
        function obj = ActivationFunction(name, fHandle, dfHandle)
            obj.name    = name;
            obj.fHandle = fHandle;
            obj.dfHandle = dfHandle;
        end

        function a = apply(obj, z)
            a = obj.fHandle(z);
        end

        function d = applyDerivative(obj, a)
            d = obj.dfHandle(a);
        end
    end
end
