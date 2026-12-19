---
name: An open set with finite subcovers from the $k$-Menger game
kind: general
concerns:
  properties: [countable-pi-character, strategically-k-menger, k1-space, pseudoradial]
status: lean
lean: TopologyByExample.CoverGames.exists_open_relative_of_pi
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
with [countable $\pi$-character](../properties/countable-pi-character.md).
Assume $X$ is a [$k_1$-space](../properties/k1-space.md) or
[pseudoradial](../properties/pseudoradial.md).
Every nonempty open set $U$ contains a nonempty open set $V$ such that
every open cover of $X$ has a finite subfamily covering $V$.

## Proof

Fix $p\in U$. Take a countable local $\pi$-base at $p$, retaining
only members contained in $U$. This is still a local $\pi$-base.
List it as $(B_n)$ with each member repeated infinitely often.
If no $B_n$ works, the [escaping selection lemma](strategic-k-menger-escaping-selection.md)
gives $x_n\in B_n$ eventually outside each compact subset of $X$.
Every neighbourhood of $p$ contains infinitely many terms of this sequence.

The saturation of a compact set $K$ is compact, since any open union
covering $K$ covers its saturation. Thus only finitely many
$\overline{\{x_n\}}$ can meet $K$, since then $x_n$ belongs to its
saturation. Taking $K=\{p\}$, choose $m$ so that
$D=\bigcup_{n\ge m}\overline{\{x_n\}}$ misses $p$.

In a $k_1$-space, $D$ is closed as it meets every compact set in a
relatively closed set. In a pseudoradial space, if $D$ were not closed
there would be a transfinite sequence in it converging outside it.
It eventually avoids every finite union of the indicated closures.
Taking thresholds for the successive initial finite unions gives a
countable cofinal set of indices, since any index above them all would
have its term outside $D$. Thus an ordinary sequence in $D$ converges
outside it. Its range together with its limit is compact, contradicting
relative closedness there. In either case $D$ is closed, yet it contains
a tail of the sequence and misses its cluster point $p$. $\blacksquare$
