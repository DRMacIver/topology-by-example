---
value: true
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTree.biconnectedSpace
---
The proof for the [ultrafilter corkscrew tree over one point](../ultrafilter-corkscrew-tree-unit/biconnected.md) uses only that the base is totally disconnected. The space $X$ is [strongly connected](strongly-connected.md), so it is connected, since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md). It remains to show that two connected subsets with more than one point always intersect. First, let $E\in\mathcal U$. Growing suitable sets along the copies of $H_{\mathcal U}$ separates any two points of $X\setminus\{a_n:n\in E\}$ of which at least one is not in $\iota(B)$ by a relatively clopen set. So a connected subset of $X\setminus\{a_n:n\in E\}$ with more than one point is contained in $\iota(B)$. As $\iota$ is an embedding and $B$ is discrete, there is no such subset.

Secondly, let $A$ and $A'$ be connected subsets with more than one point. By the first step the set of all $n$ with $a_n\notin A$ is not in $\mathcal U$, so $\{n:a_n\in A\}\in\mathcal U$. The same holds for $A'$. Two members of $\mathcal U$ intersect, so $A\cap A'\ne\varnothing$. $\blacksquare$
