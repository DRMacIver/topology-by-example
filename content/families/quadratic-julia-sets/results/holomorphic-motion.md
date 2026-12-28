---
name: 'Holomorphic dependence of the conjugacies'
status: lean
lean: TopologyByExample.exists_holomorphicMotion_juliaSet
order: 43
---
## Statement

For $c\notin\partial M$ and $\varepsilon>0$ there is an open disc $D$
about $c$ missing $\partial M$ and maps $h_b:J_c\to\mathbb C$ for $b\in D$
which are injective with image $J_b$, satisfy $h_c(x)=x$,
$h_b\circ f_c=f_b\circ h_b$ and $|h_b(x)-x|<\varepsilon$,
and have $b\mapsto h_b(x)$ holomorphic for every $x\in J_c$.

## Proof

Use the [product chart](product.md) on the interior of its disc.
The maps depend jointly continuously on the parameter and the point.

*Finite orbits.* Suppose $f_c^{m+p}(x)=f_c^m(x)$ with $p>0$. For each
$b$ the point $w=h_b(x)$ solves
$$
f_b^{m+p}(w)-f_b^m(w)=0.
$$
The derivative in $w$ is
$((f_b^p)'(f_b^m(w))-1)(f_b^m)'(w)$.
The second factor is nonzero by [expansion](expansion.md), since a
critical point on $J_b$ would make every positive iterate critical there.
The periodic multiplier in the first factor has modulus greater than one,
by iterating to a common multiple of $p$ and the expanding time.
The holomorphic implicit function theorem and continuity of $h_b(x)$
give holomorphy in $b$.

*All orbits.* Apply [holomorphy from dense sections](../../../theorems/holomorphy-dense-sections.md)
using [density of finite orbits](finite-orbits.md). $\blacksquare$
