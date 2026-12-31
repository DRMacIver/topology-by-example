---
name: Normal para-Lindelöf spaces are collectionwise Hausdorff
kind: implication
hypotheses: [normal, para-lindelof]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.collectionwiseHausdorffSpace_of_normalSpace_of_paraLindelofSpace
---
## Statement

Every [normal](../properties/normal.md), [para-Lindelöf](../properties/para-lindelof.md) space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $X$ be a normal, para-Lindelöf space and let $D \subseteq X$ be closed and discrete. Since $D$ is closed, $\overline{\{d\}} \subseteq D$ for every $d \in D$, and discreteness isolates $d$ within $D$, so every singleton $\{d\}$ ($d \in D$) is closed in $X$.

Proceeding as in the proof that [regular para-Lindelöf spaces are collectionwise Hausdorff](regular-para-lindelof-implies-collectionwise-hausdorff.md), a locally countable open refinement yields open sets $H_d$ ($d \in D$) with $H_d \cap D = \{d\}$ whose overlap graph has countable connected components. For each $d \in D$, normality separates the disjoint closed sets $\{d\}$ and $X \setminus H_d$ by disjoint open sets $A_d \ni d$ and $B_d \supseteq X \setminus H_d$, giving $d \in A_d$ and $\overline{A_d} \subseteq X \setminus B_d \subseteq H_d$. Removing from each $A_d$ the closures $\overline{A_e}$ for the finitely many $e$ in the same component of strictly smaller rank yields pairwise disjoint open sets $U_d \ni d$. $\blacksquare$
