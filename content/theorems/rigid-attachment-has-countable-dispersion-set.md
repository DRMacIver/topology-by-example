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

Let $D_K$ be a countable dispersion set of $K$ and $D_n$ one of the branch $T_n$ (a subcontinuum of a dendrite with a countable dispersion set). The set $D = (D_K \times \{0\}) \cup \{(d_n, 0) : n\} \cup \bigcup_n \{d_n\} \times D_n$ is countable. Let $P_n$ be the set of points of $\{d_n\} \times T_n$ other than $(d_n, 0)$: it is open in $\mathcal R(K)$, and its closure adds only $(d_n, 0) \in D$. So a connected subset $C$ of $\mathcal R(K) \setminus D$ that meets $P_n$ lies in $P_n$, hence is a connected subset of $T_n \setminus D_n$, and has at most one point. If $C$ meets no $P_n$ it lies in the copy of $K$ and avoids $D_K$, so again it has at most one point. $\blacksquare$
