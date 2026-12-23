---
property: has-countable-dispersion-set
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.hasCountableDispersionSet
lean_proof: "TopologyByExample.BranchingSequences.GluedTree.hasCountableDispersionSet B"
---
Let $R$ be the set of all numbers $q$ and $\sqrt2+q$ with $q\in\mathbb Q$. Let $C$ be the set of all points of $\bigcup_nT_n$ with coordinates in $R$. This set is countable. We show that $T\setminus C$ is totally disconnected.

Let $S\subseteq T\setminus C$ be connected, and suppose that two points $s,t\in S$ satisfy $s_i<t_i$ for some $i$. There is a rational number $q$ with $s_i<\sqrt2+q<t_i$. Since $S$ is connected, some $w\in S$ satisfies $w_i=\sqrt2+q$. This number is irrational, so $w_{i+1}\le\sigma(w_i)=0$. For $j<i$ we have $\sigma(w_j)\ge w_{j+1}\ge w_i>0$, and so $w_j$ is rational. Hence $w\in C$, a contradiction.

Let $P$ be the countable set of all points of the space that are given by pairs. The complement of $C\cup P$ in the space is homeomorphic to a subspace of $T\setminus C$, because [points that belong to no pair have the same topology in both spaces](../../../glossary/identified-pairs-of-points.md). So it is totally disconnected. $\blacksquare$
