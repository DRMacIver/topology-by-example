---
value: true
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.baireSpace
---
Let $D_0, D_1, \dots$ be dense open subsets of $M \times \mathbb{N}^{\mathbb{N}}$,
and let $W$ be a nonempty open set. We show that $W$ meets $\bigcap_n D_n$.

The set $W$ contains a basic open set $U \times O$ with $U$ open in $M$ and $O$
open in $\mathbb{N}^{\mathbb{N}}$, both nonempty. The irrationals are dense in
$M$ (a nonempty open set of $M$ contains an irrational point, or an interval
around a rational point), so $U$ contains an irrational $x$, and $\{x\}$ is open.

For each $n$ let $D'_n = \{g : (x, g) \in D_n\}$. It is open, as the preimage
of $D_n$ under the continuous map $g \mapsto (x, g)$. It is dense: for a
nonempty open $O' \subseteq \mathbb{N}^{\mathbb{N}}$, the set $\{x\} \times O'$
is nonempty and open, so it meets $D_n$ in some $(x, g)$, and then
$g \in O' \cap D'_n$. The space $\mathbb{N}^{\mathbb{N}}$ is completely
metrizable, hence a Baire space (by
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md)),
so $\bigcap_n D'_n$ is dense and meets $O$ in some $g$. Then
$(x, g) \in (U \times O) \cap \bigcap_n D_n \subseteq W \cap \bigcap_n D_n$.
$\blacksquare$

The space is nonempty, so it is of second category, since
[nonempty Baire spaces are of second category](../../theorems/baire-nonempty-implies-second-category.md).
