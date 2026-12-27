---
name: When Lindelöfness gives Rothberger selections
order: 4
when: [countable-retained]
status: lean
lean: TopologyByExample.MichaelModification.rothberger_iff
---
## Statement

Suppose $D$ is countable. Then $M(D,L)$ is
[Rothberger](../../../properties/rothberger.md) if and only if it
is Lindelöf.

## Proof

*Lindelöfness gives Rothberger selections.* By the
[Lindelöf criterion](lindelof.md), $L$ is concentrated on $D$.
Since $D$ is countable the
[Rothberger selection argument](../values/rothberger.md) applies.

*Rothberger selections give Lindelöfness.* Repeat one open cover on
every turn to obtain a countable subcover. If the space is empty the
empty family is already a subcover. $\blacksquare$
