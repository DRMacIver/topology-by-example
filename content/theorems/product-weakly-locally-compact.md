---
name: A product of two nonempty spaces is weakly locally compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: weakly-locally-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.weaklyLocallyCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[weakly locally compact](../properties/weakly-locally-compact.md) if and only if
$X$ and $Y$ are both weakly locally compact.

## Proof

*If $X$ and $Y$ are weakly locally compact.* Let $(x, y) \in X \times Y$. Choose
compact sets $K$ and $L$ and open sets $U$ and $V$ with $x \in U \subseteq K$ and
$y \in V \subseteq L$. Then $U \times V$ is an open set containing $(x, y)$, and
it is contained in $K \times L$. The set $K \times L$ is compact, by the theorem
that
[a product of two nonempty spaces is compact if and only if both factors are](product-compact.md)
applied to the nonempty subspaces $K$ and $L$.

*If $X \times Y$ is weakly locally compact.* The projection $p$ onto $X$ is
continuous and open, and it is surjective since $Y$ is nonempty. So $X$ is
weakly locally compact, by the theorem that
[weak local compactness passes to open continuous images](open-image-weakly-locally-compact.md).
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so weakly locally
compact, whatever $X$ is.
