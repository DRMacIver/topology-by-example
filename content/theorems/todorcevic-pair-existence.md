---
name: Todorčević’s pair of spaces with hereditarily separable and hereditarily Lindelöf finite powers
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.exists_pair
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  operators: [product]
  properties: [first-countable, t2, hereditarily-separable, hereditarily-lindelof, countable-spread, countable-extent]
references:
  - source: todorcevic-1989-partition
    locator: "Theorem 3.1, p. 27"
    note: "The existence of the pair with an uncountable discrete subspace of the mixed product. In this construction that subspace is also closed."
---
## Statement

There exist [first countable](../properties/first-countable.md) [Hausdorff](../properties/t2.md) spaces $X,Y$ such that for every $n\in\mathbb N$ the spaces $X^n$ and $Y^n$ are both [hereditarily separable](../properties/hereditarily-separable.md) and [hereditarily Lindelöf](../properties/hereditarily-lindelof.md), while $X\times Y$ contains a closed discrete subspace of cardinality $\aleph_1$.

## Proof

Use the [left factor](../spaces/todorcevic-left/index.md) $X$ and [right factor](../spaces/todorcevic-right/index.md) $Y$ obtained by refining the same topology on $\omega_1$ with opposite orders. The countable cylinder bases at each ordinal give [first countability of $X$](../spaces/todorcevic-left/first-countable.md) and [of $Y$](../spaces/todorcevic-right/first-countable.md). The common binary codes separate distinct points in [the left factor](../spaces/todorcevic-left/t2.md) and [the right factor](../spaces/todorcevic-right/t2.md), so both are Hausdorff.

In a power of one factor, [simultaneous comparison of finite tuples](todorcevic-pair-tuples.md) yields [both directions of neighbourhood membership](todorcevic-pair-neighbourhoods.md). This gives [hereditary separability](todorcevic-pair-hereditarily-separable.md) and [hereditary Lindelöfness](todorcevic-pair-hereditarily-lindelof.md) for every finite power, including the zeroth power. In the product of the two factors, the opposite orders instead isolate each point of the [closed discrete diagonal of cardinality $\aleph_1$](todorcevic-pair-diagonal.md). $\blacksquare$
