---
name: Countably paracompact Lindelöf spaces are paracompact
kind: implication
hypotheses: [lindelof, countably-paracompact]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
cross_ids:
  pi-base: [T000123]
references:
  - {source: steen-seebach-2e, locator: "p. 24", note: "statement"}
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[countably paracompact](../properties/countably-paracompact.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Let $\mathcal{U}$ be an open cover of $X$. Since $X$ is Lindelöf, it has a
countable subcover $\mathcal{C} \subseteq \mathcal{U}$. Since $X$ is countably
paracompact, $\mathcal{C}$ has a locally finite open refinement $\mathcal{V}$
covering $X$. Each member of $\mathcal{V}$ lies in a member of $\mathcal{C}$,
which is a member of $\mathcal{U}$, so $\mathcal{V}$ is a locally finite open
refinement of $\mathcal{U}$. $\blacksquare$
