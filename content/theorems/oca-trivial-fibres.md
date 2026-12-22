---
name: 'Under $\mathsf{OCA}$ the indices of fibres of size at most one form a $G_\delta$'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.OpenColouring.isGδ_trivial_fibres
concerns:
  properties: [regular, t2, countable-spread, connected, separable, metrizable]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md).
Let $f:X\to Y$ send closed sets to closed sets, where $X$ is
[regular](../properties/regular.md) and [Hausdorff](../properties/t2.md)
with [countable spread](../properties/countable-spread.md), and $Y$
is a [separable](../properties/separable.md) metric space. If every
nonempty fibre is [connected](../properties/connected.md), then the
set of $y\in Y$ with at most one preimage is a $G_\delta$.

## Proof

Let $E$ index fibres with at least two points. By connectedness
each has at least three points. For $y\in E$ choose pairwise
disjoint closed sets $A_y^1,A_y^2,A_y^3$ whose interiors meet
its fibre, and put $F_y^i=f[A_y^i]$.

Fix $i$. Code $y$ by its position in $Y$ and the sequence of bits
recording which members of a countable base miss $F_y^i$.
On this separable metrizable set of codes the relation
$y\notin F_z^i$ and $z\notin F_y^i$ is symmetric and open. Each
miss is witnessed by a basic set and a bit. An uncountable set
of pairwise related codes would give an uncountable discrete
subspace of $X$ by choosing one lift in each corresponding
$\operatorname{int} A_y^i$. Thus open colouring gives countably
many classes on each of which $y\in F_z^i$ or $z\in F_y^i$.

Refine the three covers together. Within each resulting class
put $H_y=\bigcup_{i<j}(F_y^i\cap F_y^j)$. By majority,
$y\in H_z$ or $z\in H_y$. Choose a countable dense subset of
the class. Either its closed sets $H_y$ cover the class or a
missed member $z$ has $H_z$ containing the dense subset and
therefore covering the class. Every $H_y$ lies in $E$ by
disjointness of the closed sets upstairs. Thus $E$ is a countable
union of closed sets. $\blacksquare$
