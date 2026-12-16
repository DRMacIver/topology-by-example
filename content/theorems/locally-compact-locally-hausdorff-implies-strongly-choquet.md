---
name: 'A compact neighbourhood strategy in locally Hausdorff spaces'
kind: implication
hypotheses: [locally-compact, locally-hausdorff]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.local_hausdorff
---
## Statement

Every locally compact locally Hausdorff space is strongly Choquet.

## Proof

Respond to each marked neighbourhood with a compact neighbourhood
of the marked point contained both in the given neighbourhood and
in some Hausdorff neighbourhood of the point. The responses form
a decreasing sequence of nonempty compact subsets of the first
response. Since this first response is Hausdorff, these compact sets
are relatively closed and have a common point. That point belongs to
every neighbourhood played.
$\blacksquare$
