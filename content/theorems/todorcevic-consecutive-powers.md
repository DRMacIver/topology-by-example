---
name: 'Todorčević’s theorem on weak separation in consecutive powers'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.exists_space
concerns:
  properties: [zero-dimensional, t2]
references:
  - {source: todorcevic-1989-partition, locator: "Theorem 3.6, p. 31", note: 'The existence theorem for $n>1$.'}
---
## Statement

A space is *weakly separated* if one can assign to each point $x$ an open neighbourhood $U_x$ so that for distinct $x,y$ at least one of $x\notin U_y$ and $y\notin U_x$ holds.

For every integer $n\geq0$ there is a [zero-dimensional](../properties/zero-dimensional.md) [Hausdorff](../properties/t2.md) space $X$ of cardinality the [bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$ with both of the following properties.

* Every weakly separated subspace of $X^n$ has cardinality less than $\mathfrak b$.
* $X^{n+1}$ contains a closed discrete subspace of cardinality $\mathfrak b$.

## Proof

Use the [space $X_n$ on $n+1$ sheets](../families/todorcevic-threshold/index.md). Its defining coordinates [separate points](../families/todorcevic-threshold/values/t2.md) and give a [clopen base](../families/todorcevic-threshold/values/zero-dimensional.md). It has [cardinality $\mathfrak b$](../families/todorcevic-threshold/results/cardinality.md).

*The lower power.* Each point of $X_n^n$ uses at most $n$ of the $n+1$ sheets. After making the sheet labels constant in a large family of tuples, the unused label lets the [matching theorem](todorcevic-matching.md) apply to both equal and unequal ranks. The resulting [mutual pair of neighbourhoods](../families/todorcevic-threshold/results/mutual-pair.md) [excludes a weakly separated subspace of size at least $\mathfrak b$](../families/todorcevic-threshold/results/small.md).

*The next power.* Take one point from every sheet at a common rank and let that rank vary. These tuples have [cardinality $\mathfrak b$](../families/todorcevic-threshold/results/diagonal-size.md). Agreement of ranks is [closed](../families/todorcevic-threshold/results/diagonal-closed.md), and the tests on all $n+1$ sheets [isolate each tuple](../families/todorcevic-threshold/results/diagonal-discrete.md). $\blacksquare$
