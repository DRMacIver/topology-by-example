---
value: false
status: lean
lean: TopologyByExample.LiphamThin.ThinRefinement.not_baireSpace
---
## Proof

Every nonempty open set $W$ of $X$ contains a nonempty open set of $Z$. Indeed, $W$ is a neighbourhood in $Z$ of each of its points other than $p$, and it contains $V\setminus S$ for a neighbourhood $V$ of $p$ if it contains $p$; so $W\setminus(S\cup\{p\})$ is open in $Z$. It is nonempty, since $S\cup\{p\}$, a convergent sequence, contains no nonempty open subset of the connected Hausdorff space $Z$. Hence a closed nowhere dense subset of $Z$, which is closed in $X$, is nowhere dense in $X$. As $Z$ is [meagre](../thin-bridge-product-sigma-reals/second-category.md), so is $X$, and [a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md). So $X$ is not a Baire space. $\blacksquare$
