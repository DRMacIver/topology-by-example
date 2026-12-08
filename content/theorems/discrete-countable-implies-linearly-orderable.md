---
name: Every countable discrete space is linearly orderable
kind: implication
hypotheses: [discrete, countable]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.PolishSpaces.discrete_countable_linearlyOrderable
---
## Statement

Every [countable](../properties/countable.md) [discrete](../properties/discrete.md) space is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

Fix an injection $f : X \to \mathbb{N}$ and equip $X$ with the linear order induced by $f$. For
every $x \in X$, the set $\{y \in X : y < x\}$ is finite, so $x$ is either the minimum element or
has an immediate predecessor $p$, and by well-ordering of $\mathbb{N}$, $x$ is either the maximum
element or has an immediate successor $s$. Hence $\{x\} = (\leftarrow, x] \cap [x, \rightarrow)$ is
open in the order topology, so the order topology is discrete. $\blacksquare$
