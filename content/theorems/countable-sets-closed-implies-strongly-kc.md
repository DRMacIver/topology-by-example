---
name: Closedness of countable sets implies strong KC
kind: implication
hypotheses: [countable-sets-closed]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_of_countableSetsClosed
---
## Statement

A space in which [all countable sets are closed](../properties/countable-sets-closed.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

If a countably compact subset $A$ were infinite, it would contain a
countably infinite set $S$. Each $x \in A$ has an open neighbourhood
$X \setminus (S \setminus \{x\})$ meeting $S$ at most in $x$, so $S$
has no accumulation point in $A$. This contradicts
[countable compactness](../properties/countably-compact.md).
Thus $A$ is finite and hence closed. $\blacksquare$
