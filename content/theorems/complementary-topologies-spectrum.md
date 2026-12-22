---
name: Complementary families on sets absorbing countable powers
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.countable_power_spectrum
---
## Statement

For an infinite set $X$ with $|X|^{\aleph_0}=|X|$, a family of
[pairwise $T_1$-complementary topologies](complementary-topologies-power.md)
indexed by $I$ exists exactly when
$|I|\le\max(|X|,2^{\mathfrak c})$.

## Proof

The [trace bound](complementary-topologies-traces.md) gives necessity.
Since $|X|\ge\aleph_0^{\aleph_0}=\mathfrak c$, the
[hyperconnected construction](complementary-topologies-hyperconnected.md)
applies up to $2^{\mathfrak c}$. For
[larger sets](complementary-topologies-large-sets.md) the maximum
is $|X|$. Take subfamilies to obtain every smaller size. $\blacksquare$
