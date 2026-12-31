---
name: A Sierpiński join is sequentially compact when the upper summand is nonempty and sequentially compact
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.sequentially-compact
  - result.sequentially-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.seqCompactSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.seqCompactSpace_of_left"
---
## Statement

If $X$ is nonempty and [sequentially compact](../properties/sequentially-compact.md), then $X \triangleleft Y$ is sequentially compact.

## Proof

Pick $x_0 \in X$. Every sequence in $\{x_0\} \cup Y$ converges to $x_0$ because every neighbourhood of $x_0$ contains $\{x_0\} \cup Y$. Any sequence in $X \triangleleft Y$ either has infinitely many terms in $X$ (hence a convergent subsequence in $X$) or is eventually in $Y$ (hence converges to $x_0$). $\blacksquare$
