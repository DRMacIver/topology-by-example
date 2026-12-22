---
value: true
status: lean
lean: TopologyByExample.BranchLimits.pseudocompactSpace
---
Let $f$ be a continuous real function. It suffices to show that $f$ is bounded on $T$, because $T$ is dense. Suppose that it is not. Choose nodes $t_0,t_1,\dots$ with $|f(t_n)|>n$, and let $S$ be the set of these nodes. For every $c\in\mathbb R$ only finitely many elements $s$ of $S$ satisfy
$|f(s)|\leq c$. Since $|f|$ is unbounded on $S$, the set $S$ is infinite. By continuity every point $w$ has a neighbourhood on which $|f|\leq|f(w)|+1$, and this neighbourhood contains only finitely many elements of $S$. So $S$ is scarce.

There is $M\in\mathcal M$ such that $M\cap S$ is infinite. Otherwise $S\notin\mathcal M$, and $\mathcal M\cup\{S\}$ would contradict the maximality of $\mathcal M$. The point $M$ has a neighbourhood that contains only finitely many elements of $S$. But it contains all but finitely many
elements of $M$, a contradiction. $\blacksquare$
