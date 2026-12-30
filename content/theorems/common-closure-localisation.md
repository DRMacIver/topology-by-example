---
name: 'Under the common closure condition each uncountable closed set of common coordinate limits contains the image of a common closure point'
kind: general
concerns:
  properties: [perfectly-normal, second-countable]
status: lean
lean: TopologyByExample.BoundaryGerms.Coordinates.near
---
## Statement

Let $e:X\to Y$ be a continuous injection into a
[second-countable](../properties/second-countable.md),
[perfectly normal](../properties/perfectly-normal.md) space.
Suppose $e$ satisfies the [common closure condition](common-closure-countable-intersections.md).
Let $A_n\subseteq X$ and suppose
$$
K\subseteq\bigcap_n\overline{e[A_n]}
$$
is uncountable and closed in $Y$. Then some point of
$\bigcap_n\overline{A_n}$ maps into $K$.

## Proof

Write $K=\bigcap_n U_n$ with each $U_n$ open. By normality take
open $V_n$ with $K\subseteq V_n\subseteq\overline{V_n}\subseteq U_n$.
Put $F_n=\overline{A_n\cap e^{-1}[V_n]}$. Every neighbourhood
of any $y\in K$ meets $e[A_n]$ inside $V_n$, so
$K\subseteq\overline{e[F_n]}$ for every $n$.

By the [closed set form](common-closure-countable-intersections.md)
of the common closure condition, the $F_n$ have a common point
$x$. It lies in every $\overline{A_n}$ and continuity gives
$e(x)\in\bigcap_n\overline{V_n}=K$. $\blacksquare$
