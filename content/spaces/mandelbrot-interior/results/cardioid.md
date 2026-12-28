---
name: 'The main cardioid'
status: lean
lean: TopologyByExample.connectedComponentIn_interior_mandelbrotSet_zero
order: 1
---
## Statement

The component of $0$ in $U$ is
$$
\left\{\frac{\lambda}{2}-\frac{\lambda^2}{4}:|\lambda|<1\right\}.
$$

## Proof

A fixed point of multiplier $\lambda$ must be $\lambda/2$, since $f_c'(z)=2z$.
The fixed point equation gives $c=\lambda/2-\lambda^2/4$. Conversely this parameter
has the indicated fixed point. The inverse multiplier map is holomorphic and
injective on $|\lambda|<1$, since two distinct multipliers giving the same parameter
would sum to $2$. The multiplier chart theorem identifies its image with the whole
interior component through its value at zero. $\blacksquare$
