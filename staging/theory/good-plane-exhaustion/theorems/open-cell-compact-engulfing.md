---
name: Compact engulfing in nested open cells
kind: general
status: lean
lean: TopologyByExample.BrownMonotone.exists_engulfing
references:
- source: daverman-venema-embeddings
  locator: Lemma 6.2.3, p. 285
  note: The two radial motions used for engulfing
---
## Statement

Let $X$ be Hausdorff and let $E$ be a real normed vector space whose closed
balls are compact. Suppose $U\subseteq V$ are open subsets of $X$, both
homeomorphic to $E$. For compact sets $K\subseteq U$ and $L\subseteq V$,
there is a homeomorphism $h:X\to X$ fixing every point of $K$ and of
$X\setminus V$ such that $L\subseteq h(U)$.

## Proof

Choose coordinates on $U$ and $V$ with a common center. Inside $U$, choose
two concentric closed balls $B_0\subseteq\operatorname{int}B_1$ in the
coordinates of $V$.

In the coordinates of $U$, radially compress $K$ into
$\operatorname{int}B_0$. The radial change can be chosen to equal the
identity beyond a sufficiently large radius. Extending by the identity
outside $U$ gives an ambient homeomorphism $\rho$ preserving $U$ and $V$.

In the coordinates of $V$, choose a radial homeomorphism $\sigma$ fixing
$B_0$ and expanding $B_1$ to contain $\rho(L)$. It too can fix everything
beyond a larger radius and extend by the identity outside $V$. Both motions
use increasing piecewise affine changes of radius; their supports are
contained in compact coordinate balls.

Set $h=\rho^{-1}\circ\sigma\circ\rho$. Since $\rho(K)\subseteq B_0$,
the map $h$ fixes $K$. Both factors fix $X\setminus V$, while
$\rho(L)\subseteq\sigma(B_1)\subseteq\sigma(U)$ gives
$L\subseteq h(U)$. $\blacksquare$
