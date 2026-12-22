---
name: 'Regular spaces with countably many self-maps'
kind: implication
hypotheses: [countable-endomorphisms, regular]
conclusion: finite
status: lean
lean: TopologyByExample.CountableEndomorphisms.regular
cross_ids:
  pi-base: [T000298]
---
## Statement

Every regular space with only countably many continuous self-maps is finite.

## Proof

Suppose $X$ is infinite. Constant maps show that $X$ is countable.
It must be $T_0$, since all functions into a pair of indistinguishable
points are continuous. Thus $X$ is regular Hausdorff and Lindelöf,
hence normal. Any two points can be separated by a clopen set by
cutting a continuous real function distinguishing them at an omitted
value between their images.

The discrete case is impossible since all self-maps would be continuous.
Fix a nonisolated point $p$. Cover $X\setminus\{p\}$ by countably many
clopen sets missing $p$. Subtract from each the union of its predecessors.
Infinitely many nonempty clopen pieces remain, since otherwise $p$
would be isolated. On each piece independently either keep the identity
or send everything to $p$, and fix $p$. These maps are continuous on
the pieces and at $p$, since each neighbourhood of $p$ maps into itself.
This gives uncountably many continuous self-maps.
$\blacksquare$
