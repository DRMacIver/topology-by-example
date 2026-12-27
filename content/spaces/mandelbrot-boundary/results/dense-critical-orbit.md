---
name: 'A generic critical orbit fills the Julia set densely'
status: lean
lean: TopologyByExample.MandelbrotBoundary.residual_dense_critical_orbit
order: 35
---
## Statement

For a residual set of $c\in B$,
$$
\overline{\{f_c^n(0):n\ge0\}}=K_c.
$$

## Proof

Use the relation $R=\{(c,f_c^n(0)):c\in B,\ n\ge0\}$.
Meeting an open subset of the dynamical plane is an open condition
on its fibres, by continuity of every iterate in the parameter.
Thus [closure commutes with taking the fibre](../../../theorems/closure-of-generic-fibres.md)
for a residual set of parameters.

Exclude $1/4$ and the parameters at which the orbit reaches a fixed
point. The latter form a countable set, since $f_c^{n+1}(0)=f_c^n(0)$
is a nontrivial polynomial equation for each $n$. These exceptions
are meagre by [perfection](perfect.md). For every remaining parameter
the [prescribed visit theorem](critical-visits.md) puts $\{c\}\times J_c$
in $\overline R$. The approximating parameters belong to $B$ by
[fixed landing](fixed-landing.md).

Finally $J_c=K_c$ on a [residual set](empty-interior.md), and at
every boundary parameter the critical orbit lies in the closed set
$K_c$. Intersect the residual sets to get both inclusions. $\blacksquare$
