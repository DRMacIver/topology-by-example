---
name: A criterion for star-compactness using disjoint supports
kind: general
concerns: {properties: [star-compact, countable-chain-condition]}
status: lean
lean: TopologyByExample.StarUltrafilters.criterion
---
## Statement

Let $\kappa$ be an uncountable regular cardinal and $X$ a nonempty space.
Associate to each $x\in X$ an ultrafilter $u_x$ on a fixed set $A$.
Call $S\in u_x$ a support for $x$, and call a set small if its size
is at most $\kappa$. Suppose that

1. each point has a small support,
2. every disjoint family of nonempty open sets is small,
3. for every open cover $\mathcal U$ and small $S\subseteq A$, the points
   supported by $S$ lie in the [star](../properties/star-compact.md)
   of the union of finitely many members of $\mathcal U$,
4. whenever $(x_j)_{j<\kappa}$ have pairwise disjoint small supports and
   $p$ is an ultrafilter on $\kappa$ [good for $\kappa$](good-ultrafilter-countable-avoidance.md),
   this family has a limit in $X$ along $p$, that is, a point $x$ such
   that $\{j:x_j\in W\}\in p$ for every neighbourhood $W$ of $x$.

Then $X$ is [star-compact](../properties/star-compact.md).

## Proof

Let $\mathcal U$ be an open cover. Take a maximal disjoint family
of nonempty open sets refining members of $\mathcal U$. Its union is
dense by maximality. Pick a containing cover member for each and list
the resulting subfamily as $(V_i)_{i<\kappa}$, allowing repetitions.
Use a [regular good ultrafilter](regular-good-ultrafilter.md) $p$
on $\kappa$ and its finite lists $H(j)$.

Suppose no finite selection has star covering $X$. At step $j$ let
$S$ be the union of the supports already chosen. It is small. Choose
$x_j$ outside the star of $\bigcup_{i\in H(j)}V_i$ with $S\notin u_{x_j}$.
Such a choice is possible because otherwise adding the finite selection
for $S$ from condition 3 would suffice. Choose a small support and
subtract $S$ from it. The result still belongs to $u_{x_j}$.

The disjoint supports give a limit along $p$. Take a cover member $W$
containing this limit and pick $V_i$ meeting $W$. Both
$\{j:x_j\in W\}$ and $\{j:i\in H(j)\}$ belong to $p$. Any $j$ in
their intersection contradicts the choice of $x_j$. $\blacksquare$
