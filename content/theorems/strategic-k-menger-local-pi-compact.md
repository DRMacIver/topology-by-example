---
name: A compact neighbourhood from one countable local $\pi$-base and the $k$-Menger game
kind: general
concerns:
  properties: [k1-space, pseudoradial, countable-pi-character, strategically-k-menger, nowhere-locally-compact]
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.not_nowhere_of_piBase
---
## Statement

Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and is either a [$k_1$-space](../properties/k1-space.md) or
[pseudoradial](../properties/pseudoradial.md). If some point has a
[countable local $\pi$-base](../properties/countable-pi-character.md),
then $X$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose every compact set has empty interior. List a countable local
$\pi$-base at $p$ as $(B_n)$ with each member repeated infinitely
often. Each $B_n$ is nonempty and open, so no compact set contains
it. By the compact bound for
[$k_1$-spaces](compact-bounds-strategic-k1.md) or
[pseudoradial spaces](compact-bounds-strategic-pseudoradial.md),
for each $n$ some open cover of $X$ has no finite subfamily covering
$B_n$.

The [escaping selection lemma](strategic-k-menger-escaping-selection.md)
gives points $x_n\in B_n$ eventually outside each compact set.
Every neighbourhood of $p$ contains a member of the local $\pi$-base,
so $p$ is a cluster point of $(x_n)$. In the pseudoradial case, a
[subsequence converges](pseudoradial-cluster-subsequence.md). Its
range together with its limit is compact, a contradiction.

In the $k_1$ case, for each compact $K$ only finitely many of the
closures $\overline{\{x_n\}}$ meet $K$. Indeed, those terms $x_n$
lie in the intersection of all open sets containing $K$, which is
compact since any finite union of open sets covering $K$ also covers
the intersection. Taking $K=\{p\}$, choose $m$ so that
$D=\bigcup_{n\ge m}\overline{\{x_n\}}$ misses $p$. The trace of $D$
on each compact set is relatively closed, so $D$ is closed. This is
impossible since $D$ contains a tail of the sequence. $\blacksquare$
