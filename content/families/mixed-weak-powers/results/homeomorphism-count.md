---
name: 'Counting all homeomorphisms'
order: 11
status: lean
lean: TopologyByExample.WeakProduct.Switch.homeomorphism_count
---
## Statement

If $G$ is separable, the homeomorphism group of $M(G,I,L)$
has cardinality $2^{|I|}$.

## Proof

The [coordinate permutations](coordinate-permutations.md) give the lower
bound. Each homeomorphism is determined by its values on a
[dense set](cardinal-invariants.md) $D$ of size $|I|$, since the space
is Hausdorff. These values amount to a map from $D\times I$ to $Z$.
The second countable Hausdorff space $Z$ has size at most $\mathfrak c$,
so this gives at most $\mathfrak c^{|I|}=2^{|I|}$ choices. $\blacksquare$
