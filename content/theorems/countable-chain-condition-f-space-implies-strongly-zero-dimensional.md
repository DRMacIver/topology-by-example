---
name: F-spaces with the countable chain condition are strongly zero-dimensional
kind: implication
hypotheses: [countable-chain-condition, f-space]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.stronglyZeroDimensional_of_ccc_fSpace
---
## Statement

An [F-space](../properties/f-space.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Given disjoint zero sets of continuous functions $f$ and $g$, put
$u=|f|/(|f|+|g|)$. This is continuous, zero on the first set and one on
the second. The interiors of its level sets are pairwise disjoint, so
only countably many are nonempty. Choose $t$ strictly between zero and
one whose level set has empty interior.

The disjoint cozero sets $\{u<t\}$ and $\{u>t\}$ have dense union.
Their closures are disjoint by the F-space property, and together they
cover the space. Thus each is clopen, and the first separates the
two given zero sets. $\blacksquare$
