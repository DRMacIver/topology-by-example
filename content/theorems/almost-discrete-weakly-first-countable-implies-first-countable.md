---
name: Almost discrete weakly first countable spaces are first countable
kind: implication
hypotheses: [almost-discrete, weakly-first-countable]
conclusion: first-countable
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.first_of_weak
---
## Statement

An [almost discrete](../properties/almost-discrete.md)
[weakly first countable](../properties/weakly-first-countable.md) space
is [first countable](../properties/first-countable.md).

## Proof

Let $p$ be the only nonisolated point, and let $B_n(x)$ be the
sets witnessing weak first countability at $x$. Fix $n$. We claim
that $B_n(p)$ is open.

The set $B_n(p)$ contains a member of the sequence at each of its points. At $p$ it contains itself. At every other $x\in B_n(p)$, the open singleton $\{x\}$ contains some
$B_m(x)$, which therefore lies in $B_n(p)$. This proves the claim.

Thus $B_n(p)$ for $n\in\mathbb N$ form a countable neighbourhood
base at $p$. A singleton suffices at every other point. $\blacksquare$
