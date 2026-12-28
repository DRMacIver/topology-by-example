---
name: 'Noetherian $\Delta$-spaces are countable'
kind: implication
hypotheses: [noetherian, delta-set-space]
conclusion: countable
status: lean
lean: TopologyByExample.DeltaSetSpace.countable
---
## Statement

Every [Noetherian](../properties/noetherian.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[countable](../properties/countable.md).

## Proof

If $X$ were uncountable, the descending chain condition on closed sets
would give a minimal uncountable closed set $A$. Choose
$f:X\to\mathbb N$ unbounded on $A$ and a
[majorant](delta-set-space-majorants.md) $g$ whose sublevel sets are
closed. For each $n$, the set $A\cap\{x:g(x)\le n\}$ is a proper
closed subset of $A$, hence countable. Their union is $A$, a
contradiction. $\blacksquare$
