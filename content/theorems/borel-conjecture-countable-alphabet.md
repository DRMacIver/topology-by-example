---
name: Borel’s conjecture for sequences over a countable alphabet
kind: general
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.SelectionPrinciples.BorelConjecture.countable_of_prefixes
---
## Statement

Assume [Borel’s conjecture](../axioms/borel-conjecture.md).
Let $A$ be countable and $X\subseteq A^{\mathbb N}$. Suppose that for
every sequence of lengths $m_n\in\mathbb N$ there are sequences
$c_n\in A^{\mathbb N}$ such that every $x\in X$ agrees with some $c_n$
on its first $m_n$ terms. Then $X$ is countable.

## Proof

Number the letters of $A$ by distinct natural numbers. Encode $x$ by
the characteristic function of its graph, using a fixed enumeration of
$\mathbb N^2$. This identifies $X$ with a subset of Cantor space.
Map that space homeomorphically onto the usual Cantor set in the line.

Given radii $r_n>0$, uniform continuity on Cantor space gives a finite
number of bits for each $n$ such that agreement on those initial bits
places the two images at distance less than $r_n$. Only finitely many
first coordinates occur in the corresponding pairs. Choose $m_n$ larger
than all of them.

For these lengths take the sequences $c_n$ in the hypothesis. The
balls of radii $r_n$ about their images cover the image of $X$. Thus
this real image has strong measure zero and is countable by Borel’s
conjecture. The encoding is injective, so $X$ is countable.
$\blacksquare$
