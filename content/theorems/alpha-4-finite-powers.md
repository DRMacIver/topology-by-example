---
name: 'Strong Fréchet selection in all finite powers with failure of $\alpha_4$ in the countable power'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, countable-strong-fan-tightness, almost-discrete, countable, t1, sequential]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Axes.realize
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a countable $T_1$ space $X$ with exactly one nonisolated
point, failing [$\alpha_3$](../properties/alpha-3.md), with these
properties.

* All finite powers of $X$ are
  [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
  and hence [have $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
* $X^{\mathbb N}$ has
  [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  and fails both [$\alpha_4$](../properties/alpha-4.md) and
  [sequentiality](../properties/sequential.md).

## Proof

Use [the supports of increasing heights](alpha-4-axes-supports.md) to
form [the union of the axes](alpha-4-axes-limits.md) $X$ in
$\prod_b X_b$. Retain the notation of the two results.

Each $X_b$ is $T_1$, since deleting a singleton other than $o$
leaves a neighbourhood of $o$. Thus $X$ is $T_1$. It is countable
as a union of countably many countable axes. Each point off the
origin is isolated by fixing its nonzero coordinate. The origin is
nonisolated since on each axis every neighbourhood of it contains
all but finitely many points of $R_1$.

*Finite powers.* Take decreasing sets $S_n\subseteq X^m$ and a point
$x\in\bigcap_n\overline{S_n}$. Enumerate each $S_n$ with repetitions
allowed. Append zeros to regard these enumerations and $x$ as lying
in $X^{\mathbb N}$, preserving the closure conditions. Take the
[selection](alpha-4-axes-limits.md) $y_r\in S_{n_r}$ with $n_r$
strictly increasing.

For each $k<m$, at most one $b$ has $y_r(k,b)\ne o$ eventually.
Indeed, $y_r(k)$ has at most one nonzero coordinate. Choose $a$
at least as large as every such $b$ for $k<m$. The selection gives
$$
 y_{\langle a,t\rangle}(k,b)\longrightarrow x(k,b)
$$
for all $k<m$ and all $b$ as $t\to\infty$. This is convergence
in $X^m$. The original row indices tend to infinity along this
block. Choose a subsequence whose $n$th row index is at least
$n$. Since the sets decrease, it selects from every $S_n$ and
still converges to $x$.

*Fan tightness.* Let $x$ belong to the closure of each of a sequence
of sets $S_n\subseteq X^{\mathbb N}$. Since $X$ is countable the
power has a [countable network](countable-power-countable-network.md)
and hence [countable tightness](locally-countable-network-implies-countable-tightness.md).
Enumerate a countable subset of each $S_n$ with $x$ in its closure,
and use the selection again. A basic neighbourhood of $x$ imposes
conditions at just finitely many pairs $(k,b)$. Choose $a$ at least
as large as the corresponding side indices $b$. The selected points
indexed by $\langle a,t\rangle$ eventually satisfy these conditions.
Thus their full selected range has $x$ in its closure. Complete the
selection by choosing arbitrarily in each unused row.

*Failure of $\alpha_4$.* No infinite row-finite $A\subseteq D$ is
admissible on every side. A height-zero support meeting $A$ infinitely
would be a test on side $1$. If there is no such support, the second
property of the supports gives a finite union of supports covering
$A$ except for finitely many points. On any side higher than all
their heights these supports are tests, so admissibility there would
force $A$ finite.

For $z\in D$ let $d(z)\in X^{\mathbb N}$ have the cell $z$ on
axis $b$ at the $b$th term. For each $n$, $d(n+1,m)\to d(o)$ as
$m\to\infty$ since every $R_{n+1}$ is admissible on each side.
A [diagonal subsequence](alpha-4-subsequence-diagonal.md) converging
to $d(o)$ would give an infinite row-finite set of cells admissible
on every side. Indeed, projection onto $(b,b)$ shows that the chosen
cells converge to $o$ on side $b$, where deleting $T\setminus\{o\}$
for any test $T$ leaves a neighbourhood of $o$.

Thus the countable power fails $\alpha_4$. The space $X$ must
fail $\alpha_3$, since [countable powers preserve $\alpha_3$](countable-power-alpha-3.md)
and [$\alpha_3$ implies $\alpha_4$](alpha-3-implies-alpha-4.md).

*Failure of sequentiality.* By countable strong fan tightness choose
one cell of each $R_{n+1}$ so that for the set $E$ of chosen cells
we have $d(o)\in\overline{d[E]}$. Every chosen row misses $o$,
so $d(o)\notin d[E]$.
Consider a convergent sequence in $d[E]$. If some coordinate
$(b,b)$ of its limit differs from $o$, the corresponding cells
are eventually constant since this coordinate is isolated. Otherwise
the cells converge to $o$ on every side. Their range is then
admissible on every side and hence finite, since it is row-finite.
In either case the sequence has finite range, closed by $T_1$.
Its limit belongs to $d[E]$, so $d[E]$ is sequentially closed
but not closed. $\blacksquare$
