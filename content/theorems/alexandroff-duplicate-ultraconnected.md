---
name: The Alexandroff duplicate of a nonempty space is not ultraconnected
kind: transfer
operator: alexandroff-duplicate
conditions: [arg1.nonempty]
clauses:
  - [~result.ultraconnected]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.not_ultraconnectedSpace
---
## Statement

If $X$ is nonempty, its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
$D(X)$ is not [ultraconnected](../properties/ultraconnected.md).

## Proof

Choose $x \in X$. The outer singleton $\{o(x)\}$ is clopen in $D(X)$, so its closure is
$\{o(x)\}$, while its complement $D(X) \setminus \{o(x)\}$ is closed and contains $i(x)$.
Thus $\overline{\{i(x)\}} \cap \overline{\{o(x)\}} = \emptyset$. $\blacksquare$
