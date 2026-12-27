---
name: Compactness from semiregularity and a regular diagonal
kind: implication
hypotheses: [semiregular, feebly-compact, regular-gdelta-diagonal]
conclusion: compact
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.compact_of_semiregular
---
## Statement

A [semiregular](../properties/semiregular.md)
[feebly compact](../properties/feebly-compact.md) space with a
[regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
is [compact](../properties/compact.md).

## Proof

Take decreasing open neighbourhoods $W_n$ of the diagonal whose closures
intersect in the diagonal. Write $W_n(x)=\{y:(x,y)\in W_n\}$. Their
closures intersect in $\{x\}$, so by the
[local base argument](semiregular-feebly-compact-countable-closed-pseudocharacter-imply-first-countable.md)
the sets $W_n(x)$ form a neighbourhood base at $x$.

To prove regularity, let $U$ be a regular open neighbourhood of $x$.
Suppose that for every $n$ some point $z_n$ in the closure of
$W_n(x)$ lies outside $U$. Choose open neighbourhoods $A_n,B_n$ of
$z_n$ with $A_n\times B_n\subseteq W_n$. Choose $y_n\in A_n\cap W_n(x)$.
Since $B_n$ contains a point outside $U$, it meets the complement of
$\overline U$. Thus $W_n(y_n)\setminus\overline U$ is nonempty.

But $y_n\to x$. By the [moving sections argument](regular-diagonal-compact.md)
the sequence of nonempty open sets $W_n(y_n)\setminus\overline U$ has
$x$ as a cluster point, even though $U$ misses all of them. This
contradiction gives a closed neighbourhood of $x$ inside $U$ and
establishes regularity. [McArthur’s theorem](regular-diagonal-compact.md)
now gives compactness. $\blacksquare$
