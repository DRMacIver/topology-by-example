---
name: 'Paracompactness from finite cover control near image points'
kind: general
concerns:
  properties: [pseudometrizable, paracompact]
status: lean
lean: TopologyByExample.Alpha.Feathered.paracompact_of_target
---
## Statement

Let $f:X\to Y$ be continuous into a
[pseudometrizable space](../properties/pseudometrizable.md).
Suppose that for every open cover $\mathcal U$ of $X$ and each
$x\in X$, some neighbourhood of $f(x)$ has inverse image covered
by finitely many members of $\mathcal U$. Then $X$ is
[paracompact](../properties/paracompact.md).

## Proof

Fix $\mathcal U$. Choose the neighbourhoods open and restrict them
to $f(X)$. This subspace is pseudometrizable and hence
[paracompact](pseudometrizable-implies-paracompact.md). Pull back
a locally finite open refinement along $f:X\to f(X)$. By continuity
this gives a locally finite open cover of $X$.

For each member $B$ of this cover choose finitely many members of
$\mathcal U$ covering $B$, as guaranteed by the choice of the
neighbourhoods. Replace $B$ by its intersections with these finitely
many sets. Each point still has a neighbourhood meeting only finitely
many members, and the new open cover refines $\mathcal U$.
$\blacksquare$
