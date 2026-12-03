---
name: Countable clopen envelopes
status: lean
lean: TopologyByExample.NyikosDowker.normal_and_countable_envelopes
references:
- {source: nyikos-1999-dowker, locator: "pp. 265–266, 270–271"}
---
## Statement

The space $X$ is normal, and every countable closed subset of $X$ is contained
in a countable clopen subset of $X$.

## Proof

*Countable clopen envelopes.* Let $F \subseteq X$ be countable and closed. By
the delayed enumeration $(A_\lambda)$, there is a nonzero countable limit
ordinal $\lambda$ such that $A_\lambda = F$ and
$F \subseteq \beta_\lambda \times \mathbb{N} \subseteq X_\lambda$. Since $F$ is
closed in $X$, it is closed in $X_\lambda$, so the construction chooses a
countable clopen subset $Z_\lambda$ of $X_\lambda$ containing $F$. By the
avoidance condition at all later successor stages, $Z_\lambda$ remains clopen in
$X$.

*Normality.* Let $A$ and $B$ be disjoint closed subsets of $X$. They cannot both
be uncountable: by the [upper-right rectangle closure property](ladder-closure.md),
each uncountable closed set would contain an upper-right rectangle
$R(\lambda_1, k_1)$ and $R(\lambda_2, k_2)$ respectively, and any two such
rectangles meet at $(\max(\lambda_1, \lambda_2), \max(k_1, k_2))$. Hence at
least one of $A$ and $B$ is countable; exchanging the roles of $A$ and $B$ if
necessary, assume $A$ is countable.

Choose a countable clopen set $Z \subseteq X$ containing $A$. Because $Z$ is a
countable, locally compact, Hausdorff space, it is $\sigma$-compact and regular,
hence Lindelöf and normal. Thus there exist disjoint sets $U$ and $V$ open in
$Z$ with $A \subseteq U$ and $B \cap Z \subseteq V$. Because $Z$ is clopen in
$X$, the sets $U$ and $V \cup (X \setminus Z)$ are disjoint open subsets of $X$
separating $A$ and $B$. $\blacksquare$
