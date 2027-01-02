---
name: 'Uniformly bounded finite fibres preserve all five $\alpha$-properties in both directions'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, t2]
status: lean
lean: TopologyByExample.Alpha.bounded_fibres_iff
---
## Statement

Let $f:X\to Y$ be a closed continuous surjection from a
[Hausdorff](../properties/t2.md) space with $|f^{-1}\{y\}|\le m$
for a fixed natural number $m$ and every $y\in Y$.
For each $k\in\{1,1.5,2,3,4\}$, $X$ has $\alpha_k$ if and only if
$Y$ does.

## Proof

*From $X$ to $Y$.* All five properties
[descend](alpha-closed-map-descent.md).

*From $Y$ to $X$.* Fix $x\in X$ and choose a closed neighbourhood $D$ of
$x$ meeting the fibre of $f(x)$ only at $x$. Colour $X$ with $m$
colours, giving points in any one fibre distinct colours.
For each colour $c$ take $E_c$ to consist of $x$ together with the
points of that colour in $D$.

The restriction $f|_{E_c}$ is injective. A set in $E_c$ converges to
$x$ exactly when its image converges to $f(x)$. Indeed, if $U$ is
an open neighbourhood of $x$, the closed set $f[D\setminus U]$
misses $f(x)$, and each image point accounts for at most one point
of $E_c$. The forward implication follows from continuity.
Project the rows in $E_c$, apply $\alpha_k$ at $f(x)$ and pull
back the selected set within $E_c$. Injectivity preserves even the
disjointness condition, as in the forward argument of the
[injection test](alpha-injection-test.md). The
[finite local cover theorem](alpha-finite-local-cover.md) now gives
the result at $x$ in $X$. $\blacksquare$

For the four properties [other than $\alpha_{1.5}$](alpha-closed-map-fibres.md)
the bound may vary from fibre to fibre. Under
[$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md)
the conclusion for $\alpha_{1.5}$
[can fail even for open maps between compacta](alpha-first-second-retract.md).
