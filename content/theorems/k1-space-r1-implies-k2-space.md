---
name: Compact generation of compactly coherent R₁ spaces
kind: implication
hypotheses: [k1-space, r1]
conclusion: k2-space
status: lean
lean: TopologyByExample.CompactTests.two_of_coherent_r1
---
## Statement

Every [compactly coherent](../properties/k1-space.md)
[$R_1$](../properties/r1.md) space is
[compactly generated](../properties/k2-space.md).

## Proof

Suppose $A\subseteq X$ has closed preimage under every continuous map
from a compact Hausdorff space. Any two topologically indistinguishable
points of $X$ have the same membership in $A$. Indeed, the two-point
subspace is first countable, so compactly generated. The trace of $A$
passes the tests there by composition with the inclusion, and hence is
closed in the two-point subspace.

Let $K$ be a compact subspace of $X$. Its Kolmogorov quotient $q:K\to Q$
is compact Hausdorff, since $K$ is $R_1$. Choose a section $s:Q\to K$.
Every open set in $K$ is a union of fibres of $q$, so $s$ is continuous.
Consequently $s^{-1}(A\cap K)$ is closed in $Q$. Its preimage under
$q$ is precisely $A\cap K$ by the first paragraph. Thus $A\cap K$
is closed in $K$ and compact coherence makes $A$ closed. $\blacksquare$
