---
name: Rigidity after adding the cofinite point to a space covered by finite clopen sets
kind: general
concerns: {properties: [rigid], operators: [cofinite-point]}
status: lean
lean: TopologyByExample.CofinitePoint.rigid_of_finiteClopenCover
---
## Statement

Let $Y$ be an infinite [rigid](../properties/rigid.md) space in which
every point has a finite clopen neighbourhood. Its
[cofinite-point extension](../operators/cofinite-point.md) $E(Y)$ is rigid.

## Proof

Since $Y$ is open in $E(Y)$, each of its points has a finite open
neighbourhood in the extension. Every neighbourhood of the adjoined point
is cofinite and hence infinite. A homeomorphism must therefore fix the
adjoined point, and then its restriction to $Y$ is the identity by
rigidity. $\blacksquare$
