---
property: first-countable
when: [ends, first-countable]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.firstCountableTopology
lean_proof: "TopologyByExample.EndTree.Space.firstCountableTopology h_ends h_first_countable"
---
The space $K$ is metrizable. Let $V_0,V_1,\dots$ be a neighbourhood base of a point $p$ in $K$. If $p\notin E$, then this is also a neighbourhood base in the refined topology. If $p=j(y)$ and $W_0,W_1,\dots$ is a neighbourhood base of $y$ in $Y$, then the sets $(V_m\setminus E)\cup j(W_n)$ form a neighbourhood base of $p$ by the [description of the neighbourhoods](../../../glossary/refinement-along-closed-subset.md). $\blacksquare$
