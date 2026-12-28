---
name: 'Simultaneous patterns beyond an initial segment'
order: 2
status: lean
lean: TopologyByExample.DelayedRows.Construction.eventual
---
## Statement

Let $F$ be an uncountable family of ordered $m$-tuples of distinct
columns with pairwise disjoint ranges, where $m>0$. There are
$a<\omega_1$ and a countable $G\subseteq F$ with the following
property. For any finite set of rows not supported below $a$,
one can prescribe one $m$-bit word per row and realise all the
words on a single tuple of $G$.

## Proof

Thin $F$ to an uncountable $S$ so that for each position $k<m$
one of two things happens to the rows $x_{t(k)}$, $t\in S$.
Either their supports all lie below some $c$, or for each $b$
only countably many lie below $b$, counting occurrences. At each
of the finitely many steps take an uncountable bounded subfamily
if there is one. Use a common $c$ for the bounded positions.

Choose $\delta>c$ so that for every $t\in F$ with a column
outside $\delta$ the restrictions of the rows $x_{t(k)}$ to
$\delta$, extended by zero, are simultaneous limits of rows
$x_{s_n(k)}$ for distinct $s_n\in F$ below $\delta$. To do this,
start above $c$ and increase a countable ordinal in countably
many steps. For every finite set of columns below the current
ordinal keep representatives of all patterns on these columns
of the $m$ rows indexed by tuples reaching beyond the current
ordinal. Increase the ordinal past their labels and supports.
At the supremum $\delta$, exhaust the columns below $\delta$ by
finite sets. Representatives chosen at successively later steps
match the prescribed finite restrictions and can be taken
distinct. Outside $\delta$ their rows are zero.

Choose a stage $a>\delta$ whose request codes the whole family
of tuples of $F$ below $\delta$. Choose $t\in S$ reaching beyond
$\delta$ for which each $x_{t(k)}$ is either supported below
$\delta$ or is not supported below $a$. We exclude only countably
many tuples.

The truncated rows of this $t$, repeated to fill a block, are
admissible at $a$. Tests registered at $b\geq\delta$ exempt the
whole block. For an earlier test at $b<\delta$, leave previously
chosen rows unchanged and truncate the selected rows at $\delta$.
These instructions agree on overlaps by the choice of $t$.
Every tested bit is preserved. A prescription on the resulting
rows pulls back to one on the original rows, with repetitions
receiving the same word. The test holds there since any finite
set of nonexempt rows occurs together by some stage.

Thus a sample with admissible limits was possible at $a$.
The test actually registered then, whichever one was chosen, gives
the required $G$. $\blacksquare$
