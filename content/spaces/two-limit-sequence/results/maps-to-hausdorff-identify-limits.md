---
name: Continuous maps to Hausdorff spaces identify the limits
status: lean
lean: TopologyByExample.TwoLimitSequence.eq_of_continuous
order: 3
---
## Statement

Let $Y$ be a Hausdorff space and $f : X \to Y$ continuous. Then $f(a) = f(b)$.

## Proof

Since [the sequence converges to both limits](converges-to-both-limits.md) and $f$
is continuous, the sequence $f(0), f(1), \dots$ converges to $f(a)$ and to $f(b)$.
A sequence in a Hausdorff space has at most one limit, so $f(a) = f(b)$.
$\blacksquare$
