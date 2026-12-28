---
name: Compact Hausdorff tests in a two-point extension
kind: general
concerns:
  properties: [countable, t1, compact, t2]
  operators: [two-open-points]
  spaces: [pseudocircle]
status: lean
lean: TopologyByExample.TwoOpenPoints.recolour
---
## Statement

Let $X$ be a [countable](../properties/countable.md)
[$T_1$](../properties/t1.md) space and fix distinct points $x,y$.
In the [extension by two isolated points](../operators/two-open-points.md)
$E_2(X)$, the subspace on $x,y,b_0,b_1$ is a copy of the
[pseudocircle](../spaces/pseudocircle/index.md) $P$.
Let $i:P\to E_2(X)$ be the inclusion, with $i(a_0)=x$ and $i(a_1)=y$.

For every continuous map $f:Z\to E_2(X)$ from a compact Hausdorff
space there is a continuous $g:Z\to P$ such that $g(z)=p$ whenever
$f(z)=i(p)$.

## Proof

The set $C=f^{-1}(X)$ is closed in $Z$, hence compact Hausdorff.
The fibres of $f$ over points of $X$ are pairwise disjoint closed
sets covering $C$. By [Sierpiński's theorem](sierpinski-theorem.md)
every connected component of $C$ meets just one of these fibres.

Each point of $f^{-1}(x)$ therefore has a clopen neighbourhood in
$C$ missing $f^{-1}(y)$. Indeed the
[intersection of all its clopen neighbourhoods](compact-t2-component-quasi-component.md)
is its component, so compactness of $f^{-1}(y)$ gives a finite
intersection missing that fibre. A finite union of such neighbourhoods
covers $f^{-1}(x)$ by compactness. Write $A$ for this union.

Send $A$ to $a_0$, $C\setminus A$ to $a_1$, and each $f^{-1}(b_j)$
to $b_j$. This preserves the prescribed values. Each upper point
has open preimage, and both lower points have closed preimages.
These conditions give continuity since every open set containing
either lower point contains both upper points. $\blacksquare$
