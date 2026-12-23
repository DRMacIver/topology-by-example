---
value: true
status: lean
lean: TopologyByExample.PlanarBaireTransfers.planar_baireSpace
---
## Proof

*Category points exist.* Let $U$ be a nonempty open subset of $K$ and let $(W_n)$
be a sequence of dense open subsets of $K$. The root and the union of the
composants of the prepared sets are meagre, so
$U\cap\bigcap_{n}W_n$ without them contains a dense $G_\delta$ subset $G$ of $U$.
The composant relation is the union of countably many closed relations with
nowhere dense sections, and these are nowhere dense in $K\times K$. Splitting
open subsets of $U$ repeatedly into two smaller ones with disjoint closures,
shrinking them into the successive dense open sets that define $G$ and avoiding
at step $n$ the first $n$ relations between distinct pieces, gives a Cantor set
in $G$ whose points lie in pairwise distinct composants. At any stage fewer than
$\mathfrak c$ limits and category points have been chosen, and the composant of each
contains at most one point of this Cantor set. So a point of $G$ remains outside
all of these composants, and $G$ already avoids those of the prepared sets.

*The space is Baire.* Let $(V_n)$ be a sequence of dense open subsets of $M$ and
let $V$ be a nonempty open subset of $M$. We show that $V\cap\bigcap_n V_n$ is
nonempty. Write $V_n=M\cap W_n$ and $V=M\cap O$ with $W_n$ and $O$ open in $K$.
Since $M\supseteq D$ is dense in $K$ and $V_n$ is dense in $M$, each $W_n$ is dense in $K$.
Choose a nonempty set $U\subseteq O$ in the fixed base of $K$. The pair
$(U,(W_n))$ was considered at some stage, whose category point lies in $M$ and in
$U\cap\bigcap_n W_n$. It therefore belongs to $V\cap\bigcap_n V_n$. $\blacksquare$
