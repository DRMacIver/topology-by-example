---
name: 'Reflecting complete normality at block starts'
order: 22
status: lean
lean: TopologyByExample.GammaTowers.Chain.reflect_completelyNormal
---
## Statement

If the space of a [stretched chain](stretch.md) is completely
normal, so is $X(C)$.

## Proof

Start with two families of basic intervals whose unions are
disjoint. Move each endpoint $i$ to the start $(i,0)$ of
its block, using initial segments for initial segments.
The new unions are disjoint. If two opposite intervals met,
the smaller upper endpoint would belong to both, so the
original intervals would contain its original index.

The trace on each new interval is exactly the preimage
under $q$ of its old trace. By the
[complete normality test](separation.md) the new families
have a separator $Z$. Choose a section $e$ of $q$.
Then $e^{-1}(Z)$ separates the original traces, as $e$ is
injective and preimages of finite errors under $e$ are finite.
Apply the same test to $X(C)$. $\blacksquare$
