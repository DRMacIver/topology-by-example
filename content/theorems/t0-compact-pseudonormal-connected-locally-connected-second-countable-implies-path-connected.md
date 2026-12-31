---
name: T₀ compact pseudonormal connected locally connected second countable spaces are path connected
kind: implication
hypotheses: [t0, compact, pseudonormal, connected, locally-connected, second-countable]
conclusion: path-connected
status: lean
lean: TopologyByExample.t0_compact_pseudonormal_connected_locallyConnected_secondCountable_pathPreconnected
---
## Statement

Every [$T_0$](../properties/t0.md) [compact](../properties/compact.md) [pseudonormal](../properties/pseudonormal.md) [connected](../properties/connected.md) [locally connected](../properties/locally-connected.md) [second countable](../properties/second-countable.md) space is [path connected](../properties/path-connected.md).

## Proof

Let $X$ be such a space. The empty space is path connected, so let $X$ be
nonempty, and let $C$ be the subspace of its closed points. For each $x$ the
closed set $\overline{\{x\}}$ is compact and $T_0$, so it
[contains a closed point](compact-t0-nonempty-implies-has-closed-point.md).
There is only one. Indeed, pseudonormality gives two distinct closed points
disjoint open neighbourhoods, and both would contain $x$. Call this point $r(x)$. Every
open set containing $r(x)$ contains $x$, and $r$ fixes the points of $C$. The
same separation shows that $C$ is Hausdorff.

*The map $r : X \to C$ is continuous.* Let $W$ be an open subset of $X$ containing
$r(x)$. Pseudonormality gives disjoint open sets $U \ni r(x)$ and
$V \supseteq X \setminus W$. Then $x \in U$. If $y \in U$ and $r(y) \notin W$, then
$r(y) \in V$, and so $y \in V$, a contradiction. Thus $r(U) \subseteq W$.

*The space $C$ is path connected.* As the image of $X$ under $r$ it is compact and
connected, and it is locally connected because the retraction $r$ is a quotient map.
It is Hausdorff and second countable, hence metrizable. By the
[Hahn–Mazurkiewicz theorem](hahn-mazurkiewicz.md) $C$ is a continuous image of
$[0, 1]$.

Finally, each $x$ is joined to $r(x)$ by the path that is $x$ on $[0, 1)$ and
$r(x)$ at $1$. It is continuous, since every open set containing $r(x)$ contains
$x$. Joining points through $C$ shows that $X$ is path connected. $\blacksquare$
