---
name: 'The second component'
status: lean
lean: TopologyByExample.connectedComponentIn_interior_mandelbrotSet_neg_one
order: 2
---
## Statement

The component of $-1$ in $U$ is the disc $B(-1,1/4)$.

## Proof

The factorisation
$$
f_c^2(z)-z=(z^2-z+c)(z^2+z+c+1)
$$
exhibits the two-cycle equation. For $|\lambda|<1$ and $c=-1+\lambda/4$, the second
factor has two distinct roots $z,w$ with sum $-1$. Each maps to the other and
the multiplier is $4zw=4(c+1)=\lambda$. The inverse multiplier map is thus
$\lambda\mapsto-1+\lambda/4$. By the multiplier chart theorem its image is the entire
interior component through $-1$. $\blacksquare$
