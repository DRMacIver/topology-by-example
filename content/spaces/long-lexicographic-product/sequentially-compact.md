---
value: true
status: lean
lean: TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
---
## Proof

We show that $L$ and $L^*$ are countably compact and sequentially compact, and then pass to the product.

Every countable subset of $L$ has an upper bound: the ordinal coordinates of its points are countably many countable ordinals, so they are bounded by some $\gamma<\omega_1$, and $(\gamma+1,m)$ lies above every point of the subset. The closed intervals of $L$ are compact, because [bounded subsets of $L$ have least upper bounds](results/conditionally-complete.md) and so
[closed intervals of a conditionally complete order are compact](../../theorems/conditionally-complete-order-compact-intervals.md), as in the proof that the product is [weakly locally compact](weakly-locally-compact.md). The space $L$ has least element $(0,m)$, and its rays $\{s : s\le b\}$ are closed in the order topology. So
[the closure of every countable subset of $L$ is compact](../../theorems/bounded-countable-sets-omega-bounded.md), and $L$ is countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md). The space $L^*$ is [compact](weakly-locally-compact.md), hence [countably compact](../../theorems/compact-implies-countably-compact.md).

Both $L$ and $L^*$ carry order topologies, so both are sequentially compact, because
[countably compact linearly orderable spaces are sequentially compact](../../theorems/linearly-orderable-countably-compact-implies-sequentially-compact.md).
Finally, [a product of two sequentially compact spaces is sequentially compact](../../theorems/product-sequentially-compact.md), so $L\times L^*$ is sequentially compact. $\blacksquare$
