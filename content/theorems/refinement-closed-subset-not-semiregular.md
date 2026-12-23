---
name: Refinements of compact spaces that are not semiregular
kind: general
concerns:
  properties: [semiregular]
status: lean
lean: TopologyByExample.Refined.not_semiregularSpace
---
## Statement

Let $K$ be a compact space, let $j:Y\to K$ be a continuous injective map with closed image $E$, and suppose that $K\setminus E$ is dense in $K$. If $Y$ is not compact, then $K$ with the topology [refined along $j$](../glossary/refinement-along-closed-subset.md) is not [semiregular](../properties/semiregular.md).

## Proof

The sets $V\setminus E$ are dense in $V$ for the refined topology if $V\subseteq K$ is open in the topology of $K$. For $V$ is open in the refined topology, and [$K\setminus E$ is dense](../glossary/refinement-along-closed-subset.md).

Suppose that the refined topology is semiregular. We show that $j$ is an embedding into $K$. Then $Y$ is homeomorphic to the closed subset $E$ of the compact space $K$, and so it is compact.

Let $W\subseteq Y$ be open, and let $y\in W$. The set $(K\setminus E)\cup j(W)$ is open in the refined topology. So it contains a set $G$ with $j(y)\in G$ that is the interior of its closure in the refined topology. There is an open neighbourhood $V$ of $j(y)$ in $K$ with $V\setminus E\subseteq G$. Then $V$ is contained in the closure of $G$. As $V$ is open in the refined topology, $V\subseteq G\subseteq(K\setminus E)\cup j(W)$. So $j^{-1}(V)\subseteq W$. Hence $W$ is open in the topology that $j$ induces on $Y$. $\blacksquare$
