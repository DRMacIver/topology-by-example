---
name: 'Nonempty Volterra spaces are weakly Volterra'
kind: implication
hypotheses: [volterra]
conclusion: weakly-volterra
conditions: [nonempty]
status: lean
lean: TopologyByExample.VolterraSpace.weakly
---
## Statement

A nonempty [Volterra](../properties/volterra.md) space is
[weakly Volterra](../properties/weakly-volterra.md).

## Proof

The intersection of any two dense $G_\delta$ sets is dense, and every
dense set in a nonempty space is nonempty. $\blacksquare$
