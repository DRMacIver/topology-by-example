---
name: Compact-open group operations in private extensions
kind: transfer
operator: private-extension
clauses:
  - [~arg1.compact-open-homeo-group, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.PrivateExtension.compactOpen
lean_proof: "fun _ ↦ TopologyByExample.PrivateExtension.compactOpen"
---
## Statement

If $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
so does its [private extension](../operators/private-extension.md) $P$.

## Proof

Every homeomorphism of $P$ preserves the original copy of $X$ because
it consists of the nonisolated points. Restriction to $X$ is continuous
on homeomorphism groups, being precomposition with the inclusion
followed by postcomposition with the projection $\pi:P\to X$.

A family $f_t$ of homeomorphisms of $P$ is continuous provided that
its restrictions to $X$ vary continuously and that $f_t(a)$ is
locally constant in $t$ for each leaf $a$. To see this, fix a parameter
$t$ and a compact-open condition $f_t(K)\subseteq U$. Let
$B=X\cap f_t^{-1}(U)$. The set $F=K\setminus\pi^{-1}(B)$ is compact
and consists of isolated leaves, so it is finite and open. Consequently
$\pi(K\setminus F)$ is compact. For nearby $s$ the maps $f_s$ agree
with $f_t$ on $F$ and carry $\pi(K\setminus F)$ into $U$. The latter
implies $K\setminus F\subseteq f_s^{-1}(U)$ since an open set containing
a point of $X$ contains both its leaves.

Apply this test to multiplication and inversion. Restriction commutes
with both operations. Evaluation at a leaf is locally constant since
its image is isolated. Thus a composite is locally constant there
by fixing first the intermediate leaf and then its image. To keep
$f^{-1}(a)$ fixed as $f$ varies, require the image of that leaf to
remain $a$. $\blacksquare$
