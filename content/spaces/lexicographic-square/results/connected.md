---
name: The square is connected
status: lean
lean: TopologyByExample.LexicographicSquare.instConnectedSpace
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 48"}
---
## Statement

The lexicographic square is connected: it is nonempty and is not the union of
two disjoint nonempty open sets.

## Proof

The square is nonempty, and its order is
[complete](../complete-linearly-orderable.md), so every subset has a least upper
bound and a greatest lower bound. The order is dense: let $(a, b) < (c, d)$.

- If $a = c$, then $b < d$, and $(a, (b + d)/2)$ lies strictly between them.
- If $a < c$ and $b < 1$, then $(a, (b + 1)/2)$ lies strictly between them.
- If $a < c$ and $b = 1$, then $((a + c)/2, 0)$ lies strictly between them.

So the square is connected, by the theorem that
[a densely ordered conditionally complete linear order is connected](../../../theorems/dense-complete-order-connected.md).
$\blacksquare$
