---
name: 'Clopen separation below the continuum'
kind: implication
hypotheses: [cardinality-less-than-c]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.strong_zero_of_small
cross_ids:
  pi-base: [T000300]
---
## Statement

Every space of cardinality less than the continuum is strongly zero-dimensional.

## Proof

Suppose the continuous real functions $f$ and $g$ have disjoint zero sets.
Choose $t$ in $(0,1)$ different from every ratio $|f(x)|/|g(x)|$ with
$g(x)\ne 0$. This is possible because there are fewer such ratios than
points of the interval. Then $|f|$ and $t|g|$ are nowhere equal, even at
the zeros of $g$. Thus the open set where $|f|<t|g|$ has open complement.
It contains all zeros of $f$ and none of $g$.
$\blacksquare$
