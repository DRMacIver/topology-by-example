---
value: false
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp6009.not_compactOpenHomeoGroup
---
The isolated points are dense by [scatteredness](scattered.md). The upper end $x$ is approached by the sequence of isolated points $(0,0)$ in successively higher levels. It has no compact neighbourhood, since every neighbourhood contains an entire closed level. Each level is a deleted ordinal square, which is noncompact because the missing corner lies in its closure in the full Hausdorff square.

Choose a closed neighbourhood $C$ of $x$ whose complement lies in no compact set. Such a choice is possible, since otherwise any ultrafilter failing to converge to $x$ would contain the complement of some closed neighbourhood and hence a compact set. This would make the whole space compact. Discard an initial segment so that the sequence and its limit form a compact set $L$ inside $\operatorname{int} C$.

Suppose composition is continuous. There is then an identity neighbourhood $W$ such that every composite of two members sends $L$ into $\operatorname{int} C$. Shrink $W$ to finitely many conditions sending compact sets into prescribed open sets. Let $K$ be the union of those compact sets. Take an open neighbourhood $V$ of $x$ inside $C$ avoiding all controlled compact sets missing $x$ and lying inside each prescribed open set whose compact set contains $x$.

Choose a sequence point $a$ in $V$ and isolated points $b\in V\setminus K$ and $c\notin C\cup K$. Both transpositions $(a\,b)$ and $(b\,c)$ belong to $W$. The first moves points only within $V$ and the second fixes $K$ pointwise. Their composite sends $a$ to $c$, a contradiction.
