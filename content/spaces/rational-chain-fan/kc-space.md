---
value: true
status: lean
lean: instance
---
Every block is [KC](../../theorems/one-point-compactification-kc-space-of-compactly-generated.md)
because the rationals are metrizable. The map of each block into the
fan is a closed embedding. Indeed, a closed subset of one block has
finite trace on every other block, and misses a tail on every ray.

It follows that a compact set $K$ has closed trace on each block.
If $p\in K$ this suffices for closedness. Otherwise the open complements
of the closed sets
$$
\{p\}\cup\bigcup_{i\in\mathbb N}\bigcup_{n\ge m}B_{i,n}
$$
form an increasing cover of $K$ as $m$ increases. One member covers
$K$, so the complement of $K$ contains a tail in every ray, as
required. $\blacksquare$
