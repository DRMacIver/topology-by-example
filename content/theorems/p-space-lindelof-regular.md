---
name: Hausdorff Lindelöf P-spaces are regular
kind: implication
status: lean
lean: TopologyByExample.PSpace.regularSpace_of_lindelofSpace
references:
- source: misra-1972
  locator: Proof of Proposition 4.2(b)
hypotheses:
- p-space
- t2
- lindelof
conclusion: regular
---
## Statement

Every Hausdorff [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md) is [regular](../properties/regular.md).

## Proof

Let $X$ be a Hausdorff Lindelöf P-space, let $x \in X$, and let $O \subseteq X$ be an open neighbourhood of $x$. For each $y \in X \setminus O$, the Hausdorff property gives disjoint open neighbourhoods $U_y$ of $x$ and $V_y$ of $y$. Because $X \setminus O$ is closed in the Lindelöf space $X$, it is Lindelöf, so there is a countable subset $C \subseteq X \setminus O$ with $X \setminus O \subseteq \bigcup_{y \in C} V_y$.

Set $W = \bigcap_{y \in C} U_y$ (taking $W = X$ if $C = \emptyset$) and $D = \bigcup_{y \in C} V_y$. Because $X$ is a P-space and $C$ is countable, $W$ is an open neighbourhood of $x$. Since $U_y \cap V_y = \emptyset$ for each $y \in C$, we have $W \cap D = \emptyset$, so $x \in W \subseteq X \setminus D \subseteq O$. As $X \setminus D$ is closed, $\overline{W} \subseteq X \setminus D \subseteq O$. Thus $X$ is regular. $\blacksquare$
