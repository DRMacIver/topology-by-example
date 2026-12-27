---
name: 'The refined Stone–Čech product is quasi-regular'
kind: transfer
operator: h-closed-envelope
clauses:
  - [result.quasi-regular]
status: lean
lean: TopologyByExample.HClosedEnvelope.quasiRegular
---
## Statement

For every $X$ the [refined Stone–Čech product](../operators/h-closed-envelope.md)
$E(X)$ is [quasi-regular](../properties/quasi-regular.md).

## Proof

Each nonempty open set of $E(X)$ contains the trace of a nonempty
ordinary product open set $U$ on the complement of
$\eta(X)\times\{\infty\}$. This complement contains every finite level.
Some finite level meets $U$ because $\mathbb N$ is dense in the
convergent sequence. Its intersection with $U$ is open in the compact
Hausdorff product, hence contains the closure of a nonempty open set
of that product. Passing to the refinement preserves openness and
can only shrink the closure. $\blacksquare$
