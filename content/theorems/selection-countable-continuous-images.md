---
name: Menger and Rothberger selection on countable unions of continuous images
kind: general
concerns:
  properties: [menger, rothberger]
status: lean
lean: TopologyByExample.CoverGames.point_selection_of_iUnion_range
---
## Statement

Let $I$ be nonempty and countable, and let $f_i\colon X_i\to Y$ be
continuous for $i\in I$, with $Y=\bigcup_{i\in I} f_i(X_i)$.
If every $X_i$ is [Menger](../properties/menger.md), so is $Y$.
The same holds for the [Rothberger property](../properties/rothberger.md).

## Proof

Given a sequence of nonempty open covers of $Y$, partition its indices
into infinite sets $B_i$ for $i\in I$. Pull the covers indexed by $B_i$
back to $X_i$ along $f_i$. Select finitely many sets from each resulting
cover, or one in the Rothberger case, to cover $X_i$.

For each selected set choose one member of the corresponding original
cover with that inverse image. These choices cover $f_i(X_i)$. Since
each index belongs to just one $B_i$, the choices together satisfy the
same size restriction and cover $Y$. $\blacksquare$
