---
value: true
status: lean
lean: TopologyByExample.FixedOrders.joined
---
A continuous self-map $f$ preserves the order since it preserves
specialisation. Start at the least element and iterate $f$, obtaining
an increasing sequence. Its supremum $b$ exists. If the sequence enters the reversed summand,
the terms there have a greatest element. Otherwise take the supremum
in $\omega+1$.
Monotonicity makes $f(b)$ an upper bound, so $b\le f(b)$. If $b<f(b)$,
the inverse image of the open ray above $b$ is a neighbourhood of $b$.
It contains a term of the sequence by the supremum property, forcing
the next term above $b$, a contradiction. $\blacksquare$
