---
name: Matching points across the summands by clopen neighbourhoods
kind: general
concerns: {properties: [rigid, abelian-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.clopenMatch_iff
---
## Statement

Let $x\in X$ and $y\in Y$. A self-homeomorphism of the
[sum](../operators/sum.md) $X\sqcup Y$ carries $x$ to $y$ if and only if
there are clopen neighbourhoods $U$ of $x$ in $X$ and $V$ of $y$ in $Y$
and a homeomorphism $U\to V$ taking $x$ to $y$.

## Proof

For such a self-homeomorphism $h$ of the sum, take
$U=X\cap h^{-1}(Y)$ and $V=Y\cap h(X)$. Both are clopen and
$h$ restricts to a homeomorphism from the first onto the second.

Conversely, exchange $U$ and $V$ using the given map on $U$ and its
inverse on $V$, fixing all other points. This involution is continuous
on the three clopen pieces and hence on the sum. $\blacksquare$
