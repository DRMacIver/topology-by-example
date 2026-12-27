---
name: 'Deciding a countable set of columns on each selected row'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Matrix.Condition.decide
---
## Statement

For the [matrix forcing](tagged-row-matrices.md), let
$Z(p,d,i)$ be any relation on conditions, labels and columns.
Densely often a condition $q$ satisfies one of the following.

* Some label $d$ has the property that for every $p\le q$
  and countable $S\subseteq\kappa$ there are $r\le p$ and
  $i\notin S$ with $Z(r,d,i)$.
* Whenever $r\le q$, $d\in D_q$ and $Z(r,d,i)$, one has
  $i\in C_q$.

## Proof

*Countable closure.* Take the union along a descending
sequence of conditions. Two cells or function entries
already present agree whenever both are prescribed. Every
pair of a label and a column in the union is present by some
stage. For the cut comparison with an earlier stage, use any
later stage by which the row in question has appeared.
Thus the union is a lower bound.

*Deciding the rows.* Start below a condition with no
strengthening satisfying the first alternative. Given any
label $d$, strengthen to bound all subsequent $Z$-entries
at $d$ by some countable set $S$. Then adjoin $S$ to the
columns, filling all new cells with zeros. This keeps the
bound valid under further strengthening.

For a condition $p$, apply this procedure to the countably
many labels in $D_p$ successively and take a lower bound.
Repeat the whole operation countably many times, allowing
for the extra labels introduced at each step. In the union
$q$, each label appeared at a stage followed by a step
bounding its entries. This gives the second alternative. $\blacksquare$
