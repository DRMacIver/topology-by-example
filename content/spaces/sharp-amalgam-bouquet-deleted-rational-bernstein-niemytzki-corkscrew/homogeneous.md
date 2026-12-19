---
value: false
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew.not_homogeneousSpace
---
A point $\iota_b(y)$ with $y \notin P$ has the metrizable open neighbourhood $\iota_b(Y \setminus
P)$. Let $b_0$ be the ideal end of the corkscrew, regarded as a point of $B$. If $N$ were a
metrizable open neighbourhood of $b_0$ in $X$, then $N \cap B$ would be a metrizable open
neighbourhood of $b_0$ in $B$. No such neighbourhood exists, because no open neighbourhood $V$ of
the ideal end $e$ is even completely regular. Suppose it were. Open subspaces of completely regular spaces are completely regular, and the undeleted
corkscrew is Hausdorff, so we may shrink $V$ to an open neighbourhood whose closure in the undeleted
corkscrew misses the deleted end. The
corkscrew is [regular](../deleted-rational-bernstein-niemytzki-corkscrew/regular.md), so $e$ has a
closed neighbourhood $N \subseteq V$ in $B$. Take a continuous $g \colon V \to [0, 1]$ with
$g(e) = 0$ and $g = 1$ on $V \setminus \operatorname{int} N$; extending $g$ by $1$ off $V$ gives a
continuous $f \colon B \to [0, 1]$ with $f(e) = 0$ and $f = 1$ outside $N$. Giving the deleted end the
value $1$ would separate the two ends of the undeleted corkscrew by a continuous function, and
[there is none](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md). So no
homeomorphism of $X$ takes $\iota_b(y)$ to $b_0 = e$. $\blacksquare$
