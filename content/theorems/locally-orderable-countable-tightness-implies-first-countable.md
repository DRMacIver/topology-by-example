---
name: Locally orderable spaces of countable tightness are first countable
kind: implication
hypotheses: [locally-orderable, countable-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.FiniteLevels.first_countable
---
## Statement

Every [locally orderable](../properties/locally-orderable.md) space
of [countable tightness](../properties/countable-tightness.md) is
[first countable](../properties/first-countable.md).

## Proof

Fix a point and a linearly orderable neighbourhood of it. The
neighbourhood inherits countable tightness, so it is first countable
by the [ordered space theorem](go-space-countable-tightness-implies-first-countable.md).
A countable neighbourhood base there is still a neighbourhood base
at the point in the whole space. Taking interiors gives an open
base. $\blacksquare$
