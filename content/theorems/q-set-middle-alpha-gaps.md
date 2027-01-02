---
name: 'Both middle $\alpha$-gaps in one family of completely normal compacta'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, completely-normal, compact, t2, separable, finite-cantor-bendixson-rank, strongly-frechet-urysohn, strictly-frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.exists_middle_profiles_of_qSet
---
## Statement

Suppose $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
where these are the [tower number](../axioms/tower-number-aleph-one.md),
[bounding number](../axioms/bounding-number-aleph-one.md) and
[dominating number](../axioms/dominating-number-aleph-one.md).
Let $T$ be a [$Q$-set](../axioms/uncountable-q-set.md) in Cantor space
with $|T|\ge\mathfrak b$.

There are distinct $x_i\in T$ for $i<\mathfrak b$ and an unbounded
family $(f_i)_{i<\mathfrak b}$ of strictly increasing functions
$\mathbb N\to\mathbb N$ for
[eventual domination](bounding-dominating-splitting-numbers.md)
with $f_j[\mathbb N]\setminus f_i[\mathbb N]$ finite for $i<j$,
such that the following holds for **every** nondecreasing function
$r:\mathbb N\to\mathbb N$ with $r(k)\le k$.

Use distinct integer codes for finite binary strings. On a countable
set of pairs of natural numbers put
$$
A_i(r)=\{(x_i\mathbin{\upharpoonright}n,j):
       n\in\mathbb N,\quad r(f_i(n))\le j\le f_i(n)\}.
$$
Let $X_r$ be the [one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of this family.
Then $X_r$ is compact Hausdorff,
[completely normal](../properties/completely-normal.md), separable
and [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
Its third [Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md)
is empty. It has [$\alpha_3$](../properties/alpha-3.md) and fails
[$\alpha_{1.5}$](../properties/alpha-1-5.md). Moreover,
$$
X_r\text{ has }\alpha_2
\quad\Longleftrightarrow\quad
r\text{ is unbounded}
\quad\Longleftrightarrow\quad
X_r\text{ is strictly Fréchet–Urysohn}.
$$
In particular the identity gives $\alpha_2$ without $\alpha_{1.5}$,
and the zero function gives $\alpha_3$ without $\alpha_2$.

## Proof

Choose the distinct labels $x_i$ in $T$ and take
[unbounded increasing enumerations with almost decreasing ranges](unbounded-almost-decreasing-enumerations.md)
$f_i$. Write $T_i=f_i[\mathbb N]$. These choices are independent of
$r$. Fix $r$ and write $A_i=A_i(r)$.

*Topology of the compactification.*
Each $A_i$ has a point at every prefix length. Distinct labels share
only finitely many prefixes, and each prefix contributes only finitely
many points to a trace, so the $A_i$ are almost disjoint.

For any set of indices $J$, a
[partitioner of the branches](psi-branch-partitioners.md) separates
$\{x_i:i\in J\}$ from the rest of $T$. This is a set of strings
containing all but finitely many prefixes of each chosen label and
only finitely many prefixes of each other label. Taking all pairs
over those strings gives a partitioner of the $A_i$. Thus the
Ψ-space is [normal](../families/psi-spaces/results/normality.md).
It is [developable](../families/psi-spaces/values/developable.md),
so its closed sets [are $G_\delta$](developable-implies-gdelta-space.md).
It is [perfectly normal](normal-gdelta-space-implies-perfectly-normal.md)
and hence [completely normal](perfectly-normal-implies-completely-normal.md).

The Ψ-space is [Hausdorff](../families/psi-spaces/values/t2.md),
[locally compact](../families/psi-spaces/values/compact-open-basis.md)
and [separable](../families/psi-spaces/values/separable.md).
Its one-point compactification is compact Hausdorff,
[separable](one-point-compactification-separable.md) and
[completely normal](one-point-compactification-completely-normal-of-t2.md).
The pairs are isolated. After their removal, every tip is isolated.
After two derivatives only $\infty$ can remain.

*The common positive properties.*
Finite rank gives [weak $\sigma$-discreteness](finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md)
and hence [$\sigma$-discreteness](weakly-sigma-discrete-implies-sigma-discrete.md).
Compact Hausdorff spaces are locally compact, hence
[core-compact](locally-compact-implies-core-compact.md), and
[$k_1$-spaces](weakly-locally-compact-implies-k1-space.md).
Thus $X_r$ has [countable tightness](r1-k1-sigma-discrete-countable-tightness.md).
Complete normality now gives both
[$\alpha_3$](completely-normal-sigma-discrete-core-compact-implies-alpha-3.md)
and [Fréchet–Urysohn convergence](completely-normal-sigma-discrete-core-compact-implies-frechet.md).
Since $\alpha_3$ [implies $\alpha_4$](alpha-3-implies-alpha-4.md),
$X_r$ is [strongly Fréchet–Urysohn](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).

*The upper endpoints rule out $\alpha_{1.5}$.*
Call a set of pairs *orthogonal* if it meets each $A_i$ finitely.
By the [compactified Ψ-space criterion](compact-psi-alpha-correspondence.md)
the $\alpha$-properties can be tested on the orthogonal sets.
Let $L_n$ consist of the pairs whose first coordinate codes a string
of length $n$. These are disjoint infinite orthogonal sets.

Suppose an orthogonal set $B$ almost contains $L_n$ for every $n$
in an infinite set $J$. For $n\in J$ let $b(n)$ bound the second
coordinates of $L_n\setminus B$. For each $i$, all but finitely many
top points $(x_i\mathbin{\upharpoonright}n,f_i(n))$ lie outside $B$.
Thus $f_i(n)\le b(n)$ eventually on $J$. For each $m$ let $j(m)$
be the least member of $J$ greater than $m$. By monotonicity
$f_i(m)\le f_i(j(m))\le b(j(m))$ eventually, contradicting
unboundedness.

*A bounded lower endpoint rules out $\alpha_2$.*
Suppose $r(k)\le M$ for every $k$. For each finite string $s$ the
column $\{(s,j):j\ge M\}$ is infinite and orthogonal. If an
orthogonal set met all these columns, choose a point $(s,j_s)$ from
each intersection. For any $i$ the chosen point at
$s=x_i\mathbin{\upharpoonright}n$ would belong to $A_i$ whenever
$j_s\le f_i(n)$. This can happen only finitely often. Hence
$n\mapsto\max_{s\in 2^n}j_s$ eventually dominates every $f_i$,
a contradiction.

*An unbounded lower endpoint gives $\alpha_2$.*
Put
$$
F_k=\{(s,j): |s|\le k,\quad r(k)\le j\le k\}.
$$
These sets are finite. Each pair belongs to only finitely many $F_k$,
since $r$ is nondecreasing and unbounded. As $n\le f_i(n)$, each
$A_i$ lies in $\bigcup_{k\in T_i}F_k$. The
[simultaneous intersection theorem](alpha-2-almost-decreasing-finite-sets.md)
gives an orthogonal set meeting each of any sequence of infinite
orthogonal sets infinitely. This is
[$\alpha_2$](../properties/alpha-2.md).

Finally, in a Fréchet–Urysohn space $\alpha_2$ gives
[strict Fréchet–Urysohn convergence](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md),
which always [implies $\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
$\blacksquare$
