---
value: true
status: lean
lean: TopologyByExample.CoveredLadder.closed_retracts
lean_proof: TopologyByExample.CoveredLadder.closed_retracts false
---
Let $f$ be a continuous idempotent self-map. Its fibres are closed by
[$T_1$](t1.md), hence closed in the original topology. If the range is
countable, one fibre is uncountable and so is the
[whole space](../stationary-limits/results/closed-countable.md).

Now suppose the range is uncountable. Given $x$, take a
[ladder](../stationary-limits/results/ladders.md) $M$ in the range
avoiding $f(x)$, at an ordinal $b>\max(a,f(x))$ with label $x$.
Its terms converge to $x$ and are fixed by $f$, so they also
converge to $f(x)$.

The set $M(\mathbb N)\cup\{b,x\}$ is closed. Indeed ladders with
distinct suprema meet only finitely, since the higher one eventually
passes the lower supremum. Thus every ladder at a stage other than
$b$ eventually misses the set, and the two prescribed limits at
$b$ already belong to it. This proves closedness in the original
topology. The distinguished ladder at $a$ also eventually misses the
set, so it remains closed.

Consequently $f(x)$ lies in this set and can only be $x$. Thus every
retract is a singleton or the whole space, hence closed. $\blacksquare$
