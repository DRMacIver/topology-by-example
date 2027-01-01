---
name: 'Three possible complexities for converging sets with countably many tests'
kind: general
concerns:
  properties: [alpha-1, alpha-4]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.CountablyTested.positive_trichotomy
---
## Statement

Fix $x\in X$ and $f:\mathbb N\to X$, allowing repetitions. Put
$D=f(\mathbb N)$. A set *converges* to $x$ if each neighbourhood
of $x$ misses only finitely many of its points. Suppose that there
are $E_n\subseteq X$ such that for all $A\subseteq D$,
$$
 A\text{ converges to }x
 \quad\Longleftrightarrow\quad
 A\cap E_n\text{ is finite for every }n.
$$
Consider the set of characteristic functions
$$
 \mathcal C=\{I\subseteq\mathbb N:f(I)\text{ converges to }x\}
$$
in Cantor space. Use [completeness under continuous reductions from
Baire space](alpha-finite-row-codes.md).

One of the following holds.

1. $D$ converges to $x$ and $\mathcal C=2^{\mathbb N}$.
2. A single test $E\subseteq D$ suffices and $\mathcal C$ is
   $F_\sigma$-complete.
3. There is an injection $e:\mathbb N^2\to D$ such that $e(M)$
   converges to $x$ precisely when $M$ meets each row in a finite
   set. The family $\mathcal C$ is $F_{\sigma\delta}$-complete.

## Proof

*Upper bounds.* For each $n$, finiteness of $f(I)\cap E_n$ is
equivalent to
$$
 \exists k,\quad f(I)\cap E_n\subseteq f([0,k]).
$$
For fixed $k$ this is closed, since a single coordinate witnesses
failure. Thus one test gives an $F_\sigma$ condition, and countably
many give an $F_{\sigma\delta}$ condition.

*The first two cases.* If $D$ converges to $x$, every subset does.
Otherwise choose a neighbourhood $U$ missing infinitely many points
of $D$ and choose indices $k_j$ representing distinct points outside
$U$. Then $I\mapsto\{k_j:j\in I\}$ is continuous and its output
belongs to $\mathcal C$ exactly when $I$ is finite. Thus every proper
$\mathcal C$ is $F_\sigma$-hard by the
[completeness of finite support](alpha-finite-row-codes.md).

Intersect every test with $D$, then remove from each test the union
of the earlier ones. The new tests are disjoint and each old test on
$D$ is covered by finitely many new ones. Hence the criterion remains
valid. If only finitely many new tests are infinite, their union gives
a single test, proving the second case when $\mathcal C$ is proper.

*The grid.* If infinitely many new tests are infinite, select a
countably infinite subset of each such test to form a row of the
grid. The test criterion now gives precisely finiteness in each row.
Choose indices $k_{ij}$ representing the grid points $e(i,j)$.
Sending $M$ to $\{k_{ij}:(i,j)\in M\}$ is continuous because all
these indices are distinct. It reduces the
[family of sets finite in each row](alpha-finite-row-codes.md)
to $\mathcal C$, proving the third case.

The grid precludes a single test. Such a test would have to meet every
row since no row converges. Choosing one point in each intersection
would give an infinite converging subset of the test. $\blacksquare$

## Exclusivity and application

The [sharpness of the completeness bounds](alpha-finite-row-codes.md)
makes the three cases mutually exclusive. A whole cube has closed
complement, and $F_{\sigma\delta}$-hardness excludes $F_\sigma$.

The trichotomy applies in particular when
[$\alpha_4$](../properties/alpha-4.md) holds at $x$ on $D$ and
$\mathcal C$ is [analytic](../glossary/analytic-and-projective-sets.md),
by the [countable control theorem](alpha-four-analytic-convergence.md).
