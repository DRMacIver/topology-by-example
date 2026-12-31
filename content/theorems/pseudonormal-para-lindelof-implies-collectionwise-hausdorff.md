---
name: Pseudonormal para-Lindelöf spaces are collectionwise Hausdorff
kind: implication
hypotheses: [pseudonormal, para-lindelof]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.collectionwiseHausdorffSpace_of_pseudonormalSpace_of_paraLindelofSpace
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md), [para-Lindelöf](../properties/para-lindelof.md) space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $X$ be a pseudonormal, para-Lindelöf space and let $D \subseteq X$ be closed and discrete. The proof that [regular para-Lindelöf spaces are collectionwise Hausdorff](regular-para-lindelof-implies-collectionwise-hausdorff.md) uses regularity only once: given $d \in D$ and an open set $H$ containing $d$, it chooses an open set $M$ with $d \in M$ and $\overline{M} \subseteq H$. It is enough to find such an $M$ here.

First, $\{d\}$ is closed in $X$. Since $D$ is closed, $\overline{\{d\}} \subseteq D$. If $e \in D$ and $e \neq d$, then discreteness gives an open neighbourhood of $e$ that contains no other point of $D$, so $e \notin \overline{\{d\}}$.

Now $\{d\}$ and $X \setminus H$ are disjoint closed sets, and the first is countable. By pseudonormality there are disjoint open sets $M \ni d$ and $B \supseteq X \setminus H$. Then $\overline{M} \subseteq X \setminus B \subseteq H$. $\blacksquare$

In particular every [normal](../properties/normal.md) para-Lindelöf space is collectionwise Hausdorff, since [normal spaces are pseudonormal](normal-implies-pseudonormal.md).
