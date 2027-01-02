---
name: 'Finite deletions in powers with fewer coordinates than tags'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Model.thin_power
---
## Statement

Let $X$ be the [grid with $k$ tags](transversal-cutoff-grid.md) and
let $|I|<k$. Fix $x\in X^I$ and sets $(S_r)_{r\in\mathbb N}$ in
$X^I$ converging to $x$. The sets may overlap and may be finite.

Suppose no set converging to $x$ meets infinitely many $S_r$ in
infinite sets. Then there are $S'_r\subseteq S_r$ with
$S_r\setminus S'_r$ finite for every $r$ such that every set
converging to $x$ meets only finitely many $S'_r$.

## Proof

Each tuple omits a tag. We express convergence using the
[tests on labelled points](transversal-cutoff-centres.md) so that
the colour of an omitted tag is safe for all tuples omitting it.

*Labels on the grid.* For each tag $j$ and word $p$ choose a path
$\ell(j,p)$ extending $p$ and of colour $\tau_a$ for some $a\ne j$.
Such a tag exists since $k\ge 2$, and
[every colour occurs among the extensions](transversal-cutoff-colouring.md).
Use this same label $\ell(j,p,m)=\ell(j,p)$ at every height $m$.
Thus $d\in V_{\ell(d)}$ for every $d\in X$.

The condition for $B\subseteq X$ to be good is equivalent to
$$
 \forall z\in 2^{\mathbb N}\quad\exists n\quad
 \forall d\in B\quad
 \ell(d)\restriction n=z\restriction n\ \Longrightarrow\ d\in V_z.
$$
Indeed, this implies goodness since a word in the cone gives label
agreement. Conversely, given a depth $n$ witnessing goodness at $z$,
there are only finitely many labels of points with word length less
than $n$. Take a depth at least $n$ separating $z$ from all of these
labels different from $z$. A point whose label agrees up to this
depth either has word length at least $n$, so the cone test applies,
or has label exactly $z$, so it too belongs to $V_z$.

*Tests on tuples.* Fix an injection $e:X\to\mathbb N$. For
$y\in X^I$, use labels $\lambda_i(y)=\ell(y_i)$ and sets
$$
 \begin{aligned}
 L_{i,z}&=\{y:y_i\in V_z\},\\
 T_n&=\{y:\text{for every }i,\ y_i=x_i
       \text{ or }(x_i=o\text{ and }e(y_i)>n)\}.
 \end{aligned}
$$
The label conditions for $A\subseteq X^I$ say exactly that each
coordinate image of $A$ is good.

*Convergence implies the tests.* Each $T_n$ is a neighbourhood
of $x$. It fixes the finitely many isolated coordinates and excludes
only finitely many values different from $o$ at each other coordinate.
Thus $A\setminus T_n$ is finite if $A$ converges to $x$. Each
coordinate image converges to its target by continuity of projection.
At an isolated target the image is finite and therefore good. At $o$
it is good by the [convergence criterion](transversal-cutoff-grid.md).

*The tests imply convergence.* At an isolated target, $T_0$ forces
equality at that coordinate except on a finite subset of $A$. At a
coordinate with target $o$, any neighbourhood of $o$ misses only
finitely many values of the good image. Each missed value $d$ occurs
on only finitely many tuples of $A$, since these tuples lie outside
$T_{e(d)}$. Thus any basic neighbourhood of $x$ misses only finitely
many members of $A$.

*Deleting points.* For $a\in K=\{0,\ldots,k-1\}$ let $W_a$ be the
tuples using no tag $a$. These sets cover $X^I$ because $|I|<k$.
For each $a$ the sets $S_r\cap W_a$ pass the tests and the colour
$\tau_a$ is safe throughout these rows. Indeed, whenever
$\chi(z)=\tau_a$, every $y\in W_a$ belongs to $L_{i,z}$ for every
$i$. A set passing the tests that met infinitely many of these rows
in infinite sets would do the same for the original rows.

Apply the [finite deletion theorem](transversal-cutoff-deletions.md)
for each $a$, obtaining $R_{a,r}$ cofinite in $S_r\cap W_a$.
Put $S'_r=\bigcup_{a\in K}R_{a,r}$. Every lost point belongs to
one of the finitely many finite differences
$(S_r\cap W_a)\setminus R_{a,r}$. For any set converging to $x$
the indices of the $S'_r$ it meets form a finite union of finite
sets, one for each tag. $\blacksquare$

In particular $X^I$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
For disjoint countably infinite rows the remainders $S'_r$ are
still infinite, giving the required thinning when capture fails.
