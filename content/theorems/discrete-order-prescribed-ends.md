---
name: A discrete order with prescribed endpoints
kind: general
concerns:
  properties: [linearly-orderable, discrete]
status: lean
lean: TopologyByExample.UltraOrder.prescribed
---
## Statement

Let $l,r$ belong to a set $A$ and suppose they are distinct unless
$A$ is a singleton. There is a linear order on $A$ with least element
$l$ and greatest element $r$ in which every element other than $l$
has an immediate predecessor and every element other than $r$ has an
immediate successor.

## Proof

For a finite set use the order of a finite initial segment of
$\mathbb N$. For an infinite set choose a well-order on $A$, and
take the ordered sum
$$
\mathbb N + (A\times\mathbb Z) + \mathbb N^{\mathrm{op}},
$$
using the lexicographic order on the middle term and reversing
the usual order on the final copy of $\mathbb N$. Each element
has all its required immediate neighbours within its own summand.
The first and last summands give the endpoints. This ordered sum
has cardinality $|A|$ by infinite cardinal arithmetic.

In either case pull back the order along a bijection from $A$,
using transpositions if necessary to ensure that $l$ and $r$
map to the two endpoints. $\blacksquare$
