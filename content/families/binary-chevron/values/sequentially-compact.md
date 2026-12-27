---
property: sequentially-compact
value: true
status: lean
lean: instance
---
We find a subsequence converging even with prefix tests.

*First differences.* For each pair of distinct terms of the sequence,
record the first coordinate where they differ, counting a blank as a
third possible value. The set $J$ of recorded coordinates is countable.
Pass to a subsequence eventually constant at each coordinate in $J$.
This is possible since
[countable products of sequentially compact spaces are sequentially compact](../../../theorems/countable-product-sequentially-compact.md),
applied to finite discrete spaces indexed by $J$.

*A limit node.* Call $i$ settled if the terms of this subsequence
eventually have the same defined prefix through $i$. These coordinates
form an initial segment, and the fixed prefixes agree where they overlap.
Let $z$ be their union.

Infinitely many terms lie in $E(z)$. Otherwise all sufficiently late
terms strictly extend $z$. They agree below its first blank $i$ and
all have a bit at $i$. If any two of them differ there, then $i\in J$
and that bit is eventually constant. If no two differ there, it is
already constant on the tail. Either way $i$ is settled, a contradiction.

Restrict to the terms in $E(z)$. They eventually pass each finite list
of prefix tests at $z$, giving convergence in both topologies.
$\blacksquare$
