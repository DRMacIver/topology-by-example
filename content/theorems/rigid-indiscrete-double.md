---
name: "Indiscrete doubles of rigid spaces"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [r0, abelian-homeomorphism-group, has-closed-point, rigid]}
status: lean
lean: TopologyByExample.DoubleRecognition.double
---
## Statement

Let $X$ be an [$R_0$](../properties/r0.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [no closed point](../properties/has-closed-point.md).
Then $X$ is homeomorphic to the product of its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) and the
[indiscrete pair](../spaces/indiscrete-pair/index.md).

## Proof

Every point $x$ has an indistinguishable partner $y$, since some other
point belongs to the closure of $\{x\}$ and $X$ is $R_0$. The
transposition of $x,y$ is a homeomorphism. Every homeomorphism commutes
with this transposition and therefore preserves its support $\{x,y\}$.
A third point in the same fibre could be interchanged with $x$, which
would violate this condition. Thus every fibre is a pair. Labelling each
pair by the two points of the indiscrete space gives the required
bijection. On both sides the opens are exactly the inverse images of
opens in the quotient. $\blacksquare$
