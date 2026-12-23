---
property: countable-tightness
value: true
status: lean
lean: TopologyByExample.SeparableRefinement.countablyTightSpace
lean_proof: "TopologyByExample.SeparableRefinement.countablyTightSpace X"
---
Let $x$ be in the closure of $A$ in $X_{\mathcal M}$ and $x\notin A$. We have $A\setminus D\in\mathcal M$, since $X\setminus D\in\mathcal M$. By the [basic properties](../../../glossary/maximal-codense-ideal.md) of refinements, $A\setminus D$ is closed in $X_{\mathcal M}$. It does not contain $x$. So $x$ is in the closure of the countable set $A\cap D$. $\blacksquare$
