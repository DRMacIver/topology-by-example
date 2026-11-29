---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.instFirstCountableTopology
---
## Proof

The interval $I = [0, 1]$ with its usual order is densely ordered, since
$(a + b)/2$ lies between any $a < b$, and it has the least element $0$ and the
greatest element $1$. Its order topology is the Euclidean topology, which is
first countable, the intervals of length $1/n$ around a point $x$, intersected
with $I$, forming a neighbourhood base at $x$. So the square is first countable,
by the theorem that
[a lexicographic product of two densely ordered first countable linear orders, the second with a least and a greatest element, is first countable](../../theorems/lexicographic-product-first-countable.md).
$\blacksquare$
