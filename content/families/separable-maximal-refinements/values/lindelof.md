---
property: lindelof
value: false
status: lean
lean: TopologyByExample.SeparableRefinement.not_lindelofSpace_of_t35Space
lean_proof: "TopologyByExample.SeparableRefinement.not_lindelofSpace_of_t35Space X"
---
There is a continuous function $f\colon X\to[0,1]$ that takes the values $0$ and $1$. The space $X$ is connected, so $f$ is surjective, and $X$ is uncountable. Hence $X\setminus D$ is uncountable. It is a member of $\mathcal M$, so by the [basic properties](../../../glossary/maximal-codense-ideal.md) of refinements it is closed and discrete in $X_{\mathcal M}$. A Lindelöf space has no uncountable closed discrete subset. $\blacksquare$
