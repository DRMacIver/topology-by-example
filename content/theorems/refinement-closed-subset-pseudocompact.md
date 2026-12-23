---
name: Pseudocompact refinements of compact spaces
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.Refined.pseudocompactSpace
---
## Statement

Let $K$ be a compact space, let $j:Y\to K$ be a continuous injective map with closed image $E$, and suppose that $K\setminus E$ is dense in $K$. Then $K$ with the topology [refined along $j$](../glossary/refinement-along-closed-subset.md) is [pseudocompact](../properties/pseudocompact.md).

## Proof

The sets $V\setminus E$ are dense in $V$ for the refined topology if $V\subseteq K$ is open in the topology of $K$. For $V$ is open in the refined topology, and [$K\setminus E$ is dense](../glossary/refinement-along-closed-subset.md).

Let $f$ be a real function on $K$ that is continuous for the refined topology, and let $x\in K$. There is an open neighbourhood $V_x$ of $x$ in $K$ such that $|f|<|f(x)|+1$ on $V_x\setminus E$. Then $|f|\le|f(x)|+1$ on the closure of $V_x\setminus E$ in the refined topology, and hence on $V_x$. Since $K$ is compact, finitely many of the sets $V_x$ cover $K$. So $f$ is bounded. $\blacksquare$
