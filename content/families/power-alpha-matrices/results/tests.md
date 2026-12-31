---
name: Constructing tests for amalgamation and countable powers
order: 1
status: lean
axioms: [pseudo-intersection-number-continuum]
lean: TopologyByExample.Alpha.PowerMatrices.exists_data
---
## Statement

Assume [the pseudo-intersection number equals the continuum](../../../axioms/pseudo-intersection-number-continuum.md).
For every choice of $P,Q,\mathcal I$ as in the
[matrix construction](../index.md) there is a family $\mathcal J$
satisfying all four test conditions there.

## Proof

We use the following consequence of the definition of $\mathfrak p$.
Given fewer than $\mathfrak p$ requirements on a countable set $C$,
suppose each finite list has a common solution. Then a sequence in
$C$ eventually meets each fixed requirement. Indeed, on
$C\times\mathbb N$ take the solution set of each requirement times
$\mathbb N$. Finite intersections are infinite, so take an infinite
pseudo-intersection, enumerate it without repetitions and project
to $C$.

The ideal $\mathcal I$ contains all finite sets since it contains the
rows. Also, every infinite subset of the matrix has an infinite subset
in $\mathcal I$. Split it into countably many disjoint infinite sets
and apply the defining property of $P$ to them. Consequently, any
sequence of elements of $D^{\mathbb N}$ can be thinned to a subsequence
whose range in every coordinate belongs to $\mathcal I$. For each
coordinate in turn restrict to an infinite set of indices for which
its range belongs to the ideal. This needs no restriction if the
current range is finite. Pass to a diagonal subsequence, which adds at
most finitely many values to each selected coordinate range.

Enumerate the following tasks together in order type the initial
ordinal of $\mathfrak c$.

- All sequences $(S_n)$ of subsets of $D$.
- All pairs $(x,S)$ with $x\in D^{\mathbb N}$ and $S$ a nonempty
  countable subset of $D^{\mathbb N}$.

There are $\mathfrak c$ tasks since $D$ is countably infinite and
$\mathfrak c^{\aleph_0}=\mathfrak c$. Keep two collections, one of
tests and one of protected sets. Initially protect all rows. Every
protected set must lie in $\mathcal I$ and meet each test in only
finitely many points. There are fewer than $\mathfrak p$ old sets
of either kind at every stage, since each stage adds at most countably
many and $\mathfrak p=\mathfrak c$.

**Excluding sets outside the ideal.** For a task $(S_n)$ with
$S_0\notin\mathcal I$, require points of $S_0$ to avoid each old
protected set. Any finite list of requirements can be met because a
finite union of protected sets belongs to $\mathcal I$. Take a sequence
eventually meeting each requirement. Its range is infinite because it
eventually avoids every row. Add that range as a test.

**Protecting amalgamations.** For a task $(S_n)$ with
$S_0\in\mathcal I$, act if the inputs are eligible for $P$ and each
$S_n$ meets each old test $T$ only finitely. Enumerate each $S_n$
without repetitions. For each $T$ choose cutoffs $f_T(n)$ so the
tails starting at these cutoffs avoid $T$. Since
[$\mathfrak p\le\mathfrak b$](../../../theorems/pseudo-intersection-number-le-bounding-number.md),
some $g$ eventually dominates every $f_T$. The union of the tails
starting at $g(n)$ meets each $T$ finitely, since only finitely many
tails can meet it and each meets it finitely. Take a $P$-amalgamation
of the tails in $\mathcal I$ and protect it. Removing finitely many
points from each input preserves eligibility, and a $P$-amalgamation
of the tails is also a $P$-amalgamation of the original inputs.

**Protecting approximations in the power.** For a task $(x,S)$ use
all requests from the fourth condition involving old tests or
singletons. If any finite list has no solution in $S$, do nothing.
Otherwise take a sequence in $S$ eventually meeting each of these
fewer than $\mathfrak p$ requests. Its range in any coordinate $i$
meets each old test only finitely, since eventually it avoids that
test apart from $x_i$. Thin the sequence as above to put all the
coordinate ranges in $\mathcal I$, and protect all these ranges.

Finally let $\mathcal J$ consist of all the tests. Protected sets
remain admissible, in particular the rows. A set outside $\mathcal I$
was excluded when its constant sequence was processed. Every eligible
sequence of admissible inputs therefore had a protected amalgamation
chosen at its stage. Likewise, every pair $(x,S)$ meeting the final
finite solvability requirement met it at its stage, so the selected
sequence works in the fourth condition. $\blacksquare$
