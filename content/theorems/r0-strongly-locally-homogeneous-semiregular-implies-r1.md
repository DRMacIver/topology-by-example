---
name: Semiregular strongly locally homogeneous R₀ spaces are R₁
kind: implication
hypotheses: [r0, strongly-locally-homogeneous, semiregular]
conclusion: r1
status: lean
lean: TopologyByExample.StrongLocalSeparation.r1_of_semiregular
---
## Statement

Every [semiregular](../properties/semiregular.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[R₀](../properties/r0.md) space is [R₁](../properties/r1.md).

## Proof

Suppose two distinguishable points have no disjoint open neighbourhoods.
They lie in a [clopen hyperconnected component](strong-local-separation-component.md)
$C$. By semiregularity a regular open set $V$ contains just one of the two
points. The nonempty open subset $V\cap C$ of $C$ is
[dense in $C$](../properties/hyperconnected.md), so $C\subseteq\overline V$.
As $C$ is open, $C\subseteq\operatorname{int}\overline V=V$,
a contradiction. $\blacksquare$
