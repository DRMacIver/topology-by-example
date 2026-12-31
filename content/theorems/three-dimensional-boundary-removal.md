---
name: Reduction to cancellation with both edges clear of returns
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.TimedRemoval.free
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric
[CW-complex](../properties/cw-complex.md) locally homeomorphic
to $\mathbb R^3$ with [$\chi(X)=0$](../properties/euler-characteristic-zero.md).
Fix an integer $N\ge3$.

Suppose the [cancellation hypothesis for a prepared pair](three-dimensional-prepared-removal.md)
with bound $N$ holds whenever the spanning disk $D$ with boundary
$S$ satisfies the additional two conditions
$$
 f(S)\cap D=\varnothing,\qquad f(D)\cap S=\varnothing.
$$
Then the identity of $X$ is isotopic to a homeomorphism without
fixed points.

## Proof

It suffices to establish the cancellation hypothesis with
bound zero. Take a pair in that position, with $f=J_1$ for
an isotopy from the identity fixed off $O$. In particular
$f(O)=O$. By [clearing both edges](three-dimensional-boundary-separation.md)
obtain an isotopy $P_t$ fixed off $O$ such that $g=P_1 f$
is in prepared position with bound $N$ and satisfies the two
separations. Its fixed set is unchanged and $P_1$ is the identity
near each fixed point.

Now $g$ is the final map of $P_t J_t$, also fixed off $O$.
By hypothesis there is an isotopy $Q_t$ fixed off $O$ whose
last map removes precisely the given pair by postcomposition
with $g$ and is the identity near all surviving fixed points.
Thus $Q_t P_t$ gives the required cancellation for $f$.
$\blacksquare$
