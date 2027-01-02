---
name: 'Prescribing extra selections on a matrix with Fréchet–Urysohn countable power'
kind: general
concerns:
  properties: [alpha-4, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, countable, t2]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.realize
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $D=\mathbb N\times\mathbb N$ have its standard fibres
$R_i=\{i\}\times\mathbb N$. Take a
[matrix plan](../families/power-alpha-matrices/index.md) with positive
property [$\alpha_4$](../properties/alpha-4.md) and bounding ideal
$\mathcal B$ on $D$.

Let $E(s,A)$ be a condition on an array of infinite sets $s_n\subseteq D$
and a set $A\subseteq D$. Suppose that for any such array and any
$U\subseteq\bigcup_n s_n$ with every $s_n\setminus U$ finite, some
infinite $A\subseteq U$ belongs to $\mathcal B$, meets infinitely
many $s_n$ and satisfies $E(s,A)$.

There is a matrix model for this plan in which the following both
hold at its corner $o=(0,0)$. A row is a countably infinite set,
and a set converges to $o$ if every neighbourhood of $o$ misses
only finitely many of its points.

1. Each array $s$ of converging rows admits a converging $A$
   satisfying $E(s,A)$.
2. If $\bigcup_n s_n\in\mathcal B$ for such an array, one converging
   set contains all but finitely many points of each row.

## Proof

Use the [recursion for the matrix and its power](../families/power-alpha-matrices/results/tests.md).
At each step there are fewer than $\mathfrak p$ old tests.
In the step protecting an amalgamation, each row meets each old
test finitely. As in that recursion,
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
gives a single $U$ containing all but finitely many points in each
row and meeting every old test finitely. Intersect $U$ with
$\bigcup_n s_n$.

Choose $A\subseteq U$ by hypothesis. If the whole union of the rows
belongs to $\mathcal B$, protect $U$. Otherwise protect $A$.
Either choice belongs to the ideal, meets infinitely many rows and
meets each old test finitely. The set $A$ remains admissible in both
cases since admissibility passes to subsets. All other steps are
unchanged. Every array of converging rows was eligible at the time
it was processed. The two assertions follow. $\blacksquare$

## Properties of the model

The model is [countable](../properties/countable.md),
[Hausdorff](../properties/t2.md) and
[almost discrete](../properties/almost-discrete.md).
Indeed the standard fibres converge to $o$, and every other point
is isolated with closed singleton. The
[countable power is Fréchet–Urysohn](../families/power-alpha-matrices/results/power.md),
hence [strongly Fréchet–Urysohn](countable-power-frechet-implies-strongly-frechet-urysohn.md).
The model is itself [Fréchet–Urysohn](../properties/frechet-urysohn.md).
Given a point in the closure of a set, pass to constant sequences
and take the first coordinates of a sequence witnessing closure
in the power.
$\blacksquare$

## Approximating a bounded set

A useful consequence of 2 is that we may compute the ideals of
cofinite or infinite row intersections using the bounding ideal
in place of actual convergence. Given $B\in\mathcal B$, apply 2
to $(s_n\cap B)\cup R_0$. The fixed fibre keeps every row infinite.
The converging set obtained this way loses only finitely many points
of $s_n\cap B$ for each $n$. Conversely every converging set
belongs to $\mathcal B$ by the matrix assumptions. $\blacksquare$
