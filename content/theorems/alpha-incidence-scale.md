---
name: 'Realising a first incidence failure at $\omega\cdot\lambda$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.realize_scale
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $\lambda$ be an infinite countable
[additively indecomposable ordinal](alpha-incidence-game-cost.md).
There is a countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md) whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
At every point $x$, [cofinite selection](alpha-incidence-addition.md)
$H_\xi(x)$ holds for all $\xi<\omega\cdot\lambda$. At some point
$H_{\omega\cdot\lambda}$ fails.

## Proof

Take the [rich array](alpha-incidence-blocks.md) $S$ on
$D=\mathbb N^2$. Richness below always refers to this array and
$\lambda$. We construct an ultrafilter all of whose members are
rich. For each array $T$ of rank at most some $\xi<\omega\cdot\lambda$
we require an infinite $J\subseteq\mathbb N$ with
$U(J)=\bigcup_{j\in J}T_j$ outside the ultrafilter.

*One game.* Fix such an array $T$. Its rank is at most
$\omega\cdot\beta$ for some $\beta<\lambda$,
since $\lambda$ is a limit ordinal. Suppose $C$ is rich and $L$
is infinite. Fix a starting row threshold $i$ and budget
$\alpha<\lambda$. Some infinite $J\subseteq L$ leaves the first
player unable to force emptiness at this threshold and budget on
$C\setminus U(J)$.

Otherwise, for every such $J$ the player could force inclusion in
$U(J)$ on the corresponding part of $C$, since restricting to
labels commutes with removing $U(J)$. The
[parallel game theorem](alpha-incidence-game.md) would give a
strategy to force emptiness on that part of $C$ at budget
$(\alpha\oplus\beta)+1$. This is
[still below $\lambda$](alpha-incidence-game-cost.md), contradicting
richness.

*All games.* Suppose $C\setminus U(E)$ is rich for every finite
$E\subseteq L$. Call an infinite $J\subseteq L$ good for $C$ if
$C\setminus U(E\cup J)$ is rich for every such $E$. Goodness passes
to any infinite subset of $L$ almost contained in $J$, since the
finitely many extra indices can be added to $E$.

Every infinite $I\subseteq L$ contains a good set. If not, each
infinite $J\subseteq I$ has a witness to failure consisting of a
finite $E\subseteq L$, a threshold $i$ and a budget $\alpha$.
For each fixed witness, failure is upward closed in $J$. There are
only countably many witnesses. The
[diagonal lemma](alpha-incidence-diagonal.md) fixes a witness,
a finite $P\subseteq I$ and an infinite $M\subseteq I$ such that
this witness defeats $P\cup J$ for every infinite $J\subseteq M$.
The one-game conclusion applied to $C\setminus U(E\cup P)$ and
$M$ contradicts this.

For fewer than $\mathfrak p$ such sets $C$ choose one $J$ good
for all of them. Process the requirements in a well-order,
choosing a good infinite subset at each stage almost contained in
all predecessors. To do this, first take an infinite
[pseudo-intersection](../axioms/pseudo-intersection-number-continuum.md)
inside $L$ and then thin it. At the end take another such
pseudo-intersection. Each family of predecessors has the strong
finite intersection property since it is decreasing modulo finite
sets.

*The ultrafilter.* Non-rich sets form an ideal. For two of them,
take the larger starting threshold and larger budget and run the
two strategies in parallel. Thus any family with rich finite
intersections extends to an ultrafilter of rich sets. Adjoin the
complements of all non-rich sets before extending. A rich finite
intersection cannot be contained in a finite union of non-rich
sets.

Enumerate the arrays $T$ under consideration in at most
$\mathfrak c$ stages. Maintain a family of generators with rich
finite intersections, starting with $D$. At a stage, temporarily
extend the previous generators to an ultrafilter $v$ of rich
sets. The array $T$ has [compact incidence](alpha-incidence-compact-rank.md),
so all but finitely many $T_j$ are outside $v$. Let $L$ be these
indices. For every old finite intersection $C$ and finite
$E\subseteq L$ the set $C\setminus U(E)$ belongs to $v$, so is
rich. There are fewer than $\mathfrak c=\mathfrak p$ old finite
intersections. Choose an infinite $J$ good for all of them and
adjoin $D\setminus U(J)$ to the generators. At limits every
finite intersection was already protected. Extend the final
family to an ultrafilter $u$ of rich sets.

*The obstruction.* Every rich $C$ meets almost every $S_n$ in
infinitely many cells. Otherwise the first player can use budget
two. First request one label $n$ with $C\cap S_n$ finite, beyond
the given threshold. Then request one more label avoiding that
finite set, possible because each cell has only finitely many
labels. This forces emptiness.

Consequently every set containing almost all of infinitely many
$S_n$ belongs to $u$, as its complement cannot be rich. This
includes all sets cofinite on every standard row, since each
$S_n$ is contained in finitely many standard rows. No standard
row belongs to $u$, by the starting threshold in the definition
of richness.

*The topology.* Apply the [matrix theorem](alpha-incidence-matrix.md)
to $u$ and the class of arrays of rank at most some
$\xi<\omega\cdot\lambda$, which contains the disjoint arrays.
This gives all the required lower tests. The $S_n$ converge to
the corner because each is contained in a finite union of standard
rows. A successful selection from them would belong to $u$, whereas
every set converging to the corner lies outside $u$. $\blacksquare$
