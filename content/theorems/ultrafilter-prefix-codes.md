---
name: Normality of a Cantor tree space gives codes for all sets of tips in its ultrafilter extension
kind: general
concerns: {properties: [normal, completely-normal, ultranormal]}
status: lean
lean: TopologyByExample.TipExtension.branches_code
---
## Statement

Let $Q\subseteq 2^\omega$. Suppose the ordinary Cantor-tree
space on $Q$ is normal. Take a free ultrafilter $F$ on the
lengths. At each branch $q\in Q$ use the image $U_q$ of $F$ by
$n\mapsto q\restriction n$, indexing the finite strings by
distinct natural numbers.

Then every subset of tips in the
[ultrafilter extension](ultrafilter-tips.md) has a
[code](ultrafilter-tips-normal.md).

## Proof

By the [eventual coding criterion](cantor-tree-tip-codes.md),
any $B\subseteq Q$ admits a set $P$ of finite strings such that
$q\restriction n\in P$ agrees with $q\in B$ for all sufficiently
large $n$, for each fixed $q$. Since $F$ is free, these sufficiently
large lengths form a member of $F$. Thus the indices of the strings
in $P$ belong to $U_q$ exactly for $q\in B$. $\blacksquare$
