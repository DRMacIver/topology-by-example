---
name: 'The space is the ordinal space $\omega_1 + 1$'
status: lean
lean: TopologyByExample.OmegaOnePlusOne.exists_homeomorph_Iic
order: 1
---
## Statement

The space $[0, \omega_1]$ is homeomorphic to the set of ordinals at most $\omega_1$
with its order topology, by the map that fixes every point: each countable ordinal,
and the point $\omega_1$.

## Proof

Write $T$ for the set of ordinals at most $\omega_1$ with its order topology, and
$f : [0, \omega_1] \to T$ for the identity map of the underlying set. The order on
$T$ is a well order with the greatest element $\omega_1$, so every nonempty subset of
$T$ has a least upper bound and a greatest lower bound in $T$. Hence $T$ is compact, by
the theorem that
[closed intervals of a conditionally complete linear order are compact](../../../theorems/conditionally-complete-order-compact-intervals.md),
applied to $T$ as the closed interval $[0, \omega_1]$ of its own order. It is Hausdorff, since
[linearly orderable spaces are Hausdorff](../../../theorems/linearly-orderable-implies-t2.md).

The subspace topology that $T$ induces on $\omega_1$ is the order topology of
$\omega_1$. Indeed, for $\beta < \omega_1$ the traces on $\omega_1$ of the rays
$\{s \in T : s < \beta\}$ and $\{s \in T : s > \beta\}$ are the corresponding rays of
$\omega_1$, the trace of $\{s \in T : s < \omega_1\}$ is $\omega_1$, and the trace of
$\{s \in T : s > \omega_1\}$ is empty; conversely the rays of $\omega_1$ are traces of
rays of $T$. So the inclusion of $\omega_1$ into $T$ is an embedding, and its image is
the complement of the single point $\omega_1$.

It remains to show that $f$ is continuous; a continuous bijection from a compact space
onto a Hausdorff space is a homeomorphism. On the open subset $\omega_1$ of
$[0, \omega_1]$, $f$ is the embedding just described, so $f$ is continuous at every
countable ordinal. At the point $\omega_1$, let $V$ be an open neighbourhood of
$\omega_1$ in $T$. Its complement $T \setminus V$ is closed in the compact space $T$,
hence compact, and it lies in $\omega_1$; as the inclusion is an embedding, it is a
compact subset $K$ of $\omega_1$. Then
$f^{-1}(V) = \{\omega_1\} \cup (\omega_1 \setminus K)$, which is open in
$[0, \omega_1]$. $\blacksquare$

The same argument shows that
[the one-point compactification of any well-ordered space is that order with a greatest element added](../../../theorems/one-point-compactification-well-order.md).
