---
name: A countably paracompact Sierpiński join has a countably compact upper summand
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~result.countably-paracompact
  - arg1.countably-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.countablyCompactSpace_of_countablyParacompactSpace
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.countablyCompactSpace_of_countablyParacompactSpace (Y := Y)"
---
## Statement

If $Y$ is nonempty and $X \triangleleft Y$ is [countably paracompact](../properties/countably-paracompact.md), then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

If $X$ is empty, it is countably compact. Otherwise fix $y_0 \in Y$ and let $(U_n)_{n \in \mathbb{N}}$ be a countable open cover of $X$. The sets $U_n \cup Y$ form a countable open cover of $X \triangleleft Y$; let $\mathcal{V}$ be a locally finite open refinement. Only finitely many $V \in \mathcal{V}$ contain $y_0$, and every $V \in \mathcal{V}$ meeting $X$ contains $y_0$, so finitely many $U_n$ cover $X$. $\blacksquare$
