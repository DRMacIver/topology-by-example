---
name: Extracting a compact sequentially discrete subspace
kind: general
concerns:
  properties: [anticompact, has-nontrivial-convergent-sequence, compact, sequentially-discrete]
status: lean
lean: TopologyByExample.exists_sequentiallyDiscrete_compact
---
## Statement

If a space has an infinite [compact](../properties/compact.md) subset but
no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then it has an infinite compact
[sequentially discrete](../properties/sequentially-discrete.md) subspace.

## Proof

Let $K$ be an infinite compact subspace, $Z$ its
[Kolmogorov quotient](../glossary/t0-quotient.md) and $Y$ the set of closed
points of $Z$. Each point $z\in Z$ has a closed
point in its closure. Indeed, compactness and Zorn's lemma give a minimal
nonempty closed subset of $\overline{\{z\}}$. All its points have the same
closure, so it is a singleton since $Z$ is [$T_0$](../properties/t0.md).

Consequently any open set in $Z$ containing $Y$ contains all of $Z$.
Thus a cover of $Y$ by opens of $Z$ has a finite subcover, so $Y$ is
compact. Choose one representative in $K$ of each point of $Y$.
This gives an embedding, since the open sets in $K$ are precisely the
inverse images of open sets in $Z$.

If $Y$ were finite, take a sequence of distinct points of $K$. For each
term choose a closed point in the closure of its image. Some closed point
would be chosen infinitely often. The corresponding subsequence would
converge to its representative, a contradiction.

Finally, the points of $Y$ are closed, so $Y$ is [$T_1$](../properties/t1.md).
It embeds in the original space, so it has no nontrivial convergent sequence.
Hence $Y$ is sequentially discrete, since
[$T_1$ spaces with no nontrivial convergent sequence are sequentially discrete](not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete.md).
$\blacksquare$
