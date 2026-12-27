---
name: 'Two moving targets on every Julia set'
status: lean
lean: TopologyByExample.exists_repelling_julia_targets
order: 36
---
## Statement

Every parameter has a neighbourhood on which one can choose
holomorphically a repelling periodic point $g(c)$ of period one
or two. Both $g(c)$ and $-g(c)$ lie on $J_c$ and they are distinct.

## Proof

For $|c|>1/4$ the fixed points are simple and their product is $c$,
so at least one has modulus greater than $1/2$. Continue this root
of $z^2-z+c=0$ by the quadratic formula. Its multiplier $2z$
keeps modulus greater than one nearby.

Otherwise $|c+1|>1/4$. The two roots of
$z^2+z+c+1=0$ are distinct, since coincidence would give $c=-3/4$.
They are exchanged by $f_c$, since $f_c(z)=-1-z$ on these roots.
The multiplier of the second iterate is $4(c+1)$ and has modulus
greater than one. Again a local square root gives a holomorphic choice.

Repelling points are on $J_c$. Indeed on a closed disc of radius
$r>0$ contained in $K_c$, the first derivatives of all iterates at
its centre have modulus at most $\max(2,|c|)/r$ by the escape bound and
Cauchy's estimate. At a repelling point the return multipliers grow
without bound. A repelling cycle avoids $0$, and
$f_c(-g(c))=f_c(g(c))$ puts the distinct negative point on $J_c$ by
complete invariance. $\blacksquare$
