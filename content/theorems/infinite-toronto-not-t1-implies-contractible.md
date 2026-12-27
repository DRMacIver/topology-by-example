---
name: Infinite Toronto spaces failing T₁ are contractible
kind: implication
hypotheses: [toronto, ~finite, ~t1]
conclusion: contractible
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_infinite_not_t1
---
## Statement

Every infinite [Toronto space](../properties/toronto.md) failing
[T₁](../properties/t1.md) is [contractible](../properties/contractible.md).

## Proof

If $X$ fails T₀, it is
[indiscrete](infinite-toronto-not-t0-implies-indiscrete.md), and any
homotopy from the identity to a constant map is continuous.

Otherwise the [order classification](toronto-order-classification.md)
places the upper or lower set topology of a well-order on $X$.
Write $m$ for its minimum. In the upper set topology take
$H(x,t)=x$ for $t<1$ and $H(x,1)=m$. A proper open set $U$ misses
$m$, so its inverse image is $U\times[0,1)$.

In the lower set topology take $H(x,0)=x$ and $H(x,t)=m$ for $t>0$.
Every nonempty open $U$ contains $m$, so its inverse image is
$(U\times[0,1])\cup(X\times(0,1])$. Both homotopies are continuous
and contract $X$ to $m$. $\blacksquare$
