---
name: Compact neighbourhoods from $k$-covers and countable $\pi$-character in $k_1$ spaces
kind: implication
hypotheses: [countable-pi-character, ~empty-space-property, strategically-k-menger, k-rothberger, k1-space]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.not_nowhere_of_kOne
---
## Statement

Let $X$ be nonempty and a [$k_1$-space](../properties/k1-space.md).
Suppose $X$ has [countable $\pi$-character](../properties/countable-pi-character.md)
and is both [strategically $k$-Menger](../properties/strategically-k-menger.md)
and [$k$-Rothberger](../properties/k-rothberger.md).
Then $X$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose no point has a compact neighbourhood. By the
[compact bound for $k$-covers](compact-bounds-k1.md),
for every nonempty open $B$ some open cover of $X$ has no finite
subfamily covering $B$. Otherwise $B$ would be contained in a compact
set, giving each of its points a compact neighbourhood.

Fix $p\in X$ and enumerate a countable local $\pi$-base at $p$ as
$(B_n)$ with each member repeated infinitely often. By the
[selection lemma](strategic-k-menger-escaping-selection.md),
choose $x_n\in B_n$ eventually outside each compact set. Every
neighbourhood of $p$ contains some member of the local $\pi$-base,
so $p$ is a cluster point of the sequence.

The saturation of $\{p\}$ is compact, so beyond some index $m$
no $\overline{\{x_n\}}$ contains $p$. Put
$D=\bigcup_{n\ge m}\overline{\{x_n\}}$.
For each compact $K$, only finitely many terms lie in its compact
saturation. Only their closures can meet $K$. Thus $D\cap K$ is
closed in $K$, and the $k_1$ property makes $D$ closed in $X$.
It contains a tail of the sequence but misses $p$, a contradiction. $\blacksquare$
