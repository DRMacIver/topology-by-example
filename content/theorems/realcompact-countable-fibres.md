---
name: Countable fibres over a realcompact metrizable space
kind: general
concerns:
  properties: [completely-regular, t0, metrizable, realcompact, hereditarily-realcompact]
status: lean
lean: TopologyByExample.hereditaryRealcompact_of_countable_fibres
---
## Statement

Let $X$ be a completely regular $T_0$ space. If there is a continuous
map $f:X\to Y$ with countable fibres into a
[realcompact](../properties/realcompact.md)
[metrizable](../properties/metrizable.md) space, then $X$ is
[hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

The hypotheses pass to every subspace of $X$, so it suffices to prove
realcompactness. Let $\mathcal F$ be an ultrafilter on $X$ along which
every continuous real function has a finite limit. Since $Y$ is
realcompact, $f$ has a limit $y$ along $\mathcal F$.

Suppose $\mathcal F$ has no limit in $X$. For each $d\in D=f^{-1}(y)$,
choose a neighbourhood of $d$ outside $\mathcal F$. By complete
regularity there is a continuous $g_d:X\to[0,1]$ vanishing at $d$ and
equal to one off this neighbourhood. Then the map
$$
G(x)=(f(x),(g_d(x))_{d\in D})
$$
has limit $(y,\mathbf 1)$ along $\mathcal F$. This point lies outside
the image since $g_d(d)=0$ for each $d\in D$. The target is metrizable
by countability of $D$. The reciprocal of the distance from $G(x)$
to $(y,\mathbf 1)$ is therefore continuous and unbounded along
$\mathcal F$, a contradiction. The ultrafilter criterion for
realcompactness gives the conclusion. $\blacksquare$
