---
name: Every quasi-metrizable space is of countable type
kind: implication
hypotheses: [quasi-metrizable]
conclusion: countable-type
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.countableType
---
## Statement

Every [quasi-metrizable](../properties/quasi-metrizable.md) space is [of countable type](../properties/countable-type.md).

## Proof

In fact, each compact set $K$ has a countable outer base. For a
compatible quasi-metric $d$, take the unions $W_n$ of the forward balls
of radius $1/(n+1)$ centred at points of $K$.

If an open neighbourhood $U$ of $K$ contains no $W_n$, choose
$x_n\in K$ and $y_n\notin U$ with $d(x_n,y_n)<1/(n+1)$.
Compactness gives a cluster point $x\in K$ of $(x_n)$. Choose a forward
ball about $x$ of radius $\varepsilon$ contained in $U$. For arbitrarily
large $n$ we have $d(x,x_n)<\varepsilon/2$. The triangle inequality then
puts some $y_n$ in $U$, a contradiction. $\blacksquare$
