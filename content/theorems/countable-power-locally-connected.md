---
name: A countable power is locally connected iff the space is locally connected and connected
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-connected, arg1.locally-connected]
  - [~result.locally-connected, arg1.connected]
  - [~arg1.locally-connected, ~arg1.connected, result.locally-connected]
status: lean
lean: TopologyByExample.locallyConnectedSpace_pi_nat_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩"
references:
  - {source: willard, locator: "27.13", note: "the corresponding criterion for arbitrary products"}
---
## Statement

$X^{\mathbb{N}}$ is [locally connected](../properties/locally-connected.md) if and
only if $X$ is locally connected and [connected](../properties/connected.md).

## Proof

If $X$ is empty, then so is $X^{\mathbb{N}}$, and both sides hold. Suppose that $X$
is nonempty, and write $\pi_n : X^{\mathbb{N}} \to X$ for the projections. Every
neighbourhood of a point $a$ contains a basic open set
$B = U_0 \times \dots \times U_m \times X \times X \times \cdots$ containing $a$,
which restricts only the coordinates up to some $m$.

*If $X$ is locally connected and connected.* Let $N$ be a neighbourhood of $a$, and
$B \subseteq N$ as above. Choose open connected sets $V_n$ with
$a_n \in V_n \subseteq U_n$ for $n \le m$. The set
$V = V_0 \times \dots \times V_m \times X \times X \times \cdots$ is open, contains
$a$ and lies in $N$. It is homeomorphic to $V_0 \times \dots \times V_m \times X^{\mathbb{N}}$,
which is connected by the theorems that
[a countable power is connected iff the space is](countable-power-connected.md) and
that [a product of two nonempty spaces is connected iff both factors are](product-connected.md).

*If $X^{\mathbb{N}}$ is locally connected.* We use the form of local connectedness
by neighbourhood bases of connected sets. Let $N$ be a neighbourhood of $x \in X$,
and let $a$ be the constant sequence with value $x$. The neighbourhood
$\pi_0^{-1}(N)$ of $a$ contains an open connected set $W \ni a$, and $W$ contains a
basic open set $B \ni a$ as above. The image $\pi_0(W)$ is connected, contains
$U_0$, so it is a neighbourhood of $x$, and lies in $N$. So $X$ is locally
connected. Moreover $\pi_{m+1}(W) \supseteq \pi_{m+1}(B) = X$, so $X = \pi_{m+1}(W)$
is a continuous image of the connected set $W$, and $X$ is connected.
$\blacksquare$
