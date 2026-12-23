---
property: anticompact
value: true
status: lean
lean: TopologyByExample.SeparableRefinement.anticompactSpace
lean_proof: "TopologyByExample.SeparableRefinement.anticompactSpace X"
---
Let $S\subseteq X$ be infinite. We show that $S$ is not compact in $X_{\mathcal M}$. The space $X$ is Hausdorff, so $S$ contains an infinite set $N$ that is discrete in the topology of $X$. We show that $N$ is nowhere dense in $X$. Otherwise there is a nonempty open set $U\subseteq\overline N$. It contains a point $a\in N$. Let $V$ be open in $X$ with $V\cap N=\{a\}$. The open set $U\cap V$ is contained in the closure of $V\cap N$, which is $\{a\}$. So $a$ is an isolated point of $X$, a contradiction.

Since [nowhere dense sets are members of $\mathcal M$](../../../theorems/maximal-codense-ideals.md), all subsets of $N$ are in $\mathcal M$. By the [basic properties](../../../glossary/maximal-codense-ideal.md) of refinements, $N$ is closed and discrete in $X_{\mathcal M}$. So $S$ contains an infinite closed discrete subset, and it is not compact. $\blacksquare$
