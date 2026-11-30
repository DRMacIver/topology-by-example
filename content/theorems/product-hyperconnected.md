---
name: A product of two nonempty spaces is hyperconnected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: hyperconnected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.preirreducibleSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [hyperconnected](../properties/hyperconnected.md) if and only if $X$ and $Y$ are both hyperconnected.

## Proof

*If $X$ and $Y$ are hyperconnected.* Let $W$ and $W'$ be nonempty open subsets of $X \times Y$. They contain nonempty open boxes $U \times V$ and $U' \times V'$. Since $X$ is hyperconnected, $U$ and $U'$ meet, say at $x$; since $Y$ is hyperconnected, $V$ and $V'$ meet, say at $y$. Then $(x, y)$ lies in $W$ and in $W'$.

*If $X \times Y$ is hyperconnected.* Let $U$ and $U'$ be nonempty open subsets of $X$. Since $Y$ is nonempty, $U \times Y$ and $U' \times Y$ are nonempty open subsets of $X \times Y$, so they meet, and hence $U$ and $U'$ meet. So $X$ is hyperconnected. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so hyperconnected, whatever $X$ is.
