---
value: true
status: lean
lean: TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
---
Every countable subset of $L$ has an upper bound: the ordinal coordinates of its points are
countably many countable ordinals, bounded by some $\gamma<\omega_1$, and $(\gamma+1,m)$ is
above every point. Since closed intervals of $L$ are compact (see the proof that the product is
[weakly locally compact](weakly-locally-compact.md)),
[the closure of every countable subset of $L$ is compact](../../theorems/bounded-countable-sets-omega-bounded.md),
so $L$ is countably compact, because [ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).
The space $L^*$ is compact, hence countably compact.

Both $L$ and $L^*$ carry order topologies, so both are sequentially compact, because
[countably compact linearly orderable spaces are sequentially compact](../../theorems/linearly-orderable-countably-compact-implies-sequentially-compact.md).
Finally, [a product of two sequentially compact spaces is sequentially compact](../../theorems/product-sequentially-compact.md).
$\blacksquare$
