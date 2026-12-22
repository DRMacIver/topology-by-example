---
name: Constructing the family of tests
status: lean
axioms: [ch]
lean: TopologyByExample.Alpha.Matrix.exists_tests
order: 1
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md).
For any parameters $P,Q,\mathcal I$ of the
[matrix construction](../index.md), there is a family $\mathcal J$
of subsets of $D$ such that every row is admissible, every admissible
set belongs to $\mathcal I$, and every sequence of admissible sets
eligible for $P$ has an admissible $P$-amalgamation.

## Proof

List all sequences of subsets of $D$ in order type $\omega_1$.
Keep two lists, one of sets promised to be admissible, the other of
tests. Each promised set belongs to $\mathcal I$ and meets each test
in a finite set. At any stage there are only countably many earlier
entries on either list. Enumerate each list by the natural numbers,
repeating entries or padding with empty sets as necessary.

Consider the sequence $(S_i)$ at this stage. If $S_0\notin\mathcal I$,
write $A_j$ for the earlier promised sets. For each $n$ choose
$$
x_n\in S_0\setminus\bigcup_{j\le n}(A_j\cup R_j).
$$
The excluded union belongs to the ideal. Add $\{x_n:n\in\mathbb N\}$
to the tests and end this stage. The first coordinates exceed $n$, so
the set is infinite and meets each row only finitely. It also meets
each earlier promised set only finitely.

Otherwise, if the sequence is eligible for $P$ and each $S_i$ meets
each earlier test $B_j$ only finitely, remove $\bigcup_{j\le i}B_j$
from $S_i$. Only finitely many points are lost from each set, so the
resulting sequence is still eligible. Choose a $P$-amalgamation in
$\mathcal I$ and add it to the promised sets. It works for the
original sequence too. For a fixed $j$ only the first $j$ sets can
contribute points of $B_j$, hence the new promise is respected.
In all other cases make no addition.

Let $\mathcal J$ consist of all tests so obtained. Every row and every
promised set is admissible. Each set outside the ideal was excluded
when it occurred as the first term of a sequence. Consequently any
eligible sequence of admissible sets acquired its promised
amalgamation at its own stage. $\blacksquare$
