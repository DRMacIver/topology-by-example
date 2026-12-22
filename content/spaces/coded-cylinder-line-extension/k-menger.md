---
value: false
status: lean
lean: TopologyByExample.LineCodedCylinderBase.not_kMenger
---
*If $X$ is $k$-Menger, then so is $S$.* Let $(\mathcal U_n)$ be a sequence of $k$-covers of $S$. For $U\in\mathcal U_n$
the set $U\cup J$ is open in $X$, because its complement $S\setminus U$ is closed in $S$ and hence in $X$. It is a proper
subset of $X$. If $K\subseteq X$ is compact, then $K\cap S$ is compact, so $K\cap S\subseteq U$ for some
$U\in\mathcal U_n$, and $K\subseteq U\cup J$. So the sets $U\cup J$ with $U\in\mathcal U_n$ form a $k$-cover of $X$.
Finite selections from these covers which together form a $k$-cover of $X$ have traces on $S$ which together form a
$k$-cover of $S$.

*The space $S$ is not $k$-Menger.* It is [second countable](../coded-cylinder-space/second-countable.md). If it were
$k$-Menger, it would be [hemicompact](../../theorems/first-countable-k-menger-implies-hemicompact.md) and hence
[weakly locally compact](../../theorems/first-countable-hemicompact-implies-weakly-locally-compact.md). But
[some point of $S$ has no compact neighbourhood](../coded-cylinder-space/weakly-locally-compact.md). $\blacksquare$
