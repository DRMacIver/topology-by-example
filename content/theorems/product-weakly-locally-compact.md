---
name: A product of two nonempty spaces is weakly locally compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: weakly-locally-compact
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.weaklyLocallyCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[weakly locally compact](../properties/weakly-locally-compact.md) if and only if
$X$ and $Y$ are both weakly locally compact.

## Proof

*If $X$ and $Y$ are weakly locally compact.* Given $(x, y)$, choose compact
sets $K \ni x$, $L \ni y$ and open sets $U$, $V$ with $x \in U \subseteq K$ and
$y \in V \subseteq L$. Then $U \times V$ is open and contained in $K \times L$,
which is compact by [the theorem for compact factors](product-compact.md)
(applied to the nonempty subspaces $K$ and $L$).

*If $X \times Y$ is weakly locally compact.* The projection $p$ onto $X$ is
continuous, open and, since $Y$ is nonempty, surjective, so $X$ is weakly
locally compact by the theorem that
[weak local compactness passes to open continuous images](open-image-weakly-locally-compact.md).
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
