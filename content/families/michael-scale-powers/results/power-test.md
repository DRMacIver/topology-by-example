---
name: 'Normality of a countable power'
order: 10
status: lean
lean: TopologyByExample.MichaelScale.Family.countable_power_normal_iff
---
## Statement

The countably infinite power of $M(A)$ is normal exactly when the enumerations
of $A$ are eventually bounded by a single function.

## Proof

*Normality.* A bound gives [metrizability](metric.md) by the [core test](core.md).

*Boundedness.* Without a bound, the finite initial segments still form a closed
discrete sequence in the core. Apply the [closed product test](closed.md)
and the [normality criterion](normal.md). $\blacksquare$
