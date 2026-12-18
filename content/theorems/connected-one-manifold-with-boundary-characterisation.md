---
name: Classification of connected 1-manifolds with boundary
kind: characterisation
hypotheses: [connected, second-countable, t2, locally-half-line, ~empty-space-property]
spaces: [unit-interval, half-open-interval, real-line, circle]
status: lean
lean: TopologyByExample.Characterisations.connected_oneManifold_with_boundary
---
## Statement

Every nonempty [connected](../properties/connected.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md) space [locally modelled on the half-line $[0, \infty)$](../properties/locally-half-line.md) is homeomorphic to the [unit interval](../spaces/unit-interval/index.md), the [half-open interval](../spaces/half-open-interval/index.md), the [real line](../spaces/real-line/index.md), or the [circle](../spaces/circle/index.md).

## Proof

Because $X$ is second-countable and locally homeomorphic to $[0, \infty)$, it is covered by countably many coordinate charts whose images are intervals $[0, b)$ or $(a, b)$ in $\mathbb{R}$. By connectedness, these charts can be ordered into a sequence $U_0, U_1, \dots$ so that each partial union $W_n = \bigcup_{k \le n} U_k$ is connected. Inductively, each $W_n$ is homeomorphic to either a real interval (open, half-open, or closed) or the circle $S^1$. When adding a new interval chart $U_{n+1}$ to an interval $W_n$, Hausdorffness forces each connected component of the overlap $W_n \cap U_{n+1}$ to meet the ends of $W_n$ and $U_{n+1}$ monotonically: if the overlap has one component, the two intervals glue to a larger interval; if it has two components, the two ends of $W_n$ are joined by $U_{n+1}$ to form a compact open subspace homeomorphic to $S^1$, which by connectedness must equal all of $X$. If no stage closes into a circle, the increasing union $X = \bigcup_n W_n$ carries a compatible linear order inherited from the aligned intervals, making $X$ a connected separable linearly orderable space with at least two points, hence homeomorphic to $[0, 1]$, $[0, 1)$, or $\mathbb{R}$. $\blacksquare$
