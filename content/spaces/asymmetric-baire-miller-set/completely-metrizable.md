---
value: false
status: lean
lean: TopologyByExample.AsymmetricBaireMillerSet.not_isCompletelyMetrizableSpace
lean_proof: TopologyByExample.AsymmetricBaireMillerSet.not_isCompletelyMetrizableSpace required_pos_ch
---
## Proof

Suppose that $M$ is completely metrizable. It is dense in the compact metrizable space $K$, since
it contains $D$. Because
[a dense completely metrizable subspace of a Hausdorff space is a $G_\delta$ set](../../theorems/dense-completely-metrizable-gdelta.md),
$M$ is a $G_\delta$ subset of $K$.

The points of $K$ with second coordinate in $(-1, 1)$ form the set $C \times (-1, 1)$, which is
open in $K$. So $G = M \cap (C \times (-1, 1))$ is a dense $G_\delta$ subset of $C \times (-1, 1)$:
write $G = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ dense and open in $C \times (-1, 1)$. Fix
a countable base $(I_k)_{k \in \mathbb{N}}$ of nonempty open intervals of $(-1, 1)$, and let
$\pi \colon C \times (-1, 1) \to C$ be the projection. For all $n$ and $k$, the set
$\pi(U_n \cap (C \times I_k))$ is open in $C$, because projections are open maps, and dense in $C$,
because $U_n$ meets $O \times I_k$ for every nonempty open $O \subseteq C$. By the Baire category
theorem in the compact Hausdorff space $C$, some $x \in C$ lies in all these sets. Then each
section $\{y : (x, y) \in U_n\}$ is open in $(-1, 1)$ and meets every $I_k$, so it is dense, and
$G_x = \{y \in (-1, 1) : (x, y) \in G\}$ is the intersection of countably many dense open subsets of
$(-1, 1)$. The set $G_x$ is uncountable. Otherwise the sets $(-1, 1) \setminus \{t\}$ for
$t \in G_x$, which are dense and open because $(-1, 1)$ has no isolated points, would be countably
many further dense open subsets of $(-1, 1)$, and the intersection of all of them with the sections
of the $U_n$ would be empty, contradicting the Baire category theorem in $(-1, 1)$.

On the other hand, the segment $\{x\} \times [-1, 1]$ is connected and compact, and it is a proper
subset of $K$, so it lies in a single composant of $K$. Since
[$M$ meets every composant of $K$ in a countable set](biconnected.md), $G_x$ is countable, a
contradiction. $\blacksquare$
