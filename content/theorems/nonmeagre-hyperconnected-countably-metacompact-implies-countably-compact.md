---
name: Nonmeagre hyperconnected countably metacompact spaces are countably compact
kind: implication
hypotheses: [second-category, hyperconnected, countably-metacompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_countablyMetacompact_of_nonmeagre
---
## Statement

A hyperconnected space of second category that is countably metacompact is
countably compact.

## Proof

Every nonempty open set is dense. A point-finite family of nonempty open sets
must be finite: otherwise choose countably many distinct members. Each
complement is closed and nowhere dense, and these complements cover the
space, since no point belongs to all the chosen members. This would make the
space meagre.

Refine any countable open cover by a point-finite open family. Discarding empty
members leaves a finite cover. Choosing an original cover member containing
each refinement member gives a finite subcover. $\blacksquare$
