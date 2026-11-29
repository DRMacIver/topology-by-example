---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
---
## Proof

The topology is by definition the order topology of the lexicographic order. We
show that this order is complete: every subset $A \subseteq I^2$ has a least
upper bound. (Applied to the reversed order, which is again a lexicographic
order on $I^2$, the same argument gives greatest lower bounds.)

If $A$ is empty, $(0, 0)$ is its least upper bound. Otherwise let $x^*$ be the
supremum in $I$ of the first coordinates of points of $A$.

If no point of $A$ has first coordinate $x^*$, then $(x^*, 0)$ is an upper
bound of $A$, since every point of $A$ has first coordinate $< x^*$. It is the
least one: a smaller point $(y, s) < (x^*, 0)$ has $y < x^*$, and some point
of $A$ has first coordinate $> y$, so lies above $(y, s)$.

If some point of $A$ has first coordinate $x^*$, let
$t^* = \sup\{t : (x^*, t) \in A\}$. Then $(x^*, t^*)$ is an upper bound: points
of $A$ have first coordinate $\le x^*$, those with first coordinate $< x^*$ lie
below it, and those with first coordinate $x^*$ have second coordinate
$\le t^*$. It is the least: an upper bound has first coordinate $\ge x^*$,
because $A$ has a point with first coordinate $x^*$; so a smaller upper bound
would be $(x^*, s)$ with $s < t^*$, but some $(x^*, t) \in A$ has $t > s$.
$\blacksquare$

The same argument shows that a lexicographic product of two complete linear
orders is complete. So the square is compact, since
[completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md),
hence Lindelöf; and it is Hausdorff, since
[linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
