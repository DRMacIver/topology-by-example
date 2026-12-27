---
name: Paths and closed initial segments
kind: general
concerns: {properties: [t1, path-connected, contractible]}
status: lean
lean: TopologyByExample.HasClosedInitialSegments.higher_on_path
---
## Statement

Suppose $X$ is [T₁](../properties/t1.md) and is not
[contractible](../properties/contractible.md). Let $r:X\to L$ be
an injection into a linearly ordered set. Suppose
$F\cap\{z:r(z)<a\}$ is closed for every proper closed $F\subset X$
and every $a\in L$. Every path from $x$ to a distinct point passes
through some $z$ with $r(z)>r(x)$.

## Proof

Take a [nondense sequence](path-endpoint-nondense-sequence.md) in
the path image approaching $x$ and avoiding it. Let $F$ be the
closure of its range. If the path reached no point of higher rank
than $x$, injectivity would place the whole sequence in the closed
set $F\cap\{z:r(z)<r(x)\}$. This set misses its limit $x$, a
contradiction. $\blacksquare$
