---
name: 'Testing $cs^*$-character on countable subspaces'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.transversal_of_countable_subspaces
---
## Statement

A space $X$ satisfies both the
[full](../properties/full-transversal-dichotomy.md) and the
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomy if every countable subspace has countable $cs^*$-character.

A space has *countable $cs^*$-character* if each of its points has
a countable [$cs^*$-network](transversal-network-full.md) on the space.

## Proof

For disjoint countably infinite rows $S_i$ converging to $x$, take
$D=\{x\}\cup\bigcup_i S_i$. A countable $cs^*$-network at $x$ in
$D$ works also on $D$ in the ambient space. Indeed, every open
neighbourhood restricts to one in $D$, and convergence in $D$ to
$x$ agrees with convergence in $X$ to $x$ for subsets of $D$.

*Full transversals.* If every thinning admits a converging full
transversal, the [network argument for full transversals](transversal-network-full.md)
gives one converging set containing tails of every row.

*Partial transversals.* Suppose every thinning admits an infinite
partial transversal converging to $x$. Apply this to the
[single thinning for all domains](transversal-network-partial.md).
The union of its rows over the domain of that transversal converges
to $x$. It meets each original row indexed by the domain in an
infinite set. $\blacksquare$

A sufficient condition uses
[ideals generated from finite sets on each countable subspace](transversal-generated-dichotomies.md).
