---
value: true
status: lean
lean: instance
---
A subset $K$ is compact if and only if $b_i\in K$ whenever
$K$ contains infinitely many cells of row $i$.

Indeed, each row including its tip is closed, and its cells form a discrete
subspace. A compact set meeting the row in infinitely many cells must
therefore contain the tip.

Conversely, suppose the condition holds and take an open cover of a
nonempty $K$. One member covers all cells of sufficiently late rows.
The tips in $K$ have the cofinite topology, so finitely many members
cover them. Within each of the finitely many remaining rows the trace
of $K$ is finite or consists of a convergent sequence with its limit,
and thus has a finite subcover. This proves the criterion, which in
particular applies to the whole space. $\blacksquare$
