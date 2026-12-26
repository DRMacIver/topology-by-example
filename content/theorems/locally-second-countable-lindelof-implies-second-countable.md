---
name: "Local second countability in Lindelöf spaces"
kind: implication
hypotheses: [locally-second-countable, lindelof]
conclusion: second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.secondCountable
---
## Statement

If $X$ is [locally second countable](../properties/locally-second-countable.md) and is [Lindelöf](../properties/lindelof.md), then $X$ is [second countable](../properties/second-countable.md).

## Proof

The Lindelöf degree is $\aleph_0$. By the [bound for weight](locally-second-countable-weight.md),
$X$ has a countable base. $\blacksquare$
