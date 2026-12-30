---
name: A discrete continuum with disjoint closures on small subsets
kind: general
concerns:
  properties: [countably-compact, countable-spread, countable-tightness]
status: lean
lean: TopologyByExample.ExtremalTree.discrete_family
---
## Statement

Suppose a sequence $(x_n)$ lies in a [countably compact](../properties/countably-compact.md)
subset $K$ of a space $X$. Assume that its sets of terms on disjoint sets
of indices have disjoint closures in $X$. There are points
$$
p_s\in K\cap\overline{\{x_n:n\in\mathbb N\}},\qquad s\subseteq\mathbb N,
$$
and open sets $V_s$ in $X$ such that $p_t\in V_s$ if and only if
$s=t$. Moreover, whenever $A$ and $B$ are disjoint families of subsets
of $\mathbb N$ with $|A\cup B|<\mathfrak p$, the sets $p[A]$ and $p[B]$
have disjoint closures in $X$. Here $\mathfrak p$ denotes the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md).

## Proof

Identify each $s\subseteq\mathbb N$ with its characteristic function.
Reindex the sequence by finite binary words, writing $x_w$ for the
term with index $w$. For each $s$ take a cluster point $p_s\in K$ of
the sequence $(x_{s|n})_n$ indexed by successive prefixes of $s$.

Colour the words red or blue. If all sufficiently long prefixes of
$s$ are red, then $p_s$ lies in the closure of the set of red terms.
The analogous closure for blue is disjoint from it. To isolate $p_s$,
colour exactly the prefixes of $s$ red. For $t\ne s$ the prefixes of
$t$ are eventually blue. Take $V_s$ to be the complement of the closure
of the blue terms.

For the last assertion, $A\cup B$ is a
[$Q$-set by its size](q-sets-below-pseudointersection.md).
[Colour the finite words](q-sets-and-finite-prefixes.md)
so the prefixes of each member of $A$ are eventually red, and those
of each member of $B$ eventually blue. The corresponding disjoint
closed sets contain $p[A]$ and $p[B]$ respectively. $\blacksquare$
