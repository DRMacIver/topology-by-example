# The countable separator conjecture

Suppose that $X$ is Polish and $X\setminus F$ is connected for every
finite $F\subseteq X$. Given a countable $D\subseteq X$, can one
partition $D=A\sqcup B$ so that both $X\setminus A$ and $X\setminus B$
are connected, assuming $\mathrm{MA}_{\aleph_1}$?

This is the splitting property `CanSplit` in [Reduction.lean][Reduction].
We use preconnectedness to allow empty remainders. For nontrivial
spaces in the question the countable deletions are dense. The
[localized argument](descriptive-complexity.md) controls cuts with
extra restrictions on their geometry. Here we give a necessary
condition for a counterexample that uses only the countability of $D$
and the hypotheses on $X$. We show that even two families suffice to meet this condition in ZFC.
A separate obstruction rules out realizing the specified answers as cuts.

## A compact family gives finite paths

Let $Z$ be a parameter space. Suppose $U,V$ are disjoint open subsets
of $Z\times X$. For each $x\in X$ specify a closed set $C_x\subseteq Z$
on which $x$ is assigned one of the two sides, meaning that $(z,x)$
belongs to $U$ or $V$ for all $z\in C_x$. Require $C_x=Z$ off $D$.

Fix a compact $K\subseteq Z$. Make two points neighbours if their
answers agree on $K\cap C_x\cap C_y$. For each $x$, all points of
some neighbourhood of $x$ are neighbours of $x$. Indeed, for every
$z\in K\cap C_x$ choose a rectangle around $(z,x)$ in its assigned
side. A finite subcover in the parameter coordinate suffices, so the
intersection of the corresponding spatial neighbourhoods works.

In any finite puncture the points reachable from a given point by
finite paths of neighbours therefore form a relatively clopen set.
Connectedness makes it the entire punctured space. An intermediate
vertex outside $D$ can be suppressed, since agreement through a total
record implies agreement. Thus **every pair of points outside $D$ is
joined by a finite path using only marks internally, avoiding any
prescribed finite set of marks**. The path may depend on $K$.
See [Paths.lean][Paths].

## A covering condition

Write $D=\{d_i:i\in\mathbb N\}$ without repetitions, the finite case
being immediate. Suppose splitting fails. For every binary colouring
$c$ there is a bit $b$ and a pair of disjoint nonempty opens $U_c,V_c$
covering $X$ except possibly for marks of colour $b$. Indeed, one
deletion disconnects $X$, and a separation of the remaining subspace
extends to disjoint ambient open neighbourhoods by complete normality.

Fix a pair of basic open sets contained in the respective sides.
With this choice and $b$ fixed, the triples consisting of a colouring
and two valid open codes are coanalytic. As in the [rank
argument](descriptive-complexity.md#step-2-count-the-analytic-families),
there are $\aleph_1$ analytic pieces, each nonempty one parametrised
continuously by $Z=\mathbb N^\mathbb N$. The side relations are jointly
open, and the colouring map $p:Z\to 2^{\mathbb N}$ is continuous.

At $d_i$ record its answer on exactly the clopen set
$$
C_{d_i}=\{z:p(z)(i)\ne b\}.
$$
Each of the two answers now has an open domain. The corresponding
list of records has the following property for every compact
$K\subseteq Z$ and every finite $F\subseteq\mathbb N$. There is a
finite path from the constant left answer to the constant right answer
using only records indexed outside $F$, with successive answers agreeing
where both are defined on $K$. Apply the preceding argument to points
off $D$ in the two fixed basic opens. See [Records.lean][Records].

By [Reduction.lean][Reduction], failure of splitting therefore supplies
a cover of **all** binary colourings by $\aleph_1$ groups of countably
many such ranges, allowing either bit. When
$\operatorname{cov}(\mathcal M)>\aleph_1$, at least one range is
nonmeagre.

## Two families already cover all colourings

Index the bits by pairs $(m,n)$ of natural numbers. Use two families.

* For $b$ true, require a true entry in every row.
* For $b$ false, require a false entry in every column.

Both are nonempty $G_\delta$ sets and can therefore be continuously
parametrised by Baire space. They cover all colourings. Indeed, a row
with no true entry supplies a false entry in every column.

In the first family give each false entry the left answer if it
precedes the first true entry of its row, and the right answer if it
follows it. The test is clopen. Consecutive answers agree wherever both
are defined. On a compact set of parameters the first true entry in a
given row has bounded position, by a finite subcover. Scan that row
from position zero to just beyond the bound to get a path. A whole row
can be chosen to avoid any prescribed finite set of forbidden entries.
Transposing and interchanging the bits gives the other diagram.

Thus `DiagramCover` holds in ZFC by [Rows.lean][Rows]. One can even
restrict the first family to a comeagre set with a synchronised
success condition. Require arbitrarily late columns $n$ with every
entry $(m,n)$ for $m\le n$ true. This follows on a dense $G_\delta$
since a fresh column can be filled after any finite prescription.
[Columns.lean][Columns] gives the resulting `LargeDiagram` directly.

## Four searches obstruct realization

There is a further condition on cuts of **one space**. Choose one side
$U_i$ of each of finitely many cuts and denote the other side by $V_i$.
Suppose the intersection $P=\bigcap_i U_i$ and the union $N=\bigcup_i V_i$
are both nonempty. Then infinitely many marks must lie outside $N$.
Indeed $P,N$ are disjoint open sets covering all unmarked points. If
$D\setminus N$ is finite, deleting it leaves a separation. Both open
sets survive since cofinite subsets are dense in a nontrivial connected
$T_1$ space.

Consider just four colourings in the first family, each with a single
true entry per row. The column of the true entry in row zero is
$a\in\{0,2\}$. In every other row the column is $b\in\{0,1\}$.
Take all four pairs $(a,b)$. Choose the right side when $a=0$ and
the left side when $a=2$. The mark at $(0,1)$ belongs to all four
chosen sides, and the mark at $(0,3)$ belongs to an opposite side.

In every row $m>0$, position zero has the left answer for $b=1$,
so lies on an opposite side for $(a,b)=(0,1)$. Every positive
position has the right answer for $b=0$, so lies on an opposite side
for $(a,b)=(2,0)$. In row zero every position above two has the right
answer for $a=2$. This leaves at most three marks outside $N$,
a contradiction. See [Profiles.lean][Profiles].

This rules out the prescribed answers even without joint continuity
in the parameter. Other assignments of sides remain possible in
principle. Whether the countable separator conjecture holds remains open.

[Rows]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Rows.lean
[Profiles]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Profiles.lean
[Paths]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Paths.lean
[Records]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Records.lean
[Reduction]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Reduction.lean
[Columns]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Columns.lean

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
