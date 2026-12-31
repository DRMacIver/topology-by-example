---
name: 'Restricting ultrafilter limits in coherent spaces'
kind: general
concerns:
  properties: [locally-compact, coherent, well-filtered, countable-dimensional, t-d, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.of_coherent
---
## Statement

Suppose $X$ is [locally compact](../properties/locally-compact.md),
[coherent](../properties/coherent.md) and [well-filtered](../properties/well-filtered.md).
Suppose also that within each singleton closure the generic points
form a relative $G_\delta$. For any ultrafilter $p$ converging to $x$
there are decreasing compact sets $K_n\in p$ such that, writing $L$
for the set of limits of $p$, every open neighbourhood $W$ of $x$
contains $K_n\cap L$ for some $n$.

## Proof

The set $L=\bigcap_{A\in p}\overline A$ is closed. The compact
saturated sets in $p$ form a nonempty family closed under finite
nonempty intersections by coherence. By compactness each meets $L$.
Well-filteredness gives a point $z\in L$ in their intersection.
Every neighbourhood of each limit contains a compact saturated
neighbourhood of that limit, by taking the saturation of a compact
neighbourhood inside an open one. Thus $z$ lies in every such
neighbourhood, and $L=\overline{\{z\}}$.

Take countably many open neighbourhoods $V_n$ of $z$ cutting out
the generic points in $L$. Choose compact saturated neighbourhoods
$K_n$ of $z$ successively inside $V_n$ and the interior of the
preceding compact set, starting inside $V_0$. They belong to $p$.
Each open neighbourhood $W$ of $x$ contains $z$ and hence every
generic point of $L$. Thus
$$
\bigcap_n K_n\subseteq W\cup(X\setminus L).
$$
By well-filteredness some $K_n$ lies in this open set.
$\blacksquare$
