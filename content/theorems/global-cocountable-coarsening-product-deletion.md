---
name: Deleting countably many points from a product of connected spaces
kind: general
concerns:
  properties: [connected, completely-regular, t1, countable]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.isPreconnected_of_countable_compl_prod
---
## Statement

If $X$ and $Y$ are nontrivial connected Tychonoff spaces
and $D\subseteq X\times Y$ is countable, then
$(X\times Y)\setminus D$ is connected.

## Proof

In either factor each nonempty open set is uncountable.
Indeed, choose a point $p$ in the open set, and shrink the set
if necessary to omit a second point. Complete regularity gives
a continuous function into $[0,1]$ equal to one at $p$ and
zero off the smaller open set. Connectedness forces all values
in $(0,1]$ to occur there.

Choose $a\in X$ outside the first projection of $D$ and put
$T=Y\setminus\pi_2(D)$. The set
$$ (\{a\}\times Y)\cup(X\times T) $$
is connected, since each $X\times\{t\}$ for $t\in T$ meets
the vertical copy of $Y$. It misses $D$ and is dense in the
whole product because $T$ is dense in $Y$. The complement of
$D$ is therefore connected. $\blacksquare$
