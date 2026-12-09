---
name: Separable T1 countable dense homogeneous spaces with torsion homeomorphism group
  are discrete
kind: implication
hypotheses:
- separable
- t1
- countable-dense-homogeneous
- torsion-homeomorphism-group
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.separable_t1_cdh_torsion_discrete
---
## Statement

Every [separable](../properties/separable.md) [$T_1$](../properties/t1.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is [discrete](../properties/discrete.md).

## Proof

Suppose $X$ is separable, $T_1$, and not discrete, and let $x_0$ be a non-isolated point. Adding $x_0$ to a countable dense set gives a countable dense set $D$ such that $D \setminus \{x_0\}$ is also countable and dense (as singletons are closed). Any autohomeomorphism $h$ sending $D$ onto $D \setminus \{x_0\}$ maps $D$ properly into itself, so $h^n(D) \subseteq D \setminus \{x_0\} \subsetneq D$ for all $n \ge 1$, giving an element of infinite order. $\blacksquare$
