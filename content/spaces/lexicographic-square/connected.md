---
value: true
status: lean
lean: TopologyByExample.LexicographicSquare.instConnectedSpace
lean_proof: "TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace"
references:
  - {source: steen-seebach-2e, locator: "Example 48"}
---
The order is
[complete](complete-linearly-orderable.md), so every subset has a least upper
bound and a greatest lower bound. The order is also dense: let $(a, b) < (c, d)$.

- If $a = c$, then $b < d$, and $(a, (b + d)/2)$ lies strictly between them.
- If $a < c$ and $b < 1$, then $(a, (b + 1)/2)$ lies strictly between them.
- If $a < c$ and $b = 1$, then $((a + c)/2, 0)$ lies strictly between them.

So the square is connected, by the theorem that
[a densely ordered conditionally complete linear order is connected](../../theorems/dense-complete-order-connected.md).
$\blacksquare$
