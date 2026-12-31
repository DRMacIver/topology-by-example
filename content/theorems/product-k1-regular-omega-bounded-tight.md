---
name: 'Compact coherence with a regular ω-bounded factor and a countably tight factor'
kind: transfer
operator: product
clauses:
  - [~arg1.regular, ~arg1.omega-bounded, ~arg1.k1-space, ~arg2.k1-space, ~arg2.countable-tightness, result.k1-space]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.coherent_tight
lean_proof: >-
  fun _ h _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.coherent_tight h
---
## Statement

The [product](../operators/product.md) of two
[$k_1$-spaces](../properties/k1-space.md) is a $k_1$-space if
one is [regular](../properties/regular.md) and
[$\omega$-bounded](../properties/omega-bounded.md) and the other has
[countable tightness](../properties/countable-tightness.md).

## Proof

Call the factors $X,Y$ in that order. Suppose $A\subseteq X\times Y$
has closed trace on each compact subspace. Each section at a point of
$Y$ is closed in $X$ by the compact tests in $X$.

For $F\subseteq X$ put $P(F)=\pi_Y(A\cap(F\times Y))$.
If $F$ is compact then $P(F)$ is closed. Indeed, for every compact
$L\subseteq Y$, its trace on $L$ is the projection of the relatively
closed trace of $A$ on $F\times L$, hence closed in $L$ by compactness
of $F$. Use the compact tests in $Y$.

Now let $F$ be closed and $y\in\overline{P(F)}$.
Choose countably many points of $P(F)$ with $y$ in their closure
and lift them to $A\cap(F\times Y)$. Their first coordinates have
compact closure $K\subseteq F$. Thus $y\in P(K)\subseteq P(F)$, so
$P(F)$ is closed. Given $(x,y)\notin A$, take a closed neighbourhood
$F$ of $x$ missing the section at $y$. The neighbourhood
$F\times(Y\setminus P(F))$ of $(x,y)$ misses $A$. $\blacksquare$
