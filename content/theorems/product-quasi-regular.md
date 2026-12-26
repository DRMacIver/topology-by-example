---
name: A nonempty product is quasi-regular iff both factors are
kind: transfer
operator: product
rule: iff-all
property: quasi-regular
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.QuasiRegularSpace.prod
status: lean
lean: TopologyByExample.QuasiRegularSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [quasi-regular](../properties/quasi-regular.md), then $X\times Y$ is quasi-regular.
If both factors are nonempty, the converse holds as well.

## Proof

*From the factors to the product.* Every nonempty open set contains a nonempty
open rectangle $A\times B$. Choose nonempty open sets $V,W$ with
$\overline V\subseteq A$ and $\overline W\subseteq B$.
Then $\overline{V\times W}=\overline V\times\overline W\subseteq A\times B$.

*From the product to the factors.* For a nonempty open $U\subseteq X$ the set
$U\times Y$ is nonempty since $Y$ is. Choose a nonempty open set whose closure lies
in $U\times Y$, and a nonempty open rectangle $V\times W$ inside that set.
Then $\overline V\times\overline W\subseteq U\times Y$, so $\overline V\subseteq U$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
