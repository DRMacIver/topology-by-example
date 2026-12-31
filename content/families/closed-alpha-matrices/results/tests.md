---
name: 'Suitable closed blocks exist when $\mathfrak p=\mathfrak c$'
order: 1
status: lean
axioms: [pseudo-intersection-number-continuum]
lean: TopologyByExample.Alpha.NoethMatrix.exists_data
---
## Statement

Assume [the pseudo-intersection number equals the continuum](../../../axioms/pseudo-intersection-number-continuum.md).
Let $P,Q,\mathcal I$ satisfy the
[matrix requirements](../../alpha-matrices/index.md), and suppose
$\mathcal I$ contains every set meeting each row finitely.
Then there is a family $(B_\xi)_{\xi<\mathfrak c}$ satisfying the
[four conditions on closed blocks](../index.md).

## Proof

We use a consequence of the definition of $\mathfrak p$. On a
countable set $C$, suppose every finite list from a family of fewer
than $\mathfrak p$ requirements has a common solution. There is then
a sequence in $C$ eventually meeting each requirement. Indeed, multiply
each solution set by $\mathbb N$. The resulting subsets of
$C\times\mathbb N$ have infinite finite intersections. Enumerate an
infinite pseudo-intersection without repetitions and project to $C$.

Enumerate the following tasks together in order type the initial
ordinal of $\mathfrak c$.

* For every $x\in D$ and sequence $(S_n)$ of subsets of $D$, handle
  admissibility and amalgamation at $x$.
* For every $S\subseteq D$, seek an infinite subset of $S$ meeting
  each block finitely.

There are $\mathfrak c$ tasks since $D$ is countably infinite.
We make at most one new nonempty block and protect at most one new
set at each stage, taking the block empty by default. Protect all
rows from the start. Every protected set must lie in $\mathcal I$,
and each new block must meet all protected sets and all earlier
blocks finitely. This makes every block a member of $\mathcal I$
because it meets every row finitely. At each stage we have fewer
than $\mathfrak p$ old blocks and protected sets.

**Excluding sets outside the ideal.** At a task $(x,(S_n))$ with
$S_0\notin\mathcal I$, ask a point of $S_0$ to avoid each old block
and each protected set. Finitely many such sets cannot cover $S_0$
since their union belongs to $\mathcal I$. Take a sequence eventually
meeting each requirement. Its range is infinite since it eventually
avoids each row. Make this range minus $\{x\}$ the new block. Then
$S_0$ is inadmissible at $x$.

**Amalgamating at a point.** When $S_0\in\mathcal I$, act if the
inputs are eligible for $P$ and admissible at $x$ for the old blocks.
Enumerate each $S_n$ without repetitions. For each old block $B$
missing $x$, choose $f_B(n)$ so that the tail of $S_n$ starting at
$f_B(n)$ misses $B$. Since
[$\mathfrak p\leq\mathfrak b$](../../../theorems/pseudo-intersection-number-le-bounding-number.md),
some $g$ eventually dominates every $f_B$. The union of the tails
starting at $g(n)$ meets each such $B$ finitely. Indeed only finitely
many tails can meet $B$, and each meets it finitely. Take a
$P$-amalgamation of the tails in $\mathcal I$ and protect it.
It is admissible at $x$ for the old blocks. Deleting finite prefixes
preserves eligibility and the resulting amalgamation also works for
the original inputs.

**Protecting a subset.** At a task $S$ of the second kind, protect
an infinite subset of $S$ belonging to $\mathcal I$ and meeting
each old block finitely, if one exists.

Take all the blocks so obtained. The first condition holds by
construction. For any $x$, a set outside $\mathcal I$ became
inadmissible at $x$ when its constant sequence was processed. This
proves the second condition. A final eligible sequence of admissible
sets at $x$ therefore had its first term in $\mathcal I$, and it
was already admissible at its stage. Its protected amalgamation
remains admissible at $x$ since every later block meets it finitely.

For the fourth condition, suppose $S$ meets infinitely many final
blocks infinitely often. At its stage ask a point of $S$ to avoid
each old block and each row. For a finite list choose a different
final block meeting $S$ infinitely often. It meets every block and
row on the list finitely, so the list has a solution. Take a sequence
in $S$ eventually satisfying each requirement. Its range is infinite
and meets each row finitely, hence lies in $\mathcal I$. It also
meets each old block finitely. Thus a suitable subset existed at
that stage, and the one protected then meets all later blocks
finitely too. $\blacksquare$
