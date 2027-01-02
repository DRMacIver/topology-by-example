---
name: 'Finite deletions from converging rows in a Fréchet–Urysohn space'
kind: general
concerns:
  properties: [frechet-urysohn, countable, partial-transversal-dichotomy]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.cofinite_thinning
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md),
let $f\colon\mathbb N\to X$ be surjective and fix $x\in X$.
Suppose the family
$$
 \mathcal J_{x,f}=
 \{I\subseteq\mathbb N\mid f[I]\text{ misses some neighbourhood of }x\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md), using characteristic
functions. The enumeration $f$ may repeat values.

A set *converges* to $x$ if every neighbourhood of $x$ contains
all but finitely many of its points. Let $S_n$ be sets converging
to $x$, allowing overlaps and finite sets. Suppose no set
converging to $x$ meets infinitely many $S_n$ in infinite sets.

Then there are $T_n\subseteq S_n$ with $S_n\setminus T_n$ finite
such that every set converging to $x$ meets only finitely many $T_n$.

## Proof

Let $\mathcal C_x$ consist of the sets converging to $x$ and put
$\mathcal I=\mathcal C_x^\perp$. By the
[neighbourhood test for convergence](transversal-convergence-kernel.md),
$\mathcal C_x$ is itself an orthogonal. Hence
$\mathcal I^\perp=\mathcal C_x$ and
$\mathcal I^{\perp\perp}=\mathcal I$.

Surjectivity makes $X$ countable. By
[reading the avoidance family through $f$](transversal-analytic-avoidance.md),
the sets in $2^X$ missing some neighbourhood of $x$ form an analytic
family. The [Fréchet–Urysohn argument](transversal-analytic-avoidance.md)
therefore makes $\mathcal I$ analytic.

Since $\emptyset\in\mathcal I$, there is a continuous map from
[Baire space](../spaces/baire-space/index.md) onto $\mathcal I$,
giving clopen membership tests. All the $S_n$ are in
$\mathcal I^\perp$, and by hypothesis each member of
$\mathcal I^\perp$ has infinite intersection with only finitely
many $S_n$. The [cofinite thinning theorem](transversal-cofinite-thinning.md)
gives the required $T_n$. $\blacksquare$

## Infinite rows

For pairwise disjoint countably infinite rows this gives the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
at $x$. If the first alternative fails, every $T_n$ above remains
infinite. An infinite partial transversal of these sets would meet
infinitely many of them, so it cannot converge to $x$. $\blacksquare$
