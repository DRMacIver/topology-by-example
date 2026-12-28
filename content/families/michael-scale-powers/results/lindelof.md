---
name: 'The exact Lindelöf criterion'
order: 15
status: lean
lean: TopologyByExample.MichaelScale.Scale.lindelof_iff
---
## Statement

The nonempty power $M_s^I$ is Lindelöf exactly when $I$ is finite
and $\mathfrak b=\aleph_1$.

## Proof

*Necessity.* A projection gives the [one-factor restriction](scale.md).
The [closed product](closed.md) excludes all infinite exponents.

*Sufficiency.* Apply the [finite-power theorem](finite.md). $\blacksquare$
