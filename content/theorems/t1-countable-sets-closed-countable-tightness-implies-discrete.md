---
name: A space that is T₁ and has all countable subsets closed and has countable tightness is discrete
kind: implication
hypotheses:
- t1
- countable-sets-closed
- countable-tightness
conclusion: discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.f14_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is T₁](../properties/t1.md), [has all countable subsets closed](../properties/countable-sets-closed.md), and [has countable tightness](../properties/countable-tightness.md), then $X$ [is discrete](../properties/discrete.md).

## Proof

Let $A\subseteq X$ and $x\in\overline A$. By countable tightness there
is a countable $C\subseteq A$ with $x\in\overline C$. Since $C$ is
closed, $x\in C\subseteq A$. Thus every subset is closed, so every
subset is open as well. $\blacksquare$
