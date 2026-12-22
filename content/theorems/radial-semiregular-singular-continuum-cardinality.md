---
name: Radial semiregular spaces when the continuum is singular
kind: general
concerns: {properties: [t0, semiregular, radial, density-at-most-c, cardinality-at-most-2-to-c]}
status: lean
lean: TopologyByExample.RadialDensity.mk_le_of_continuum_singular
---
## Statement

Suppose that $\mathfrak c$ is a singular cardinal. Let $X$ be a [T₀](../properties/t0.md),
[semiregular](../properties/semiregular.md) and [radial](../properties/radial.md) space of
[density at most $\mathfrak c$](../properties/density-at-most-c.md). Then
$|X|\le 2^{2^{<\mathfrak c}}$. In particular, if $2^{2^{<\mathfrak c}}=2^{\mathfrak c}$, then
$X$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $D$ be a dense set with $|D|\le\mathfrak c$. Let $U$ be a regular open set and $x\notin U$. Then
$x$ is in the closure of the open set $X\setminus\overline U$, and hence of $D\setminus\overline U$.
By radiality some transfinite sequence in $D\setminus\overline U$ converges to $x$. So $x$ belongs
to a regular open set $U$ exactly when every transfinite sequence in $D$ converging to $x$ is
eventually in $U$.

These sequences can be taken to have distinct terms and fewer than $\mathfrak c$ of them. Indeed,
radiality provides a well-ordered set of points of $D$ converging to $x$. A cofinal subset of least
size still converges to $x$. Its size is at most $\mathfrak c$ and is $1$ or a regular cardinal, so
it is less than $\mathfrak c$.

The order relation of such a sequence is a subset of $D\times D$ of size less than $\mathfrak c$.
For $\nu<\mathfrak c$ there are at most $\mathfrak c^\nu=2^{\aleph_0\cdot\nu}\le2^{<\mathfrak c}$
such subsets of size $\nu$, so there are at most $2^{<\mathfrak c}$ sequences altogether. Since $X$
is semiregular and T₀, a point is determined by the regular open sets containing it, and so by the
set of these sequences converging to it. $\blacksquare$
