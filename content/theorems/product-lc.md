---
name: '$LC$ in binary products'
kind: transfer
operator: product
rule: iff-all
property: lc
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocalHomotopy.lc_prod
status: lean
lean: TopologyByExample.LocalHomotopy.lc_prod_iff
---
## Statement

The [product](../operators/product.md) of two [$LC$](../properties/lc.md)
spaces is $LC$, and the converse holds when both factors are nonempty.

## Proof

*If $X$ and $Y$ are $LC$.* Let $W$ be a neighbourhood of $(x,y)$
and choose an open rectangle $A \times B$ about $(x,y)$ inside $W$.
Take neighbourhoods $U \subseteq A$ of $x$ and $V \subseteq B$ of $y$
that contract in $A$ and $B$ respectively. Performing both contractions
at the same time contracts $U \times V$ inside $A \times B$, hence
inside $W$.

*If $X \times Y$ is $LC$ and both factors are nonempty.* Fix $y \in Y$.
Given a neighbourhood $A$ of $x$ in $X$, choose a neighbourhood $W$
of $(x,y)$ that contracts inside $A \times Y$. The set
$U = \{u \in X : (u,y) \in W\}$ is a neighbourhood of $x$ contained
in $A$. Restrict the contraction to $U \times \{y\}$ and project to
$X$ to contract $U$ inside $A$. Exchanging the roles of $X$ and $Y$
gives the same for $Y$. $\blacksquare$
