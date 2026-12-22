---
name: Ordinals with indiscrete fibres
kind: general
concerns: {properties: [artinian, hereditarily-connected, t0, compact, lindelof, indiscrete]}
status: lean
lean: TopologyByExample.OrdinalFibres.topology
---
## Statement

For each $\xi<\alpha$ in an ordinal $\alpha$ choose a nonempty set $F_\xi$.
Give their disjoint union $X$ the topology whose open sets are
$$
\bigcup_{\xi<\beta} F_\xi \qquad (\beta\leq\alpha).
$$
Then $X$ is [Artinian](../properties/artinian.md) and
[hereditarily connected](../properties/hereditarily-connected.md).
Its Kolmogorov quotient is $\alpha$ with the
[lower set topology](ordinal-lower-topology-sizes-and-covers.md).
The fibres $F_\xi$ are [indiscrete](../properties/indiscrete.md), and $X$
is [T₀](../properties/t0.md) exactly when each fibre is a singleton.

The space $X$ is [compact](../properties/compact.md) if and only if
$\operatorname{cf}(\alpha)<\aleph_0$. It is
[Lindelöf](../properties/lindelof.md) if and only if
$\operatorname{cf}(\alpha)\leq\aleph_0$.

## Proof

The open sets form a well-ordered chain under inclusion, giving both
hereditary connectedness and the Artinian property. Any two points of the
same fibre belong to exactly the same open sets. Distinct fibres are
distinguished by the open set ending at the earlier of their indices.
Thus the projection sending each point of $F_\xi$ to $\xi$ identifies the
Kolmogorov quotient with the lower set topology on $\alpha$, and the
assertions about the fibres and T₀ follow.

Every open set is the inverse image of a unique open set in the quotient.
A family of open sets covers $X$ exactly when the corresponding family
covers the quotient. The criteria for
[compactness and the Lindelöf property](ordinal-lower-topology-sizes-and-covers.md)
therefore carry over. $\blacksquare$
