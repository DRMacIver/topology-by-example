---
value: true
status: lean
lean: TopologyByExample.LongRayWithOpenTip.cozeroComplemented
---
Every dense cozero set in the closed long ray $L$ contains
$\infty$. Indeed, a [cozero set](../../glossary/zero-and-cozero-sets.md) is a countable union
of closed sets. If it omits $\infty$, each closed piece is compact in the
long ray and hence bounded. Countably many bounds have an [upper
bound](../long-ray/results/countable-sets-bounded.md) in that ray, so the set misses a nonempty open tail.

Let $q\colon X\to L$ be the [projection](index.md) sending $t$ to $\infty$. Every continuous real function takes the same value
at $t$ as at $\infty$, since every neighbourhood of $\infty$
contains $t$. Thus a cozero set $U$ is exactly $q^{-1}(U\cap L)$.

The [cozero complementation of $L$](../closed-long-ray/cozero-complemented.md)
gives a cozero set $V$ disjoint from $U\cap L$ with
$(U\cap L)\cup V$ dense in $L$. This union is [itself cozero](../../glossary/zero-and-cozero-sets.md),
so it contains $\infty$. Thus $U\cup q^{-1}(V)$ contains $t$ as
well as a dense subset of $L$. The cozero set $q^{-1}(V)$ is the
required partner. $\blacksquare$
