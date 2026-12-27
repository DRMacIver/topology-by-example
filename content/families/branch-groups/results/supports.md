---
name: 'The supports of group elements'
order: 1
status: lean
lean: TopologyByExample.ThinBranch.path_profile
---
## Statement

Every finite subset of $T$ belongs to $G$. Each $x\in G$ is countable,
meets each level in a finite set and contains the whole paths $P(b)$
of only finitely many $b\in I^{\mathbb N}$.

## Proof

For a nonempty string $t$ with predecessor $u$, subtract $P(u)$
from $P(t)$ to get $\{t\}$. The root is already a singleton
generator. Finite sums give all finite supports.

A finite sum of chains is contained in their union. Each chain
is countable and meets each level at most once. Any branch other
than the finitely many infinite branches used in the sum eventually
leaves every one of the chains, so its path cannot be contained
in the sum. $\blacksquare$
