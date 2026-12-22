---
value: true
status: lean
lean: TopologyByExample.BetaReflectionTree.sequentiallyDiscreteSpace
---
Since the space is [homogeneous](homogeneous.md), it is enough to consider sequences converging to
the empty word. We show that for every infinite set $S$ of nonempty words there is an open set $U$
containing $\varnothing$ with $S\setminus U$ infinite. It follows that the terms of a sequence
converging to $\varnothing$ form a finite set, since only finitely many of them are outside a given
neighbourhood of $\varnothing$. Finite sets are closed, so the sequence is eventually $\varnothing$.

Suppose that an open set $V(l)\subseteq K$ containing the first letter of $l$ is given for each
nonempty word $l$. Define $U$ recursively. It contains $\varnothing$ and no word of length one, and
$xzt\in U$ if $t\in U$ and $x\in V(zt)$. This set is open. Indeed, consider the letters $x$ with
$x\cdot w\in U$. There are none for $w=\varnothing$. For $w=zt$ with $t\in U$ they form $V(zt)$,
since $z\in V(zt)$ and $z\cdot w=t$. For $w=zt$ with $t\notin U$ there are none.

For a nonempty word $zt$ let $E(zt)$ be the set of letters $x\ne z$ with $xzt\in S$. Suppose first
that some $E(zt)$ is infinite. Since $\beta\mathbb N$ has no nontrivial convergent sequence,
there is an open $V(zt)$ containing $z$ with $E(zt)\setminus V(zt)$ infinite. Take all the other sets
$V(l)$ equal to $K$. Then $U$ omits the words $xzt$ with $x\in E(zt)\setminus V(zt)$.

Otherwise every $E(l)$ is finite. Take $V(l)=K\setminus E(l)$. Then $U$ contains no point of $S$. $\blacksquare$
