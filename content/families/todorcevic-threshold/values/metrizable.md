---
property: metrizable
value: false
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.not_metrizable
when: [positive]
---
Suppose $n>0$. By the [density bound](../results/density.md) there is a dense set $D$ of cardinality less than $\mathfrak b$. If a metric induced the topology, the balls about points of $D$ with radii $1/(m+1)$ for $m\in\mathbb N$ would form a base. Indeed, given a ball of radius $\varepsilon$ about $x$, choose such a radius $r<\varepsilon/2$ and a point $y\in D$ at distance less than $r$ from $x$. Then $x$ belongs to the ball of radius $r$ about $y$, which is contained in the given ball by the triangle inequality. This base would have size at most $\max(\aleph_0,|D|)<\mathfrak b$, contradicting the [weight computation](../results/weight.md). $\blacksquare$
