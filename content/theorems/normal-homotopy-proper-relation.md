---
name: Homotopy extension controlled by a proper relation
kind: general
concerns: {properties: [normal, t1, paracompact, compact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_relation
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$,
put $I=[0,1]$ and let $H=(A\times I)\cup(X\times\{0\})$.
Suppose $Y$ is a [paracompact](../properties/paracompact.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Let $f:H\to Y$ be continuous.

Suppose a relation $D\subseteq Y\times Y$ contains
$(f(x,0),f(x,t))$ for every $(x,t)\in H$, and the first projection
$D\to Y$ is closed with [compact](../properties/compact.md) fibres.
Then $f$ extends continuously to $X\times I$.

## Proof

Put $p(x,t)=(f(x,0),f(x,t))$ and take $r,q:D\to Y$ to be the
first and second projections. Then $r\circ p$ extends by
$(x,t)\mapsto f(x,0)$.

Since $Y$ is normal and T₁, $D$ is Tychonoff. Take all continuous
maps $D\to I$ as coordinates to separate points. For any set $J$
the product $Y\times I^J$ is paracompact Hausdorff and hence normal.
The [compact fibre criterion](normal-homotopy-proper-coordinates.md)
therefore extends $q\circ p=f$. $\blacksquare$
