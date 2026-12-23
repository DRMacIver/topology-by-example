---
property: lindelof
value: false
status: lean
lean: TopologyByExample.MetacompactRefinement.not_lindelofSpace
lean_proof: "TopologyByExample.MetacompactRefinement.not_lindelofSpace X"
---
By the [basic properties](../../../glossary/maximal-codense-ideal.md) of refinements, each set $A_x$ is closed and discrete in $X_{\mathcal M}$. Suppose that $X_{\mathcal M}$ is Lindelöf. Then all sets $A_x$ are countable. Let $I\subseteq X$ be countably infinite. The set $\bigcup_{x\in I}A_x$ is countable, and $X$ is uncountable. So there is a point $y$ outside this union. Then $I\subseteq f(y)$, but $f(y)$ is finite, a contradiction. $\blacksquare$
