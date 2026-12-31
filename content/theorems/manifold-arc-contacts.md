---
name: Removing intersections of an arc with its image while preserving the fixed set
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.remove_arc_contacts
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space and
$h\colon X\to X$ a homeomorphism with fixed set $F$. Let
$e\colon\mathbb R^m\to X$ be an open embedding, where $m\ge4$, and
let $a(s)=e(sv)$ for $0\le s\le 1$ and $0<\lVert v\rVert_\infty<1$.
Write $\Gamma=a([0,1])$.

There is an isotopy $G_t$ of $X$ from the identity fixing every
point outside $e(\mathbb R^m)\setminus F$ throughout such that
$$
\operatorname{Fix}(G_1h)=F,\qquad
G_1h(\Gamma)\cap\Gamma=F\cap\Gamma.
$$
Each $G_t$ is a homeomorphism, with both $G_t(y)$ and $G_t^{-1}(y)$
continuous in $(t,y)$.

## Proof

Put $O=e(\mathbb R^m)\setminus F$. Among isotopies from the identity
fixing the complement of $O$, consider the family $Y$ of those $P$
for which $P_1h$ has exactly the fixed set $F$. The stationary
isotopy belongs to $Y$. Take the closure of $Y$ in the
[complete metric of isotopies](manifold-small-isotopy-match.md),
using uniform convergence of maps and inverses at all times.
Members of $\overline Y$ still fix the complement of $O$.

Write $X\setminus F$ as a countable union of compact sets. On each,
the condition that $P_1h$ have no fixed point is open in
$\overline Y$ by compactness, and dense since it holds on $Y$.
It remains to impose countably many more open dense conditions,
one for each compact set $C$ in an exhaustion of
$[0,1]\setminus a^{-1}(F)$. Require
$$
P_1h(a(C))\cap\Gamma=\varnothing.
$$
This too is open by compactness.

For density, start with $P\in Y$. The compactum $P_1h(a(C))$
misses $F$, since $P_1h$ fixes $F$ and is injective. Choose an open
neighbourhood $D$ of its intersection with $\Gamma$ whose closure
lies in $O$. The compactum lies on chart lines in the chart
$P_1h\circ e$. By
[moving it off the segment](manifold-lines-off-plane.md), we can
achieve the required disjointness by postcomposing with an
arbitrarily small isotopy $H_t$ fixing the complement of $D$.
The displacement of $P_1h$ has a positive lower bound on
$\overline D$, so a sufficiently small motion introduces no fixed
point there. Outside $D$, the equation $H_1P_1h(x)=x$ is equivalent
to $P_1h(x)=x$ because $H_1$ fixes $x$. Thus $H_tP_t$ belongs to
$Y$. It is arbitrarily close to $P$ in both directions, by uniform
continuity of $(t,y)\mapsto P_t^{-1}(y)$ and the identical
displacement bound for $H_t^{-1}$.

Baire's theorem gives an isotopy in $\overline Y$ satisfying
all the conditions. Its endpoint composed with $h$ fixes $F$,
has no other fixed points, and maps $\Gamma\setminus F$ off
$\Gamma$. $\blacksquare$
