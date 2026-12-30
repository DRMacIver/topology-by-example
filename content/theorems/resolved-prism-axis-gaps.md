---
name: 'A nontrivial countable closed partition of the midpoint axis'
kind: general
concerns:
  properties: [connected, sigma-connected, strongly-choquet]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.not_sigma_connected
---
## Statement

Let $E\subseteq(-1,1)$ meet every nonempty open subinterval
uncountably. The [midpoint axis](resolved-prism-axis-fixed.md)
$A_E$, defined as there but without assuming the Luzin condition,
is not [$\sigma$-connected](../properties/sigma-connected.md).

## Proof

Write $w_a(t)=\sin(1/(t-a))$ for $t\ne a$ and $w_a(a)=0$.
Call an interval $[a,b]$ suitable if $a<b$, both endpoints are
sites, and $|w_a(b)|>1/2$. This last condition is symmetric in $a,b$.
From any site $a$ there are such $b$ arbitrarily close on the right.
Indeed the wave takes value $1$ arbitrarily close to $a$, so its
absolute value stays above $1/2$ on an open interval containing sites.

Start with a suitable interval. Within each suitable interval $[a,b]$
choose two further sites $a<c<d<b$ so that

* $[a,c]$ and $[d,b]$ are suitable and each has length less than
  half that of $[a,b]$,
* $|w_b|>1/2$ on $[a,c]$ and $|w_a|>1/2$ on $[d,b]$.

This uses the same oscillations on either side and continuity of
the wave of the opposite endpoint. Remove the **closed** gap
$[c,d]$ and repeat on $[a,c]$ and $[d,b]$. All later gaps are strictly
inside these intervals. Consequently all the gaps of this countable
binary tree are pairwise disjoint.

For each interval $[a,b]$ in the tree let $R_{a,b}$ consist of the
axis points with positions in $(a,b)$ outside all gaps at and below
that node. Every point of $R_{a,b}$ lies in $R_{a,c}$ or $R_{d,b}$.
Following the nested intervals containing its position, it cannot
always go left, since those intervals shrink to $a$. At its first
right turn the wave $|w_a|$ exceeds $1/2$. Likewise $|w_b|>1/2$ by
the first left turn.

Thus the closure of $R_{a,b}$ in the axis stays strictly over
$(a,b)$. Indeed position is continuous, and the continuous coordinate
$z_a$ equals $w_a$ on the axis. Its absolute value is at least
$1/2$ throughout the closure and zero at $p_a$. The same excludes
$p_b$. Also,
$$
\overline{R_{a,b}}\subseteq
\overline{R_{a,c}}\cup\overline{R_{d,b}}.
$$
Iteration shows that the closure misses every gap, so $R_{a,b}$ is
closed.

Use the set $R_{a,b}$ of the starting interval, the two outside
tails $\{p_t:t\notin(a,b)\}$ together, and one part for each closed
gap. These disjoint sets cover the axis. Each is closed by the
argument above or by continuity of position. The tails and the
first gap are nonempty, so the partition is nontrivial.
$\blacksquare$

When $E$ also satisfies the [Luzin condition](luzin-resolution-sites.md),
the axis is [connected and strongly Choquet](resolved-prism-axis-fixed.md).
So local connectedness cannot be dropped from the theorem that
[connected, locally connected, strongly Choquet spaces are σ-connected](connected-locally-connected-strongly-choquet-implies-sigma-connected.md).
Compactness is what fails in
[Sierpiński's theorem](sierpinski-theorem.md).
