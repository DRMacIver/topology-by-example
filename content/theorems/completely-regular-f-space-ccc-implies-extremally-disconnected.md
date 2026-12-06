---
name: Completely regular ccc F-spaces are extremally disconnected
kind: implication
hypotheses: [completely-regular, f-space, countable-chain-condition]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected
references:
  - source: gillman-jerison
    locator: Problem 14N
  - source: encyclopedia-general-topology
    locator: F-spaces
---
## Statement

Every [completely regular](../properties/completely-regular.md) [F-space](../properties/f-space.md) satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $U \subseteq X$ be open and set $V = X \setminus \overline{U}$. For any open set $W \subseteq X$, complete regularity supplies a basis of cozero subsets inside $W$. By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{C}$ of nonempty cozero subsets of $W$. By the countable chain condition, $\mathcal{C}$ is countable, so its union $W_0 = \bigcup \mathcal{C}$ is a cozero set (realised via a uniformly convergent weighted sum of defining continuous functions) that is dense in $W$. Applying this to $U$ and $V$ produces disjoint cozero sets $U_0 \subseteq U$ and $V_0 \subseteq V$ with $\overline{U_0} = \overline{U}$ and $\overline{V_0} = \overline{V}$. Because $X$ is an F-space, $\overline{U_0} \cap \overline{V_0} = \emptyset$, so $\overline{U} \cap \overline{V} = \emptyset$. Since $U \cup V$ is dense in $X$, $\overline{U} \cup \overline{V} = X$, whence $\overline{U} = X \setminus \overline{V}$ is open. $\blacksquare$
