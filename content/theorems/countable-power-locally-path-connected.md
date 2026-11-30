---
name: A countable power is locally path connected iff the space is locally path connected and path connected
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-path-connected, arg1.locally-path-connected]
  - [~result.locally-path-connected, arg1.path-connected]
  - [~arg1.locally-path-connected, ~arg1.path-connected, result.locally-path-connected]
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_pi_nat_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

$X^{\mathbb{N}}$ is [locally path connected](../properties/locally-path-connected.md)
if and only if $X$ is locally path connected and
[path connected](../properties/path-connected.md).

## Proof

If $X$ is empty, then so is $X^{\mathbb{N}}$, and both sides hold. Suppose that $X$
is nonempty, and write $\pi_n : X^{\mathbb{N}} \to X$ for the projections. Every
neighbourhood of a point $a$ contains a basic open set
$B = U_0 \times \dots \times U_m \times X \times X \times \cdots$ containing $a$,
which restricts only the coordinates up to some $m$.

*If $X$ is locally path connected and path connected.* Let $N$ be a neighbourhood
of $a$, and $B \subseteq N$ as above. Choose path connected neighbourhoods
$M_n \subseteq U_n$ of $a_n$ for $n \le m$. The set
$M = M_0 \times \dots \times M_m \times X \times X \times \cdots$ is a neighbourhood
of $a$ (it contains the open set obtained by replacing each $M_n$ by its interior)
and lies in $N$. It is path connected: given two of its points, paths between their
coordinates, in $M_n$ for $n \le m$ and in $X$ for $n > m$, form a path in $M$,
continuous since each coordinate is.

*If $X^{\mathbb{N}}$ is locally path connected.* Let $N$ be a neighbourhood of
$x \in X$, and let $a$ be the constant sequence with value $x$. The neighbourhood
$\pi_0^{-1}(N)$ of $a$ contains a path connected neighbourhood $M$ of $a$, and $M$
contains a basic open set $B \ni a$ as above. The image $\pi_0(M)$ is path
connected, since the image of a path is a path; it contains $U_0$, so it is a
neighbourhood of $x$; and it lies in $N$. So $X$ is locally path connected.
Moreover $\pi_{m+1}(M) \supseteq \pi_{m+1}(B) = X$, so $X = \pi_{m+1}(M)$ is path
connected. $\blacksquare$
