---
name: Complementary families on the real line
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.real_spectrum
---
## Statement

There is a family of
[pairwise $T_1$-complementary topologies](complementary-topologies-power.md)
on $\mathbb R$ indexed by $I$ exactly when $|I|\le 2^{\mathfrak c}$.

## Proof

Apply the [countable power criterion](complementary-topologies-spectrum.md)
using $\mathfrak c^{\aleph_0}=\mathfrak c$. $\blacksquare$
