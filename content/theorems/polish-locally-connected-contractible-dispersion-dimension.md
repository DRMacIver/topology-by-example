---
name: Countable dispersion bounds dimension in locally connected contractible Polish spaces
kind: implication
hypotheses: [completely-metrizable, separable, locally-connected, contractible, has-countable-dispersion-set]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.DendriteTheory.dimAtMostOne_of_contractible_cds
---
## Statement

Let $X$ be a [locally connected](../properties/locally-connected.md)
[contractible](../properties/contractible.md) [Polish](../properties/polish.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

An embedded circle would contract inside the compact image of its
nullhomotopy. This image inherits a countable dispersion set and has
dimension at most one. The circle extension theorem would extend the
inverse parametrisation over the image, contracting the circle in
itself. Thus $X$ contains no circle.

The space is locally path connected by complete metrizability and
local connectedness. Any two different points are therefore joined
by a unique arc. Every connected set containing the two points
contains this arc, since the components of the complement of any
one of its interior points are open and path connected. Write $[a,b]$
for the arc, with $[a,a]=\{a\}$.

Choose continuous functions $g_n:X\to[0,1]$ so that for any compact
$K$ in any open $U$, some $g_n$ vanishes on $K$ and equals one outside
$U$. To obtain such a sequence, take finite unions of members of a
countable basis. By regularity and compactness two such unions $V,W$
can be chosen with $K\subseteq V\subseteq\overline V\subseteq W\subseteq U$.
Use Urysohn functions for all such pairs.

Fix a root $r$ and put
$$
h(x)=\sum_{n\ge0}2^{-n}\max_{z\in[r,x]}g_n(z).
$$
Each maximum varies continuously. Indeed, if $x,y$ lie in a connected
open set where $g_n$ has small oscillation, then $[x,y]$ lies there,
and $[r,y]\subseteq[r,x]\cup[x,y]$ with the analogous inclusion
after exchanging $x,y$. The series converges uniformly.

Given an open neighbourhood $V$ of $[r,x]$, there is $\delta>0$
such that
$$
h(y)-h(w)\ge\delta
\quad\text{if }y\notin V,\quad w\in[r,x]\cap[r,y].
$$
Take $\delta=2^{-n}$ for the function separating $[r,x]$ from
$X\setminus V$. All maxima are nondecreasing along rooted arcs,
and the $n$th increases from zero to one. In particular $h$ is
strictly increasing along each rooted arc, by applying the estimate
to a proper initial subarc and the complement of the final point.

For an open neighbourhood $U$ of $x$, compactness and strict increase
give $t<h(x)$ with $[r,x]\subseteq V=U\cup\{h<t\}$. Choose
$\varepsilon>0$ with $2\varepsilon<\delta$ for this $V$ and
$h(x)-\varepsilon>t$. The component of $x$ in
$\{|h-h(x)|<\varepsilon\}$ lies in $U$. Indeed, for any $y$ in
the component, the arc $[x,y]$ lies in it and meets
$[r,x]\cap[r,y]$, since the two closed arcs cover $[x,y]$ and
contain the respective endpoints. At any such meeting point $w$
we have $h(y)-h(w)<\delta$, forcing $y\in V$ and hence $y\in U$.

Split $X$ into the points of rational and irrational height. In either
part choose narrower strips with endpoints of the other kind.
Their traces are clopen, and the same holds for traces of their
components, open by local connectedness and closed in the strip.
These traces give a clopen basis in each part. The union of two
zero-dimensional subspaces of a separable metric space has dimension
at most one. $\blacksquare$
