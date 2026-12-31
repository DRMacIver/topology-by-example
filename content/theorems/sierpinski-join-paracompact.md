---
name: A paracompact Sierpiński join has a compact upper summand
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~result.paracompact
  - arg1.compact
status: lean
lean: TopologyByExample.SierpinskiJoin.compactSpace_of_paracompactSpace
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.compactSpace_of_paracompactSpace (Y := Y)"
---
## Statement

If $Y$ is nonempty and $X \triangleleft Y$ is [paracompact](../properties/paracompact.md), then $X$ is [compact](../properties/compact.md).

## Proof

If $X$ is empty, it is compact. Otherwise fix $y_0 \in Y$ and let $\mathcal{U}$ be an open cover of $X$. The sets $U \cup Y$ ($U \in \mathcal{U}$) form an open cover of $X \triangleleft Y$; let $\mathcal{V}$ be a locally finite open refinement. Only finitely many $V \in \mathcal{V}$ meet a neighbourhood of $y_0$, and every $V \in \mathcal{V}$ meeting $X$ contains $y_0$, so only finitely many members of $\mathcal{V}$ cover $X$. Taking one $U \in \mathcal{U}$ for each gives a finite subcover of $\mathcal{U}$. $\blacksquare$
