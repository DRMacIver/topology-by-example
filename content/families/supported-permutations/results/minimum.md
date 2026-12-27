---
name: 'The minimum topology with continuous conjugation'
order: 2
status: lean
lean: TopologyByExample.PointwisePerm.Data.minimum
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Theorem 4.2, arXiv p. 5'
    note: 'The stated minimum there also assumes continuity of translations.'
---
## Statement

The pointwise topology is the coarsest $T_1$ topology on $G$
for which $g\mapsto gsg^{-1}$ is continuous for each fixed $s\in G$.
In particular it is the coarsest Hausdorff group topology.

## Proof

The [group operations](../values/group.md) are continuous
in the pointwise topology. Consider any $T_1$ topology with the
stated continuity property. For any $s,t\in G$ the test
$$
(gsg^{-1})t\ne t(gsg^{-1})
$$
defines an open set. Indeed, conjugating $t$ by $gsg^{-1}$ is a
composition of two continuous maps, and we ask that its value
avoid the closed singleton $\{t\}$.

Fix $f\in G$ and $x\in I$. Choose a five-element set $H\subseteq I$.
For each $y,z\in H$ with $x,y,z$ distinct use the test with
$s=(x\,y)$ and $t=(f(x)\,f(z))$. All tests hold at $f$, since
two transpositions sharing just one endpoint fail to commute.

Suppose $g(x)\ne f(x)$. Choose $y\in H$ avoiding $x$ and
$g^{-1}(f(x))$. Then choose $z\in H$ avoiding $x,y$ and the
two preimages under $f$ of $g(x),g(y)$. Now the transpositions
$(g(x)\,g(y))$ and $(f(x)\,f(z))$ have disjoint supports, so
$g$ fails their test. Thus finitely many open conditions force
$g(x)=f(x)$, as required. $\blacksquare$
