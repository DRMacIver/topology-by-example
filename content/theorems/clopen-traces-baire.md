---
name: 'The Baire property for clopen refinements of everywhere uncountable Luzin sets'
kind: general
concerns:
  properties: [baire, zero-dimensional, extremally-disconnected]
status: lean
lean: TopologyByExample.BooleanLuzin.luzin_refinement
---
## Statement

Let $S$ be a Luzin set in a regular space $A$. Thus $S$ is
uncountable and meets every meagre subset of $A$ countably. Suppose
every nonempty open subset of $A$ meets $S$ uncountably. Choose
ultrafilters over $S$ as in [the clopen trace construction](clopen-traces-open-sets.md).

The resulting space $X$ is [Baire](../properties/baire.md).
Every nonempty open set is uncountable and every nowhere dense
subset is countable.

## Proof

Write $e:X\to A$ for the continuous injection retaining the
coordinates. A nonempty basic set $U^*$ contains $S\cap U$, which is
uncountable since $U$ is nonempty.

Let $D\subseteq X$ be nowhere dense. If
$W=\operatorname{int}\overline{e(D)}$ is nonempty, then $e^{-1}(W)$
is nonempty and open. This set lies in $\overline D$. Indeed, for a
point $x\in e^{-1}(W)$ and a basic neighbourhood $U^*$ of $x$,
the point $e(x)$ lies in $\overline U$. Thus $U\cap W$ is a
nonempty ordinary open set meeting $e(D)$, so $U^*$ meets $D$.

This contradicts the choice of $D$. Hence $e(D)$ is nowhere dense
in $A$ and is countable by the Luzin property. Injectivity gives
countability of $D$. A countable union of such sets cannot contain
a nonempty open set. $\blacksquare$
