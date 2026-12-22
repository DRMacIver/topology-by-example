---
value: false
status: lean
lean: TopologyByExample.BranchLimits.not_countablyMetacompact_sum
---
For $n\in\mathbb N$ let $E_n=\{(d,k)\in I:k\geq n\}$. A basic neighbourhood of a point of $I$ contains no other point of $I$, and the basic neighbourhoods of all other points contain no point of $I$. So every subset of $I$ is closed, and in particular $E_n$ is
closed. The sets $E_n$ decrease and have empty intersection.

Suppose that the space is countably metacompact. By the theorem on
[decreasing closed sets in countably metacompact spaces](../../theorems/countably-metacompact-decreasing-closed-sets.md) there are open sets $G_n\supseteq E_n$ with $\bigcap_nG_n=\emptyset$.

The sets $A_n=C\setminus G_n$ cover the uncountable set $C$, so some $A_n$ is uncountable. Let $d$ be a sequence of elements of $A_n$ whose set $D$ of terms is dense in $A_n$ for the product topology. The closure of $D$ in $C$ contains $A_n$, so the closed set of accumulation
points of $D$ in $C$ is uncountable. It has cardinality $\mathfrak c$, since uncountable closed subsets of the Cantor set have cardinality $\mathfrak c$. So $i=(d,n)$ belongs to $I$, and $i\in E_n\subseteq G_n$. Since $G_n$ is
open, there is $k$ with $B_{i,k}\subseteq G_n$. Then $x_{i,k}\in G_n$. But $x_{i,k}$ is a term of $d$, so it belongs to $A_n$, a contradiction. $\blacksquare$
