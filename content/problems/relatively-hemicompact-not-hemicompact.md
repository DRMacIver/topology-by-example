---
name: Must relatively hemicompact spaces be hemicompact?
origin: literature
status: solved-here
settled_by: The tower of free ultrafilters has countably many cofinal relatively compact sets but every compact subset is finite.
properties: [hemicompact, sigma-relatively-compact]
lean:
  - declaration: TopologyByExample.UltrafilterLevels.bounded
    statement: A subset of the tower is relatively compact exactly when it meets only finitely many levels.
  - declaration: TopologyByExample.UltrafilterLevels.not_hemi
    statement: The tower is not hemicompact.
references:
  - {source: caruvana-clontz-holshouser-2024-selection, locator: "Question 6.6, second part"}
---
## Statement

Suppose that the relatively compact subsets of a space have a countable
cofinal family under inclusion. Must its compact subsets also have one?
Here a set is relatively compact when every open cover of the ambient
space has a finite subfamily covering that set.

## Solution

No. In the [tower of free ultrafilters](../spaces/ultrafilter-levels/index.md)
the finite initial segments of the tower are
[cofinal among relatively compact sets](../spaces/ultrafilter-levels/results/bounded.md).
Every compact set is [finite](../spaces/ultrafilter-levels/anticompact.md),
whereas the space is [uncountable](../spaces/ultrafilter-levels/countable.md).
A countable family of compact sets cannot even cover the singletons.

A [Hausdorff](../families/level-refinements/values/t2.md) example is a
[level refinement of $\beta\mathbb N$](../families/level-refinements/index.md)
with splitting heights. The initial segments of its levels are
[cofinal among relatively compact sets](../theorems/level-ideal-cofinality.md),
but it is [not hemicompact](../families/level-refinements/values/not-hemicompact.md).
