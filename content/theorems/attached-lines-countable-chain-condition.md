---
name: "An uncountable family of open punctured lines"
kind: transfer
operator: attached-lines
clauses:
  - [~result.countable-chain-condition, arg1.countable]
status: lean
lean: TopologyByExample.AttachedLines.not_ccc
lean_proof: "fun h ↦ by_contra fun hn ↦ @TopologyByExample.AttachedLines.not_ccc X _ ⟨hn⟩ h"
---
## Statement

If $L(X)$ with [attached lines](../operators/attached-lines.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md),
then $X$ is [countable](../properties/countable.md).

## Proof

The punctured lines $\{x\}\times(\mathbb R\setminus\{0\})$ are
pairwise disjoint nonempty open sets, one for each $x\in X$. $\blacksquare$
