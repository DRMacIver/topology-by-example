---
name: 'Under $\alpha_4$ and analytic convergence, the metric fan detects $F_{\sigma\delta}$-completeness'
kind: general
concerns:
  properties: [alpha-4, t2, frechet-urysohn]
  spaces: [metric-fan]
status: lean
lean: TopologyByExample.Alpha.SelectsOn.complete_iff_metricFan
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md).
Fix $x\in X$ and $f:\mathbb N\to X$ with range $D$. A set *converges*
to $x$ if every neighbourhood of $x$ misses only finitely many of
its points. Suppose [$\alpha_4$](../properties/alpha-4.md) holds
at $x$ for rows in $D$ and that
$$
 \mathcal C=\{I\subseteq\mathbb N:f(I)\text{ converges to }x\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in Cantor
space.

Then $\mathcal C$ is
[$F_{\sigma\delta}$-complete](alpha-finite-row-codes.md) if and only
if there is a topological embedding of the
[metric fan](../spaces/metric-fan/index.md) in $X$ sending its vertex
to $x$ and every other point into $D$.

## Proof

The hypotheses give [countably many tests](alpha-four-analytic-convergence.md)
for convergence. By the [trichotomy](alpha-positive-code-trichotomy.md),
$F_{\sigma\delta}$-completeness occurs precisely when there is a grid of
distinct points in $D$ on which a set converges to $x$ exactly when
it meets every row finitely.

*An embedded metric fan gives the grid.* Take the spines as rows.
The [vertex neighbourhoods](../spaces/metric-fan/results/open-sets.md)
contain all but finitely many whole spines, and one can omit any
single spine. Hence a subset of the grid converges to the vertex
exactly when it meets every spine finitely. Convergence in the embedded
subspace agrees with convergence in $X$.

*A grid gives an embedded metric fan.* Apply
[discrete refinement](alpha-discrete-grid-refinement.md), keeping
infinitely many rows and infinitely many points of each row so
the new grid $G$ is discrete and omits $x$. The convergence criterion
is unchanged. In $G\cup\{x\}$ each point of $G$ is isolated since
$\{x\}$ is closed.

Every neighbourhood of $x$ contains all but finitely many entire rows.
Otherwise choosing one omitted point on each of infinitely many rows
would yield an infinite converging set missing the neighbourhood.
Moreover, $x$ is outside the closure of each row. Otherwise the
Fréchet–Urysohn property would give a sequence in that row converging
to $x$. Its range would be infinite, since each term differs from $x$
and $X$ is $T_1$. This contradicts the criterion for convergence
on $G$. By finite intersections one may therefore omit any finite
collection of rows from a neighbourhood of $x$. These are exactly the
vertex neighbourhoods of the metric fan. $\blacksquare$

## The complementary case

Under the hypotheses, absence of this pointed copy is equivalent
to [convergence of some neighbourhood trace](alpha-four-fsigma-neighbourhood.md).
Indeed the trichotomy makes absence of the grid equivalent to the
$F_\sigma$ bound. The [sequential fan](alpha-four-pointed-sequential-fan.md)
detects failure of $\alpha_4$ itself.
