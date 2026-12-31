---
name: Lower bounds on the number and length of clauses
kind: general
status: lean
lean: TopologyByExample.Slices.Sparse.clause_bounds_of_separated
---
## Statement

Fix a finite list of properties. Call a truth assignment *admissible*
if it belongs to a specified family $S$, and suppose that the
all-true assignment is admissible. A *clause* is a disjunction of
properties on the list or their negations. Its length counts occurrences,
including repetitions.

Let $b_1,\ldots,b_k$ be inadmissible assignments. Suppose that for each
pair $i\ne j$ some admissible assignment agrees with $b_i$ and $b_j$
wherever they agree with each other. For each $i$, let $D_i$ be a set
of properties true in $b_i$ such that changing any one of them alone
to false gives an admissible assignment.

Any finite conjunction of clauses defining $S$ has at least $k$
clauses and total length at least
$$
\sum_{i=1}^k (|D_i|+1).
$$

## Proof

For each $i$ choose a clause that is false on $b_i$. If the same clause
served for $i$ and $j$, every property it mentioned would have the same
truth value in $b_i$ and $b_j$. The admissible assignment agreeing with
both on those properties would also falsify the clause. Thus the $k$
chosen clauses are distinct.

Changing any one property in $D_i$ makes the clause chosen for $i$
true. It must therefore contain the negation of each such property.
It must also contain at least one positive literal, since the all-true
assignment satisfies it. Summing these bounds gives the result.
$\blacksquare$
