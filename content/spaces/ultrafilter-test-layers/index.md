---
name: Ultrafilter space of matching tests with lower layers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TestLayerColumns.Space
  module: TopologyByExample.Spaces.TestLayerColumns
forms:
  subject: the ultrafilter space of matching tests with lower layers
---
## Definition

Give $I=\{0,1\}^{\mathbb N}$ the lexicographic order with $0<1$ and fix
a well-order $\prec$ on $I$. Write $D=\mathbb N^I$ for the set of
colourings. A *matching test* is a set $t\subseteq I\times D$ satisfying
two requirements.

* On the labels $L(t)=\{i:\exists c,\ (i,c)\in t\}$, the order $\prec$
  agrees with the lexicographic order or its reverse.
* If $(i,c),(j,c)\in t$, then $c(i)=c(j)$.

Write $T$ for the set of matching tests. Take as the upper layer
$Q=\beta T$, the space of [ultrafilters](../../glossary/filter-and-ultrafilter.md)
on $T$ with clopen basis $\widehat A=\{q:A\in q\}$ for $A\subseteq T$.
For each label $i$ and colouring $c$ put
$$
A_{i,c}=\widehat{\{t\in T:(i,c)\in t\}},\qquad
K_i=\bigcap_{c\in D} A_{i,c}.
$$
Each $K_i$ contains the principal ultrafilter at the whole row
$\{i\}\times D$.

Take a separate copy $B_i$ of each $K_i$, and let $B$ be the
topological sum of these copies. Let $p:B\to Q$ map each copy to its
original. On the disjoint union $X=Q\sqcup B$ take as open sets all
$U$ for which $U\cap Q$ and $U\cap B$ are open in their respective
layers and $p(U\cap B)\subseteq U\cap Q$. The upper layer $Q$ is open.
The lower layer $B$ is closed and inherits its original topology, since
any open subset of $B$ becomes open in $X$ on adjoining $Q$.

## Description

The upper layer is compact and dense, so $X$ is
[weakly Lindelöf](weakly-lindelof.md). The space is
[extremally disconnected](extremally-disconnected.md),
[sober](sober.md) and [coherent](coherent.md) and has a
[basis of compact open sets](compact-open-basis.md).

Each lower copy can be covered by finitely many members of an open
cover. For a [countable cover](countably-metacompact.md), a single
colouring records how far through the cover one must go for each copy.
This gives countable metacompactness. The space is also
[meta-Lindelöf](meta-lindelof.md) but
[neither submetacompact](submetacompact.md)
[nor countably paracompact](countably-paracompact.md).
