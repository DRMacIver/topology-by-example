---
name: Nonempty hyperconnected Alexandrov spaces are weakly contractible
kind: implication
hypotheses: [hyperconnected, alexandrov]
conditions: [nonempty]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.HyperconnectedSpecialization.weakContractible_of_alexandrov
---
## Statement

A nonempty [hyperconnected](../properties/hyperconnected.md)
[Alexandrov](../properties/alexandrov.md) space is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

The smallest open neighbourhood of $x$ consists of the points
above $x$ in the [specialisation preorder](directed-specialisation-countable-limits.md).
Two such neighbourhoods meet by hyperconnectedness. Thus any
two points have a common upper bound. Since every sphere is
separable, [all sphere maps are nullhomotopic](directed-specialisation-separable-nullhomotopy.md).
$\blacksquare$
