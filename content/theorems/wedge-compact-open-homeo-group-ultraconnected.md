---
name: Compact-open homeomorphism groups of wedges with an ultraconnected summand
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.ultraconnected, ~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~result.compact-open-homeo-group, arg2.compact-open-homeo-group]
status: lean
lean: TopologyByExample.ClosedPointWedge.compactOpenHomeoGroup_left
lean_proof: >-
  ⟨fun a b h k ↦ by
    let := a; let := b; let := h; let := k
    exact TopologyByExample.ClosedPointWedge.compactOpenHomeoGroup_left (X := X) (Y := Y),
  fun a b h k ↦ by
    let := a; let := b; let := h; let := k
    exact TopologyByExample.ClosedPointWedge.compactOpenHomeoGroup_right (X := X) (Y := Y)⟩
---
## Statement

Let $X$ and $Y$ have [closed points](../properties/has-closed-point.md), with $X$
[ultraconnected](../properties/ultraconnected.md). If the
[closed-point wedge](../operators/wedge.md) $X\vee Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), so does $X$.
The same holds with the two summands exchanged.

## Proof

Let $x_0$ be the basepoint of $X$. If $\{x\}$ is closed in $X$ then so is $\{h(x)\}$ for every
homeomorphism $h$ of $X$. Since $X$ is ultraconnected, these two closed sets meet, so $h(x)=x$. In particular
every homeomorphism of $X$ fixes $x_0$. It therefore extends by the identity on $Y$ to a map $\hat h$ of
$X\vee Y$, which is a homeomorphism with inverse $\widehat{h^{-1}}$. Moreover $\widehat{gh}=\hat g\hat h$.

Give both groups the compact-open topology. The map $h\mapsto\hat h$ is continuous. Indeed, let
$K\subseteq X\vee Y$ be compact and $U\subseteq X\vee Y$ open. If $K\cap Y\not\subseteq U$, no
$\hat h$ maps $K$ into $U$. Otherwise $\hat h(K)\subseteq U$ exactly when
$h(K\cap X)\subseteq U\cap X$, and $K\cap X$ is compact as $X$ is closed in the wedge.
Conversely, let $i\colon X\to X\vee Y$ be the inclusion and $r$ the retraction which collapses $Y$ to the
glued point. Then $h=r\hat hi$ depends continuously on $\hat h$. So $h\mapsto\hat h$ is an
isomorphism onto a subgroup of $\operatorname{Homeo}(X\vee Y)$ with the subspace topology. If composition and inversion are
continuous on the whole group, they are continuous on $\operatorname{Homeo}(X)$.
Exchanging the roles of $X$ and $Y$ gives the other case. $\blacksquare$
