---
name: 'The least number of binary tests'
order: 12
when: [selective]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.binary_iff
---
## Statement

For a selective $K$ and an infinite set $I$ there is a continuous
injection $K\to\{0,1\}^I$ if and only if $|A|\leq |I|$.

## Proof

*Sufficiency.* Take as coordinates the digits of $p$ and the
indicators of all singletons $\{(a,1)\}$ for $a\in A$. The
[code projection](cuts.md) is continuous and these singletons
are clopen. The digits separate different codes and each indicator
distinguishes its own pair. There are at most $|I|$ coordinates,
so repeat tests if necessary.

*Necessity.* Apply the [coordinate bound](power-bound.md)
with $Z=\{0,1\}$ discrete. $\blacksquare$
