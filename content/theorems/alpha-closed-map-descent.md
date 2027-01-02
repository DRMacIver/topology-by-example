---
name: 'Descent of all five $\alpha$-properties at a fibre with finitely many non-isolated points'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, t2]
status: lean
lean: TopologyByExample.Alpha.selects_of_finite_on_derived
---
## Statement

Let $f:X\to Y$ be a closed continuous surjection with
[Hausdorff](../properties/t2.md) domain. Fix $y\in Y$ and put
$F=f^{-1}\{y\}$. Assume only finitely many points of $F$ are
non-isolated in $X$.

For each $k\in\{1,1.5,2,3,4\}$, if $X$ has $\alpha_k$ at every
point of $F$ then $Y$ has $\alpha_k$ at $y$. The other fibres are
unrestricted.

## Proof

First suppose $F$ itself is finite. For each $x\in F$ choose a
closed neighbourhood $D_x$ meeting $F$ just at $x$. This uses only
Hausdorff separation of $x$ from the other finitely many points.

On $f[D_x]$ choose a section $s_x$ with values in $D_x$. For any
$S\subseteq f[D_x]$ we have
$$
S\longrightarrow y\quad\Longleftrightarrow\quad s_x[S]\longrightarrow x,
$$
where convergence means that each neighbourhood misses only finitely
many points. Indeed, for every open neighbourhood $U$ of $x$,
$f[D_x\setminus U]$ is closed and misses $y$. The section sends
all of $S$ outside this closed set into $U$. The other implication
uses continuity of $f$. Lift the input rows using
$s_x$, apply $\alpha_k$ at $x$ and project the result. This is the
forward argument of the [injection test](alpha-injection-test.md).
Every required intersection or difference is preserved because the
section is injective.

The interiors of the $D_x$ cover $F$. The complement of the image
of what they miss is a neighbourhood of $y$ contained in
$\bigcup_{x\in F}f[D_x]$. The
[finite local cover theorem](alpha-finite-local-cover.md) gives
$\alpha_k$ at $y$.

For the general case, remove from $X$ all points of $F$ isolated
in $X$. The remaining subspace is closed. If it still meets $F$,
the restricted map is a closed continuous surjection with finite
fibre at $y$, so the first argument applies. Otherwise its image
is $Y\setminus\{y\}$ and $y$ is isolated. $\blacksquare$

In particular all five properties descend under closed continuous
finite-to-one surjections from Hausdorff spaces, by applying the
result at each point of the image.
