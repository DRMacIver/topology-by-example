---
name: Pointwise stabilisers of finite sets in separable Hausdorff CDH spaces
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, discrete, t2, uniquely-homogeneous]
status: lean
lean: TopologyByExample.HomeoGroups.mk_pointwiseStabilizer
---
## Statement

Let $X$ be a non-[discrete](../properties/discrete.md) [separable](../properties/separable.md) [Hausdorff](../properties/t2.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space. For each finite $F \subseteq X$, exactly $|X|^{\aleph_0}$ homeomorphisms of $X$ fix every point of $F$. Taking $F = \varnothing$ gives the cardinality of the entire homeomorphism group.

## Proof

The [lower bound](cdh-finite-stabiliser-lower-bound.md) holds without the Hausdorff assumption. For the reverse inequality choose a countable dense subset $D$ of $X$. Two continuous self-maps agreeing on $D$ agree everywhere, since their equaliser is closed by Hausdorffness. Restriction to $D$ therefore embeds the homeomorphism group as a set into $X^D$, of cardinality at most $|X|^{\aleph_0}$. $\blacksquare$
