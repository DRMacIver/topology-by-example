---
name: Under CH, a Hurewicz set of reals whose square is Menger but not Hurewicz
kind: general
axioms: [ch]
status: lean
lean: TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz
concerns:
  properties: [menger]
references:
- source: spm-bulletin-18
  locator: Problem 3.4
  note: the question this answers
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There is a set
$S \subseteq \mathbb{R}$ such that $S$ is [Hurewicz](selection-principles.md),
the square $S \times S$ is [Menger](../properties/menger.md), and
$S \times S$ is not Hurewicz.

## Proof

Work in the Cantor group $2^{\mathbb{N}}$ with its Haar measure, and with
tagged points $(i, x) \in \{0, 1\} \times 2^{\mathbb{N}}$. Fix a Menger set
$D$ of infinitely supported sequences whose gap-length functions form an
unbounded subset of $\mathbb{N}^{\mathbb{N}}$.

Under CH, list in order type $\omega_1$ the Borel null sets, the increasing
sequences of rows of open subsets of the square, and the points of $D$. A
transfinite recursion of length $\omega_1$ chooses finitely many tagged points
at each stage, outside the null sets listed so far and almost surely
compatible with all earlier choices. It realises each $d \in D$ as a sum
$a + b$ with $(0, a)$ and $(1, b)$ chosen, keeps every sum of oppositely tagged
chosen points infinitely supported, and for each array of open sets either
rules it out as a cover of the final square or selects one set per row whose
union covers the final square.

Let $X$ be the set of chosen points. It meets every null set in a countable
set, so every continuous image of $X$ in $\mathbb{N}^{\mathbb{N}}$ is bounded,
and $X$ is Hurewicz by the
[continuous-image characterisation](selection-continuous-images.md). The
selections make $X \times X$ Menger. Sending a pair $((0, a), (1, b))$ to the
gap-length function of $a + b$, and every other pair to a constant, is a
continuous map of $X \times X$ into $\mathbb{N}^{\mathbb{N}}$ whose image
contains the unbounded gap-length functions of $D$; so $X \times X$ is not
Hurewicz. Finally, $\{0, 1\} \times 2^{\mathbb{N}}$ embeds in the ternary
Cantor set in $\mathbb{R}$, and its image $S$ of $X$ is homeomorphic to $X$.
$\blacksquare$
