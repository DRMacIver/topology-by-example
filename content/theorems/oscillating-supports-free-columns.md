---
name: "Free coordinates in an open set of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [countable-pi-character, second-category]
status: lean
lean: TopologyByExample.OscillatingSupports.free_columns
---
## Statement

Every nonempty open set in the
[space of oscillating supports](../spaces/oscillating-supports/index.md)
takes both bits at each admitted label outside a finite set.

## Proof

Choose a nonempty basic cylinder inside the open set. Discard any
conditions on inadmissible labels, where all rows vanish. At any other
admitted label outside this finite set add either chosen value to the
conditions. The [finite pattern](oscillating-supports-finite-patterns.md)
is realised by a row in the cylinder. $\blacksquare$
