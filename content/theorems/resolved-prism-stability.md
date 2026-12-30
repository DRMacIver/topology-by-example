---
name: 'A homotopy cannot enter or leave most exceptional fibres'
kind: general
concerns:
  properties: [pseudocompact, second-countable, connected, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.stability
---
## Statement

Let $P$ be a compact connected second countable Hausdorff space
and $M$ [pseudocompact](../properties/pseudocompact.md).
Assume the [Luzin condition](luzin-resolution-sites.md) for the
[resolved prism](resolved-prism.md) $X_E$. For every continuous
$H:P\times M\to X_E$ there is a countable $C\subseteq E$ such
that for every $x\in E\setminus C$ and $m\in M$, the set

$$
\{s\in P:H(s,m)\in F_x\}
$$

is either empty or all of $P$.

## Proof

The product $P\times M$ is pseudocompact. Indeed the maximum
over $P$ of the absolute value of a continuous real function on
the product depends continuously on $m$. Upper bounds persist on
a neighbourhood by compactness of $P$, and lower bounds persist by
testing at a maximizer. Thus the maximum is bounded on $M$.

Choose a dense sequence $(s_n)$ in $P$. Apply
[labelled saturation](resolved-prism-labelled-saturation.md) to
$H$ with the label

$$
(s,m)\longmapsto \big(s,(\pi H(s_n,m))_{n\in\mathbb N}\big)
$$

in $P\times B^{\mathbb N}$. Take $C$ to be the countable exceptional
set given there.

Fix $x\notin C$ and $m$. The displayed set of parameters is closed.
If it contains $s$, choose a point of $F_x$ whose $z_x$ coordinate
differs from that of $H(s,m)$. There is an $m'$ mapping to that
point at the same parameter $s$, with the same label. The projected
trajectories for $m$ and $m'$ agree on a dense set, hence everywhere.

Their $z_x$ coordinates remain distinct near $s$. Two points with
the same projection and different $z_x$ coordinates must both lie
in $F_x$. Thus the displayed set is open as well, and connectedness
gives the result. $\blacksquare$
