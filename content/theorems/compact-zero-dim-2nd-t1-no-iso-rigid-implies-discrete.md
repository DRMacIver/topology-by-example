---
name: Compact crowded zero-dimensional second-countable T1 rigid spaces are discrete
kind: implication
hypotheses:
- compact
- zero-dimensional
- second-countable
- t1
- ~has-isolated-point
- rigid
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_rigid_discrete
lean_proof: TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_rigid_discrete h5
---
## Statement

Every [compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md), [rigid](../properties/rigid.md) space with no [isolated point](../properties/has-isolated-point.md) is [discrete](../properties/discrete.md) (in fact empty).

## Proof

If nonempty, the space is homeomorphic to the Cantor space $\{0, 1\}^{\mathbb{N}}$, which admits nontrivial autohomeomorphisms, contradicting rigidity. Hence the space is empty and therefore discrete. $\blacksquare$
