---
name: 'A deformation onto one representative per component'
order: 2
status: lean
lean: TopologyByExample.WeakProduct.Switch.strong_deformation
---
## Statement

Suppose $G$ is contractible and fix $x\in M(G,I,L)$. Put
$a_i=x_i$ if $x_i\in G$ and $a_i=1$ otherwise. The subspace
of tuples with entries in $\{a_i,\star\}$ is a strong deformation
retract.

## Proof

The sequence $(a_i)$ is $1$ off the finite set $S(x)$. For each
tuple $y$ we may therefore replace every active entry by $a_i$
while keeping all inactive entries equal to $\star$, and remain in
$M(G,I,L)$. This selects the unique representative with active
set equal to that of $y$.

Choose a contraction $H_t$ of $G$ from the identity map to a
constant map. At time $t$ leave $\star$ fixed and send each
active entry $g$ at $i$ to
$$
H_t(g)\,H_t(a_i)^{-1}a_i.
$$
This fixes $a_i$ throughout and ends at $a_i$. The support of the
result is contained in $S(x)\cup S(y)$, and each coordinate is
continuous in $t$ and $y$ since the two summands are clopen.
Hence this is the required deformation. By the
[component criterion](components.md) the retract has exactly one point in
each component. $\blacksquare$
