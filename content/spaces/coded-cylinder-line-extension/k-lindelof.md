---
value: true
status: lean
lean: TopologyByExample.LineCodedCylinderBase.kLindelof
---
Let $\mathcal U$ be a $k$-cover of $X$, and let $\mathcal W$ be the family of all $U\in\mathcal U$ with $J\subseteq U$.
If $K\subseteq S$ is compact, then $K\cup J$ is compact, because its intersection with $S$ is $K$. So $K\subseteq U$ for
some $U\in\mathcal W$.

If $U\in\mathcal W$, then $U\cap S\ne S$, since otherwise $U=X$. So the sets $U\cap S$ with $U\in\mathcal W$ form a
$k$-cover of $S$. The space $S$ is [second countable](../coded-cylinder-space/second-countable.md) and hence
[$k$-Lindelöf](../../theorems/second-countable-implies-k-lindelof.md). So there is a countable family
$\mathcal T\subseteq\mathcal W$ whose traces on $S$ form a $k$-cover of $S$.

Let $K\subseteq X$ be compact. Then $K\cap S$ is compact and lies in some $U\in\mathcal T$. As $J\subseteq U$, we have
$K\subseteq U$. So $\mathcal T$ is a $k$-cover of $X$. $\blacksquare$
