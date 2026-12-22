---
name: Relatively compact sets have bounded height
order: 2
status: lean
lean: TopologyByExample.UltrafilterLevels.bounded
references:
  - {source: caruvana-clontz-holshouser-2024-selection, locator: "Definition 4.31 and Question 6.6"}
---
## Statement

A subset of the [tower of free ultrafilters](../index.md) is relatively
compact if and only if it meets only finitely many levels. Thus the
space is relatively hemicompact, meaning that there is a countable
cofinal family of relatively compact sets under inclusion.

## Proof

The initial segments $\bigcup_{i<n}L_i$ form an increasing open cover.
Each relatively compact set must lie in a single initial segment.
Conversely each [level is relatively compact](../sigma-relatively-compact.md),
so any set contained in finitely many levels is relatively compact.
$\blacksquare$
