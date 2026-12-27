---
name: Does $k$-Menger imply $k$-Rothberger?
origin: literature
status: solved-here
settled_by: 'The tower of free ultrafilters is Markov $k$-Menger but fails even the $k$-Rothberger selection principle.'
properties: [k-menger, k-rothberger, strategically-k-menger, strategically-k-rothberger, markov-k-menger, markov-k-rothberger]
combinations:
  - [k-menger, ~k-rothberger]
  - [strategically-k-menger, ~strategically-k-rothberger]
  - [markov-k-menger, ~markov-k-rothberger]
lean:
  - declaration: TopologyByExample.UltrafilterLevels.separation
    statement: 'The tower of free ultrafilters is Markov $k$-Menger and is not $k$-Rothberger.'
references:
  - {source: caruvana-clontz-holshouser-2024-selection, locator: "Questions 6.2 and 6.5"}
---
## Statement

If finite choices suffice to select a $k$-cover from a sequence of
$k$-covers, must single choices suffice? Does the corresponding implication
hold for winning strategies, or for Markov winning strategies?

## Solution

All three answers are negative, even for T₁ spaces. The
[tower of free ultrafilters](../spaces/ultrafilter-levels/index.md)
[separates the strongest finite choice condition from the weakest
single choice condition](../spaces/ultrafilter-levels/results/separation.md).
A Markov strategy is a winning strategy with a restriction on memory,
and a winning strategy gives selections for any given sequence of covers.

There are also [Hausdorff](../families/level-refinements/values/t2.md) examples.
For splitting heights, a [level refinement of $\beta\mathbb N$](../families/level-refinements/index.md)
is [Markov $k$-Menger](../families/level-refinements/values/markov-k-menger.md)
but [not $k$-Rothberger](../families/level-refinements/values/not-k-rothberger.md).
