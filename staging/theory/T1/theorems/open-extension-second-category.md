---
name: The open extension of a nonempty space is of second category iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: second-category
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_isMeagre_univ_iff
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is [of second category](../properties/second-category.md) if and only if $X$ is.

## Proof

*If $X^{\triangledown}$ is meagre in itself.* Let $X^{\triangledown}$ be a countable union of nowhere dense sets $N_k$. Since $X$ is open in $X^{\triangledown}$, the closure in $X$ of $N_k \cap X$ lies in $\overline{N_k}$, and an open set of $X$ inside it is an open set of $X^{\triangledown}$ inside $\overline{N_k}$, hence empty. So each $N_k \cap X$ is nowhere dense in $X$, and $X$ is meagre in itself.

*If $X$ is meagre in itself.* Let $X$ be a countable union of nowhere dense subsets $M_k$ of $X$. Each $M_k$ is nowhere dense in $X^{\triangledown}$. Its closure there is contained in $C \cup \{p\}$, where $C$ is its closure in $X$. Let $O$ be an open set of $X^{\triangledown}$ inside $C \cup \{p\}$. If $p \in O$, then $O = X^{\triangledown}$ and $C = X$, which is impossible: $X$ is nonempty and $C$ has empty interior in $X$. So $O$ is an open set of $X$ inside $C$, hence empty. The set $\{p\}$ is also nowhere dense: it is closed, and an open set containing $p$ is $X^{\triangledown}$, which is larger than $\{p\}$ because $X$ is nonempty. So $X^{\triangledown} = \{p\} \cup \bigcup_k M_k$ is meagre in itself. $\blacksquare$

The condition is needed: the empty space is meagre in itself, and its open extension is a single point, which is not.
