---
name: Complementary families on power sets
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.powerset_spectrum
---
## Statement

For $\aleph_0\le |Y|\le\mathfrak c$ there is a family of
[pairwise $T_1$-complementary topologies](complementary-topologies-power.md)
on the power set of $Y$ indexed by $I$ exactly when
$|I|\le 2^{\mathfrak c}$.

## Proof

The power set has size at most $2^{\mathfrak c}$ and
$(2^{|Y|})^{\aleph_0}=2^{|Y|\cdot\aleph_0}=2^{|Y|}$.
Apply the [countable power criterion](complementary-topologies-spectrum.md). $\blacksquare$
