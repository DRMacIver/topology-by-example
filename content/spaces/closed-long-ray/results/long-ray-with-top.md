---
name: The space is the long ray with a greatest point added
status: lean
lean: TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
order: 1
---
## Statement

Let $L^\top = L \cup \{\top\}$ be the long ray with a new greatest point $\top$ added, with its order
topology. There is a homeomorphism from $L^*$ onto $L^\top$ that is the identity on $L$ and sends
$\infty$ to $\top$.

## Proof

The long ray has the least point $0$, and
[every nonempty subset of $L$ with an upper bound has a least upper bound](../../long-ray/results/conditionally-complete.md).
Every nonempty subset $S$ of $L$ has a greatest lower bound, the least upper bound of the set of
lower bounds of $S$, which contains $0$ and is bounded above by any element of $S$. So the statement follows from the theorem that
[the one-point compactification of a conditionally complete linear order with a least element is the order with a greatest element added](../../../theorems/one-point-compactification-conditionally-complete-order.md).
$\blacksquare$
