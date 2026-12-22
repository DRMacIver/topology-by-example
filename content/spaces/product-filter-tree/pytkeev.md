---
value: true
status: lean
lean: TopologyByExample.FilterTree.pytkeevSpace_product
---
Let $s\in\overline A\setminus A$. The set $M$ of all $n$ for which $A\cap\operatorname{cone}(s\frown n)$ is not empty [does not belong to $I$](../summable-filter-tree/index.md). So the set $L$ of all $a\in\mathbb N$ with infinitely many $b$ such that $(a,b)\in M$ is infinite. For each $n\in M$ choose a point $y_n\in A\cap\operatorname{cone}(s\frown n)$. These points are pairwise different. For $a\in L$ and $j\in\mathbb N$ let
$$
B_{a,j}=\{y_{(a,b)}:b\ge j,\ (a,b)\in M\}.
$$
These are countably many infinite subsets of $A$.

A neighbourhood of $s$ contains $\operatorname{star}(s,J)$ for some $J\in I$. There is an $a\in L$ for which the column $\{b:(a,b)\in J\}$ is finite. If $j$ is larger than all its elements, then $B_{a,j}\subseteq\operatorname{star}(s,J)$. $\blacksquare$
