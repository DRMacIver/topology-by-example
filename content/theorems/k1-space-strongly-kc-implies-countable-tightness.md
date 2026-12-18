---
name: Compactly coherent strongly KC spaces have countable tightness
kind: implication
hypotheses: [k1-space, strongly-kc]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.countablyTight_of_compactlyCoherent_stronglyKC
---
## Statement

Every [compactly coherent](../properties/k1-space.md)
[strongly KC](../properties/strongly-kc.md) space has
[countable tightness](../properties/countable-tightness.md).

## Proof

For $A\subseteq X$ write $B$ for the union of the closures of its
countable subsets. Fix a compact subspace $K$. A sequence in $B\cap K$
has a cluster point in $K$. For each term choose a countable subset of
$A$ whose closure contains that term. The closure of their countable
union contains the cluster point, which therefore belongs to $B\cap K$.

So $B\cap K$ is countably compact, hence closed in $X$ and in $K$.
Compact coherence makes $B$ closed. Since $A\subseteq B\subseteq\overline A$,
every point of $\overline A$ lies in the closure of a countable subset of
$A$. $\blacksquare$
