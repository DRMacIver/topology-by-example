---
name: The open extension of a nonempty space is of second category iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: second-category
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_isMeagre_univ_iff
forward_lean: TopologyByExample.OpenExtension.not_isMeagre_univ
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is [of second category](../properties/second-category.md) if and only if $X$ is. In particular, if $X$ is of second category then so is $X^{\triangledown}$, with no further condition, since a space of second category is nonempty: the empty space is the union of the empty family of nowhere dense sets.

## Proof

*If $X$ is of second category.* Suppose that $X^{\triangledown}$ is a countable union of nowhere dense sets $N_k$. The closure in $X$ of $N_k \cap X$ lies in $\overline{N_k}$, and an open set of $X$ inside it is open in $X^{\triangledown}$, since $X$ is open there, and lies inside $\overline{N_k}$, so it is empty. So each $N_k \cap X$ is nowhere dense in $X$, and $X = \bigcup_k (N_k \cap X)$ is meagre in itself, a contradiction.

*If $X^{\triangledown}$ is of second category.* Suppose that $X$ is a countable union of nowhere dense subsets $M_k$ of $X$. We show that each $M_k$ is nowhere dense in $X^{\triangledown}$. Its closure there is contained in $C \cup \{p\}$, where $C$ is its closure in $X$. Let $O$ be an open set of $X^{\triangledown}$ inside $C \cup \{p\}$. If $p \in O$, then $O = X^{\triangledown}$ and $C = X$, which is impossible: $X$ is nonempty and $C$ has empty interior in $X$. So $O$ is an open set of $X$ inside $C$, hence empty. The set $\{p\}$ is also nowhere dense: it is closed, and an open set containing $p$ is $X^{\triangledown}$, which is larger than $\{p\}$ because $X$ is nonempty. So $X^{\triangledown} = \{p\} \cup \bigcup_k M_k$ is meagre in itself, a contradiction. $\blacksquare$

The condition is needed: the empty space is not of second category, but its open extension is a single point, which is.
