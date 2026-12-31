---
name: The twisted ray manifold under CH
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ChartDiagonal.nonempty, lean_proof: TopologyByExample.ChartDiagonal.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ChartDiagonal.nontrivial, lean_proof: TopologyByExample.ChartDiagonal.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.ChartDiagonal.Space required_pos_ch
  module: TopologyByExample.Spaces.ChartDiagonal.Dimension
forms:
  subject: the twisted ray manifold
references:
  - {source: rudin-zenor-1976-normal-manifold, locator: "pp. 129–134", note: "a perfectly normal nonmetrizable manifold under the continuum hypothesis"}
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md).
The points of $X$ are triples $(x,y,t)$ of real numbers. Write $p=(x,y)$
and put
$$c(p)=\left(x,\frac{1}{1-\min(y,0)}\right).$$
This map collapses each ray $R_a=\{a\}\times[0,\infty)$ to $(a,1)$.

Enumerate the reals without repetition as $a_i$ for $i<\omega_1$.
Use the [surface charts](../../theorems/ray-surface-charts.md)
on the increasing sets
$$U_i=\{(x,y):y<0\}\cup\bigcup_{j\le i}R_{a_j}.$$
Their heights $z_i$ identify $U_i$ with the open strip
$\mathbb R\times(0,1)$ by $p\mapsto(x,z_i(p))$. Extend each $z_i$ by
$1$ off $U_i$. Require that $c$ and all $z_i$ be continuous and that,
for every countable $D$ on the surface, all sufficiently late rays
with $(a_i,1)\in\overline{c(D)}$ lie in $\overline D$.

Choose [translations](../../theorems/twisted-ray-translations.md)
$g_i:U_i\to\mathbb R$ with continuous differences on overlaps.
Give $X$ the topology in which the sets $U_i\times\mathbb R$ are open
and the maps
$$
(p,t)\longmapsto \bigl(x,z_i(p),t+g_i(p)\bigr)
$$
are homeomorphisms onto $\mathbb R\times(0,1)\times\mathbb R$.
The translations satisfy two further conditions.

* For every $N,\varepsilon>0$, each point of $U_i$ has a neighbourhood
  on which points $(x,u),(x,v)$ with $0\le u\le v$ satisfy
  $$g_i(x,v)-g_i(x,u)\ge N(v-u)-\varepsilon.$$
* Put $c_X(p,t)=c(p)$. For each countable $D\subseteq X$, all
  sufficiently late $i$ with $(a_i,1)\in\overline{c_X(D)}$ satisfy
  $R_{a_i}\times\mathbb R\subseteq\overline D$.

Fix such choices.

## Description

This [perfectly normal](perfectly-normal.md),
[hereditarily separable](hereditarily-separable.md) space is
[locally Euclidean of dimension three](locally-n-euclidean.md).
Its [diagonal is a $G_\delta$](gdelta-diagonal.md), yet
[no countable family of open sets distinguishes all points](results/no-countable-separation.md).
In particular it is [not submetrizable](submetrizable.md).
Its [square fails normality](results/non-normal-square.md).
Every [map from a Lindelöf space](results/lindelof-maps.md) contracts
inside one chart. The manifold is therefore
[weakly contractible](weakly-contractible.md).
The [late ray fibres](results/late-fibres.md) prevent both a
[contraction](contractible.md) and an [H-space multiplication](h-space.md).
The [covering dimension is three](results/dimension.md) and four
zero-dimensional subspaces are necessary and sufficient to cover it.
