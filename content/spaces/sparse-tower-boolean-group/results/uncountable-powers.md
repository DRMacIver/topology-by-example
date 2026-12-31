---
name: Failure of $\alpha_4$ in all uncountable powers
order: 5
status: lean
lean: TopologyByExample.Alpha.TowerGroup.uncountable_power
---
## Statement

For every uncountable set $I$, the power $H(B)^I$ fails $\alpha_4$.

## Proof

Every factor has more than one point and is [Hausdorff](../t2.md).
Thus all $|I|$ factors have non-indiscrete topology. The
[product bound](../../../theorems/alpha-1-product-bound.md) would
give $|I|<\mathfrak b$ if the power had $\alpha_4$. But under the
continuum hypothesis,
$\mathfrak b\le\mathfrak c=\aleph_1\le |I|$.
$\blacksquare$
