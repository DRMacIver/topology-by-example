---
name: Small based loops and torsion in finite-dimensional aspherical spaces
kind: general
concerns:
  properties: [finite-dimensional, aspherical, semilocally-simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_closed_specialisations
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose each point specialises to a closed point, and each closed
point and closed discrete set missing it have disjoint open
neighbourhoods. Then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x\in X$ and give its path component $Y$ the topology generated
by path components of open sets of $X$. Write $q:Y\to X$ for the
inclusion. As in the [path refinement argument](aspherical-refined-path-torsion.md),
$Y$ is locally path connected, has the same fundamental group at $x$
and is aspherical. Small loops based at any $y\in Y$ contract in
$Y$, since their projections contract in $X$ and the homotopies
lift back to $Y$. The universal path cover of $Y$ therefore exists.
Its total space is simply connected and aspherical, hence
[acyclic](simply-connected-aspherical-implies-acyclic.md).

Write $\dim X\le n$. The [periodic chain argument](acyclic-covering-dimension-torsion.md)
for an element of finite order needs a finite family of open sets
in $Y$ refining covering charts, of multiplicity at most $n+1$,
covering just the union $K$ of the projections of finitely many
singular simplices through degree $n+1$. The set $K$ is compact.
Moreover $\overline{q(K)}$ is compact, since each simplex has
compact metrizable domain and its projection to $X$ has
[image with compact closure](compact-closures-of-sequential-images.md).

Choose an open covering chart $W_y$ about each $y\in Y$. For each
$z\in X$ we find an open neighbourhood $V_z$ in $X$ and a chart $W$
such that $K\cap q^{-1}(V_z)\subseteq W$. Choose a closed specialisation
$p$ of $z$. If $p$ belongs to the component, take its chart. Whenever
$q(b)$ specialises to $p$, the two points can be joined inside any
open neighbourhood of $p$ by a path taking only those two values.
Hence $b$ belongs to this chart by the definition of the topology
on $Y$. If $p$ lies outside the component, no such $b$ exists and
we take any chart.

Now $q(K\setminus W)$ is compact. Each of its points specialises
to a closed point distinct from $p$. Separate those two closed
points by disjoint open sets. The open set about the second also
contains the original point. Finitely many such sets cover
$q(K\setminus W)$, so the intersection of their counterparts about
$p$ is the desired $V_z$. It contains $z$ because $z$ specialises to $p$.

Cover $\overline{q(K)}$ by finitely many of the $V_z$, adjoin the
complement of this closure and shrink the cover to multiplicity at
most $n+1$. Discard the member belonging to the complement, pull
the remaining sets back to $Y$ and intersect each with its chosen
chart. They still cover $K$. Lifting them to the universal cover
gives the invariant open sets with equivariant sheet labels needed
in the chain argument. It excludes every nonidentity element of
finite order. $\blacksquare$
