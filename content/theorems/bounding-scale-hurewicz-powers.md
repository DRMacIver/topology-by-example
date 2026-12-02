---
name: Finite powers of a bounding scale with finite sets
kind: general
status: lean
lean: TopologyByExample.ScaleSets.hurewicz_finite_power
references:
- source: tsaban-2017-selection
  locator: Theorem 2.15
- source: tsaban-zdomskyy-2010-scales
  locator: Lemma 2.5, Theorem 2.14 and §4
---
## Statement

Let $(f_\alpha)_{\alpha<\mathfrak b}$ be a [$\mathfrak b$-scale](bounding-scales.md), and give
$$A=[\mathbb N]^{<\omega}\cup\{\operatorname{range}(f_\alpha):\alpha<\mathfrak b\}$$
the subspace topology of $2^{\mathbb N}$.
Every finite power $A^k$ is [Hurewicz](selection-principles.md).

## Proof

We prove by induction on $k$ that every continuous $\Psi:A^k\to\mathbb N^{\mathbb N}$ has bounded image.
The [continuous-image characterisation](selection-continuous-images.md) then applies, since these powers are zero-dimensional and second countable.
The case $k=0$ has a singleton domain.

*Control near the finite sets.*
For $n\in\mathbb N$, let $K_n$ be the family of subsets of $\mathbb N$ having at most $n$ elements.
It is closed in Cantor space: having at least $n+1$ elements is witnessed on finitely many coordinates.
Thus $K_n^k$ is compact and lies in $A^k$.
The function $x\mapsto\Psi(x)(n)$ is bounded there, say by $b$.
The set where this bound holds is open in $A^k$, so it is the intersection of $A^k$ with an ambient open set containing $K_n^k$.
By compactness, there is one finite prefix length $m$ such that every tuple agreeing to length $m$ with a tuple of $K_n^k$ lies in that open set.
Take $g(n)\geq m,b$.
If each coordinate of $x$ has at most $n$ elements below $g(n)$, truncate its coordinates at $g(n)$.
The truncated tuple belongs to $K_n^k$ and agrees with $x$ on the required prefix.
Consequently
$$
\bigl(\forall i<k\quad |x_i\cap[0,g(n))|\leq n\bigr)
\quad\Longrightarrow\quad \Psi(x)(n)\leq g(n).
$$

*Bounding a common tail.*
Replace each output by a continuously chosen increasing pointwise majorant, for example $n+\sum_{j\leq n}\Psi(x)(j)$.
It suffices to bound these increasing outputs.
Choose $\alpha$ so that $I=\{n:g(n)<f_\alpha(n)\}$ is infinite.
For $\beta\geq\alpha$, eventually $f_\alpha(n)\leq f_\beta(n)$.
At sufficiently late $n\in I$, the range of $f_\beta$ therefore has at most $n$ elements below $g(n)$.
A finite set has the same property for every sufficiently large $n$.
Thus, for every tuple whose coordinates are finite sets or scale points with indices at least $\alpha$, the displayed bound holds eventually along $I$.
An increasing function bounded by $g$ eventually on $I$ is eventually bounded on all of $\mathbb N$: at $n$, use $g(r(n))$, where $r(n)$ is the least element of $I$ at least $n$.
This bounds the image of that common tail.

*The remaining tuples.*
Any remaining tuple has a coordinate equal to a scale point with index below $\alpha$.
Fixing that coordinate leaves a continuous map on $A^{k-1}$, whose image is bounded by induction.
There are fewer than $\mathfrak b$ choices of the fixed coordinate and its earlier index.
By the definition of $\mathfrak b$, their bounds have a common eventual bound.
Taking its pointwise maximum with the tail bound bounds the entire image.
This completes the induction. $\blacksquare$
