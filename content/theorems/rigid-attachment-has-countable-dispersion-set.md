---
name: "Rigid attachments of spaces with a countable dispersion set"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.has-countable-dispersion-set
  - result.has-countable-dispersion-set
status: lean
lean: TopologyByExample.RigidAttachmentOp.hasCountableDispersionSet_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md), so has $\mathcal R(K)$.

## Proof

Let $D_K$ be a countable dispersion set of $K$. The
[rigid dendrite has a countable dispersion set](../spaces/rigid-dendrite/has-countable-dispersion-set.md),
and $T_n$ is homeomorphic to a subspace of it, so $T_n$ has a countable
dispersion set $D_n$. The set

$$D = (D_K \times \{0\}) \cup \{(d_n, 0) : n \in \mathbb N\} \cup \bigcup_n \{d_n\} \times D_n$$

is countable. Put $P_n = \{d_n\} \times (T_n \setminus \{0\})$. It is open in
$\mathcal R(K)$, and its closure adds only the point $(d_n, 0)$, which lies in
$D$.

Let $C$ be a connected subset of $\mathcal R(K) \setminus D$. If $C$ meets $P_n$,
then $C \cap P_n$ is non-empty and clopen in $C$, so $C \subseteq P_n$. Thus $C$
is a connected subset of a copy of $T_n \setminus D_n$, and has at most one
point. If $C$ meets no $P_n$, then it lies in $K \times \{0\}$ and misses
$D_K \times \{0\}$, so again it has at most one point. $\blacksquare$
