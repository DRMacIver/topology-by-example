---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.coherent
---
## Proof

A set is *saturated* if it is an intersection of open sets. Let $K$ and $L$ be compact saturated sets. We show that $K\cap L$ is compact. If one of them contains $\omega$, it is $X$, and the claim holds. So suppose that $\omega\notin K$ and $\omega\notin L$.

*Claim: $K\cap N$ is compact, and $K\setminus N$ is finite.* Let $\mathcal V$ be a cover of $K\cap N$ by open subsets of $N$. For each $\ell_x\in K$ we have $x\in K$, because $K$ is saturated, so $x\in V$ for some $V\in\mathcal V$, and $\{\ell_x,c(x),d_x\}\cup V$ is open. These sets, the members of $\mathcal V$ and the singletons of the isolated points in $K$ cover $K$. A finite subcover gives finitely many members of $\mathcal V$ which cover $K\cap N$. For the second assertion take $\mathcal V=\{N\}$. Each set used has at most three points outside $N$, so $K\setminus N$ is finite.

The same holds for $L$. Since $N$ is Hausdorff, $K\cap L\cap N$ is compact. The set $K\cap L$ is the union of this set and a finite set, so it is compact. $\blacksquare$
