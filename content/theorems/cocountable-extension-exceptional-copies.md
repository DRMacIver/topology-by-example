---
name: Free copies and continuous maps into metrizable spaces
kind: general
concerns: {properties: [metrizable, lindelof]}
status: lean
lean: TopologyByExample.CocountableExtension.countable_disagreement
---
## Statement

Let $X$ and $N$ be nonempty. A continuous map from the
[co-countable extension](../operators/cocountable-extension.md) $C(X,N)$
to a [Hausdorff](../properties/t2.md) space is constant on $X$.
If $X$ is [Lindelöf](../properties/lindelof.md) and the target is
[metrizable](../properties/metrizable.md), the map takes this same value
throughout all but countably many copies of $N$.

## Proof

Any two open neighbourhoods of points of $X$ contain a common free
copy of $N$, as there are uncountably many free copies and each
neighbourhood misses at most countably many. Distinct images would give
disjoint neighbourhoods.

Write $a$ for the common value on $X$. In the metrizable case take
preimages of the balls of radius $1/n$ about $a$ for all $n\ge1$.
For each such open set $U$, choose for each $x\in X$ a neighbourhood
$W_x$ in $X$ over which all but countably many copies lie in $U$.
A countable subcover of $X$ shows that $U$ misses only countably
many copies in total. Collect these exceptions over all $n$.
Each remaining copy maps to the intersection of the balls, which is $\{a\}$. $\blacksquare$
