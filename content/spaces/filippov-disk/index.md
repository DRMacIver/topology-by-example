---
name: Filippov’s blown-up disk
aliases: []
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.FilippovDisk.nonempty required_pos_ch
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.FilippovDisk.nontrivial required_pos_ch
lean:
  type: TopologyByExample.FilippovDisk required_pos_ch
  module: TopologyByExample.Spaces.FilippovDisk
forms:
  subject: Filippov’s blown-up disk
references:
- source: encyclopedia-general-topology
  locator: Article b-11, p. 72
  note: describes Filippov’s 1969 construction replacing points of a Luzin set with circles under CH
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $D = \{z \in \mathbb{C} : |z| < 1\}$ be
the open unit disk, $\overline{D} = \{z \in \mathbb{C} : |z| \le 1\}$ the closed unit disk, and
$S^1 = \{u \in \mathbb{C} : |u| = 1\}$ the unit circle, each with the Euclidean subspace topology
from $\mathbb{C}$. A subset $L \subseteq D$ is a *Luzin set* if $L$ is uncountable and $L \cap M$
is countable for every meagre subset $M \subseteq D$. Because $D$ is a nonempty perfect
second-countable Baire space, the continuum hypothesis yields a Luzin set $L \subseteq D$:
enumerate all closed nowhere dense subsets of $D$ as $(N_\alpha)_{\alpha < \omega_1}$ and choose
recursively distinct points $p_\alpha \in D \setminus \bigcup_{\beta \le \alpha} N_\beta$.

**Filippov’s blown-up disk** is the subspace
$$
F(L) = \bigl\{(q, \omega) \in \overline{D} \times (S^1)^L :
  (\forall p \in L)\; |q - p|\, \omega(p) = q - p\bigr\}
$$
equipped with the subspace topology inherited from the product $\overline{D} \times (S^1)^L$. Write
$\pi : F(L) \to \overline{D}$ for the projection $\pi(q, \omega) = q$.

For $q \in \overline{D} \setminus L$, the defining equation determines $\omega(p) = (q - p)/|q - p|$
uniquely for every $p \in L$, so $\pi^{-1}(\{q\})$ is a singleton. For $p \in L$, the equation
fixes $\omega(p') = (p - p')/|p - p'|$ for every $p' \in L \setminus \{p\}$ while leaving
$\omega(p) \in S^1$ arbitrary, so $\pi^{-1}(\{p\})$ is homeomorphic to $S^1$. For $p \in L$, an
open subset $A \subseteq S^1$, and $r > 0$, the *open sector neighbourhood*
$$
U(p, A, r) = \{(q, \omega) \in F(L) : |q - p| < r \text{ and } \omega(p) \in A\}
$$
is open in $F(L)$; together with the preimages $\pi^{-1}(B(q, r) \cap \overline{D})$ for
$q \in \overline{D} \setminus L$ and $r > 0$, these sets form a base for the topology on $F(L)$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), Filippov’s blown-up disk is
[compact](compact.md), [Hausdorff](t2.md), [perfectly normal](perfectly-normal.md),
[connected](connected.md), and [locally path connected](locally-path-connected.md), yet
[not metrizable](metrizable.md).

Because it is compact, it is paracompact (by
[compact spaces are paracompact](../../theorems/compact-implies-paracompact.md)). Because it is
connected, Hausdorff, and locally path connected, it is path connected (by
[connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md)),
injectively path connected (by
[Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md)),
and locally injectively path connected (by
[Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)).
Being perfectly normal, it is countably paracompact (by
[perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md))
and hence countably metacompact (by
[countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)).
