---
value: false
status: lean
lean: TopologyByExample.WeakHilbert.not_linearlyOrderable
---
Suppose a linear order induces the weak topology. Because the space is
[connected](arc-connected.md), this order has no adjacent pair. Indeed,
such a pair $a<b$ would give a separation by the rays below $b$ and
above $a$. Take a countable dense set. The intervals and rays with
endpoints in this set, together with the whole space, form a countable
base since every nonempty open interval meets the dense set. The space
would then be first countable and hence sequential, contradicting the
[sequence obstruction](sequential.md). $\blacksquare$
