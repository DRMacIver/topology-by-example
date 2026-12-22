---
name: 'Hemicompactness in countable strategically $k$-Menger $k_1$-spaces'
kind: implication
hypotheses: [countable, k1-space, strategically-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemicompact_of_countable_strategy
lean_proof: "@TopologyByExample.CoverGames.hemicompact_of_countable_strategy X t h1 h2 h3"
---
## Statement

Every [countable](../properties/countable.md)
[compactly coherent](../properties/k1-space.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space is [hemicompact](../properties/hemicompact.md).

## Proof

For the empty space take the constant sequence of empty sets. Otherwise
let $f\colon\mathbb N\to X$ be a surjection. The strategy gives the
[$k$-Menger property](strategically-k-menger-implies-k-menger.md).
By the [criterion for an enumeration](compact-traces-hemicompact.md)
it suffices to show that the ideal of sets $s\subseteq\mathbb N$ with
$f[s]$ contained in a compact set is analytic.

The [tree of finite responses](compact-bounds-strategic-sequences.md)
writes this ideal as a countable union of hereditary families of finite
character. Each such family is closed in $2^{\mathbb N}$. Indeed, if
$s$ lies outside it, some finite $t\subseteq s$ lies outside it too.
All sets containing $t$ then lie outside the family and form an open
neighbourhood of $s$. Thus the ideal is a countable union of closed
sets and hence analytic. $\blacksquare$
