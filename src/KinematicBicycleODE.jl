module KinematicBicycleODE

using StaticArrays

const nx = 4    # number of states
const nu = 2    # number of inputs

struct Model
    lf
    lr
end


"""
x = [y, ψ, v]
- y - position in the global frame
- ψ - yaw angle
- v - longitudinal velocity
- δ - steering angle

u = [a, δ]
- a     - longitudinal acceleration
- dδ/dt - steering angle

"""
function f(model, x, u)
    β = atan(model.lr / (model.lf + model.lr) * tan(x[4]))

    return @SVector [
        x[3] * sin(x[2] + β),
        x[3] / model.lr * sin(β),
        u[1],
        u[2]
    ]
end


end # module KinematicBicycleODE
