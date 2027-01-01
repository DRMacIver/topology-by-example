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
and the hypotheses on $X$. We also show why extracting a single
nonmeagre family from this condition loses information.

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

## Why a single nonmeagre range is insufficient

Index the bits by pairs $(m,n)$ of natural numbers. Call column $n$
successful if all bits at $(i,n)$ for $i\le n$ are true. Colourings
with arbitrarily late successful columns form a comeagre set, since
one can arrange a fresh successful column after any finite prescription.
Take a continuous parametrisation of a dense $G_\delta$ subset of this
set by Baire space.

Take $b$ true. The record at $(m,n)$ is defined when that bit is false.
Give the right answer if some column in $[m,n)$ was successful and
the left answer otherwise. These tests are clopen. Along row $m$,
starting at $n=m$, any consecutive records agree where both are defined.
Indeed, a change would mean that column $n$ was successful, so the
earlier record was undefined.

On a compact set of parameters, some finite interval $[m,N)$ contains
a successful column for every parameter, by a finite subcover. Thus the
row from $(m,m)$ to $(m,N)$ supplies the desired path. A whole row
can be chosen to avoid any finite forbidden set. This gives a diagram
with nonmeagre range in ZFC, proved in [Columns.lean][Columns].
The constant false colouring lies outside this range.

The diagram is an example of binary records. Its existence leaves
open both the simultaneous covering problem and the realization of
such a cover by cuts of a single Polish space.

[Paths]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Paths.lean
[Records]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Records.lean
[Reduction]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Reduction.lean
[Columns]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Columns.lean

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
