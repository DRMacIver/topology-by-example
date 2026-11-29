---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
---
## Proof

The topology is the order topology of the lexicographic order, so it suffices
to show that this order is complete. We show that every subset
$A \subseteq I^2$ has a least upper bound. Greatest lower bounds then follow,
since $(a, b) \mapsto (1 - a, 1 - b)$ is an order-reversing bijection of $I^2$
onto itself.

If $A$ is empty, its least upper bound is $(0, 0)$. Otherwise let $x^*$ be the
supremum in $I$ of the first coordinates of the points of $A$. There are two
cases.

*No point of $A$ has first coordinate $x^*$.* Every point of $A$ has first
coordinate less than $x^*$, so $(x^*, 0)$ is an upper bound of $A$. It is the
least upper bound: a point $(y, s) < (x^*, 0)$ has $y < x^*$, so some point of
$A$ has first coordinate greater than $y$ and therefore lies above $(y, s)$.

*Some point of $A$ has first coordinate $x^*$.* Let
$t^* = \sup\{t : (x^*, t) \in A\}$. The point $(x^*, t^*)$ is an upper bound of
$A$: points of $A$ with first coordinate less than $x^*$ lie below it, and
points with first coordinate $x^*$ have second coordinate at most $t^*$. It is
the least upper bound. Any upper bound has first coordinate at least $x^*$,
since $A$ has a point with first coordinate $x^*$, so a smaller upper bound
would have the form $(x^*, s)$ with $s < t^*$; but some $(x^*, t) \in A$ has
$t > s$, a contradiction. $\blacksquare$

The same argument shows, more generally, that
[a lexicographic product of two complete linear orders is complete](../../theorems/lexicographic-product-complete.md).
Consequently the square is compact, by the theorem that
[completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md),
and hence Lindelöf, by the theorems that
[compact spaces are σ-compact](../../theorems/compact-implies-sigma-compact.md) and
[σ-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md). It is
[linearly orderable](../../theorems/complete-linearly-orderable-implies-linearly-orderable.md),
and so Hausdorff, because
[linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
