---
name: 'Under $\alpha_4$, an $F_\sigma$ criterion for a converging neighbourhood'
kind: general
concerns:
  properties: [alpha-4, frechet-urysohn, t2]
status: lean
lean: TopologyByExample.Alpha.SelectsOn.fSigma_iff_neighbourhood
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md).
Fix $x\in X$ and a map $f:\mathbb N\to X$ with range $D$.
Say a set *converges* to $x$ if every neighbourhood of $x$ misses
only finitely many of its points. Suppose
[$\alpha_4$](../properties/alpha-4.md) holds at $x$ for rows in $D$.

Then
$$
 \mathcal C=\{I\subseteq\mathbb N:f(I)\text{ converges to }x\}
$$
is [$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md) in Cantor
space if and only if $D\cap U$ converges to $x$ for some neighbourhood
$U$ of $x$.

## Proof

*A converging neighbourhood trace gives an $F_\sigma$ family.*
If $D\cap U$ converges to $x$, a subset of $D$ converges to $x$
exactly when it meets $D\setminus U$ finitely. For necessity use $U$
itself. For sufficiency observe that adding finitely many points to
a subset of $D\cap U$ preserves convergence. This single test gives
an $F_\sigma$ family by the
[upper bound for one test](alpha-positive-code-trichotomy.md).

*An $F_\sigma$ family gives a converging neighbourhood trace.*
Since $\mathcal C$ is analytic, $\alpha_4$ supplies
[countably many tests](alpha-four-analytic-convergence.md).
The [three cases for converging sets](alpha-positive-code-trichotomy.md)
give a single test $E\subseteq D$. Indeed the whole cube needs only
the empty test, and the third case cannot be $F_\sigma$.

Let $L$ be the intersection of the neighbourhoods of $x$.
The set $D\cap L$ converges to $x$, so $E\cap L$ is finite.
If $x$ were in the closure of $E\setminus L$, a sequence in that set
would converge to $x$ by the Fréchet–Urysohn property. Its range
would be a converging subset of $E$, hence finite. Yet each value
is omitted by some neighbourhood of $x$ and would disappear eventually.
This is impossible for a sequence of finite range.

Thus $U=X\setminus(E\setminus L)$ is a neighbourhood of $x$.
Now $D\cap U$ meets $E$ only in $E\cap L$, so it converges to $x$.
$\blacksquare$

## The Hausdorff case

When $D=X$ and $X$ is [Hausdorff](../properties/t2.md),
the neighbourhood condition is equivalent to the existence of a
compact [clopen](../glossary/clopen-set.md) neighbourhood of $x$
all of whose other points are isolated.

*A converging neighbourhood.* Shrink it to an open neighbourhood $V$.
In an open cover of $V$ any member containing $x$ leaves only finitely
many points to cover. Thus $V$ is compact, hence closed.
For $y\in V\setminus\{x\}$ choose disjoint open neighbourhoods of
$x$ and $y$. The latter intersects $V$ in a finite open set containing
$y$, so deleting the other points isolates $y$.

*A compact clopen neighbourhood with all other points isolated.*
The part left over after removing any open neighbourhood of $x$
is compact and discrete, hence finite.
$\blacksquare$

In a Hausdorff space under the original hypotheses, if $\mathcal C$
is analytic then the [metric fan criterion](alpha-analytic-pointed-metric-fan.md)
detects the complementary $F_{\sigma\delta}$-complete case.

## A hypothesis on the topology

When the open codes are $F_\sigma$, the
[criterion in a Fréchet–Urysohn space](transversal-low-neighbourhood.md)
requires no separate selection hypothesis.
