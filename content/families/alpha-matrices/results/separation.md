---
name: Separation of the two amalgamation properties
status: lean
axioms: [ch]
lean: TopologyByExample.Alpha.Matrix.separates
order: 2
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), the
[matrix space](../index.md) has property $P$ and fails property $Q$.

## Proof

An infinite subset converges to $o$ exactly when it is admissible.
One direction follows from the definition of open sets. Conversely, for
each test $B$, the set $(D\setminus B)\cup\{o\}$ is a neighbourhood of
$o$. A set converging to $o$ therefore meets $B$ only finitely.

No infinite set converges to an isolated point. At $o$ the
[construction of the tests](tests.md) provides a convergent
$P$-amalgamation for each eligible sequence of convergent sets.
The rows are pairwise disjoint and converge to $o$, but any convergent
amalgamation would belong to $\mathcal I$, where no $Q$-amalgamation of
the rows exists. $\blacksquare$
