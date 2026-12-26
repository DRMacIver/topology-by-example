---
name: A Markov strategy for splitting level refinements
kind: general
concerns:
  properties: [compact, t2, markov-k-menger]
status: lean
lean: TopologyByExample.LevelRefinement.markov
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, §6, Questions 2 and 5'
    note: 'Comparison of the two selection games on compact covers.'
---
## Statement

Let $Y$ be a compact Hausdorff space and $h:Y\to\mathbb N$ a function
taking infinitely many values on each infinite compact subset of $Y$.
The [level refinement](level-ideal-closure.md) $X_h$ is
[Markov $k$-Menger](../properties/markov-k-menger.md).

## Proof

The [compactness criterion](level-ideal-compactness.md) makes every compact
subset of $X_h$ finite. Also, the
[relatively compact initial segments](level-ideal-cofinality.md) of the
levels cover $X_h$. Thus $X_h$ is anticompact and $\sigma$-relatively
compact. The [Markov strategy for these spaces](anticompact-sigma-relatively-compact-implies-markov-k-menger.md)
uses only the current cover and the turn number. $\blacksquare$
