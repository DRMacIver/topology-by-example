---
name: 'Countable rational first homology and small loops'
kind: general
concerns: {properties: [compact, first-countable, dim-at-most-one, locally-path-connected, path-connected, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.semiSimple_iff_countable_rat_firstHomology_of_curve
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md),
[first countable](../properties/first-countable.md) Hausdorff space,
[path connected](../properties/path-connected.md) and
[locally path connected](../properties/locally-path-connected.md), of
[covering dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if $H_1(X;\mathbb Q)$ is countable.

## Proof

*Semilocal simple connectivity gives countability.* The
[fundamental groups are finitely generated](compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md).
Abelianisation gives integral first homology. Tensoring with $\mathbb Q$ gives
rational first homology, which is then finite dimensional and countable.

*Countability gives semilocal simple connectivity.* Suppose this connectivity fails.
Some point $x$ has an embedded circle in every neighbourhood, by the
[circle-free neighbourhood criterion](no-circle-nearby-semilocally-simple.md).
Choose a decreasing basis of path connected open neighbourhoods $U_n$ at $x$.
In $U_0$ take a circle and join it to $x$ by a path. Going out along the path,
once around the circle and back gives a loop $\ell_0$.
The circle is closed by compactness and the Hausdorff property.
Since $X$ is normal, its parametrisation by angles extends to a
[circle-valued map](circle-extension-dimension-one.md) $g_0$ on $X$.
The image of $\ell_0$ has winding number one.

Inductively choose the next neighbourhood from strictly later in the basis, small
enough that its image under every earlier $g_i$ lies in an open semicircle.
Repeat the construction there to obtain $\ell_n$ and $g_n$.

For each binary sequence $b$ concatenate, in order, $\ell_n$ if $b_n=1$ and the
constant loop otherwise. Give the $n$th piece time $2^{-n-1}$ and take the endpoint
to be $x$. This is continuous at the endpoint because the pieces shrink to $x$.
For two sequences first differing at $n$, apply $g_n$. Their prefixes have the same
winding number and their entire tails after this piece lie in a semicircle. Their
winding numbers therefore differ by one in absolute value. The induced map on
rational first homology distinguishes the classes. This injects the uncountable
set of binary sequences into $H_1(X;\mathbb Q)$, a contradiction. $\blacksquare$
