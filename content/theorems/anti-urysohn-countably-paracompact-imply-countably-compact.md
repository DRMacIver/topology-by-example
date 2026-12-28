---
name: Countably paracompact anti-Urysohn spaces are countably compact
kind: implication
hypotheses: [anti-urysohn, countably-paracompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.AntiUrysohnSpace.countablyCompact
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[anti-Urysohn](../properties/anti-urysohn.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Suppose the space is nonempty. Take a locally finite open refinement
of a countable open cover and choose a nonempty open set $W$ meeting
only finitely many refinement members. These members have dense union.
Indeed, for any nonempty open set $U$, take a point of
$\overline U\cap\overline W$. A refinement member containing that
point meets both $W$ and $U$.

Replacing these finitely many sets by original members gives a finite
family with dense union. Thus the space is
[feebly compact](feebly-compact-countable-covers.md), which with countable
paracompactness gives
[countable compactness](countably-paracompact-feebly-compact-implies-countably-compact.md).
$\blacksquare$
