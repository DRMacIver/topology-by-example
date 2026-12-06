---
name: Khalimsky sequence interval
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KhalimskySequenceInterval
  module: TopologyByExample.Spaces.KhalimskySequenceInterval
forms:
  subject: the Khalimsky sequence interval
---
## Definition

Let $I = [0, 1]$ with the Euclidean topology, let $\Sigma$ be the set of all convergent sequences
$\sigma = (\sigma_n)_{n \in \mathbb{N}}$ in $I$ together with their limits $\lim \sigma \in I$, and
let $M = \Sigma \times (\mathbb{N} \cup \{\infty\})$. Define $e : M \to I$ by
$e(\sigma, n) = \sigma_n$ for $n \in \mathbb{N}$ and $e(\sigma, \infty) = \lim \sigma$.

The **Khalimsky sequence interval** is the disjoint union
$$X = \{\mathrm{top}(t) : t \in I\} \;\sqcup\; \{\mathrm{seq}(m) : m \in M\} \;\sqcup\; \{\mathrm{line}(m, k) : m \in M,\; k \in \mathbb{Z}\},$$
with the topology in which a subset $U \subseteq X$ is open if and only if:

1. for every $m \in M$ and $k \in \mathbb{Z}$, if $\mathrm{line}(m, 2k + 1) \in U$, then
   $\mathrm{line}(m, 2k) \in U$ and $\mathrm{line}(m, 2k + 2) \in U$;
2. for every $t \in I$, if $\mathrm{top}(t) \in U$, then for every $m \in M$ with $e(m) = t$ there
   exists $K \in \mathbb{N}$ such that $\mathrm{line}(m, k) \in U$ for all $k \ge 2K$;
3. for every $m \in M$, if $\mathrm{seq}(m) \in U$, then there exists $K \in \mathbb{N}$ such that
   $\mathrm{line}(m, k) \in U$ for all $k \le -2K$; and
4. for every $\sigma \in \Sigma$, if $\mathrm{seq}(\sigma, \infty) \in U$, then there exists
   $N \in \mathbb{N}$ such that $\mathrm{seq}(\sigma, n) \in U$ for all $n \ge N$.

This family is a topology on $X$: the whole space $X$ satisfies all four conditions with
$K = N = 0$; the intersection of two open sets satisfies (1) immediately and satisfies (2), (3) and
(4) by taking the maximum of the respective bounds; and an arbitrary union of open sets satisfies
each condition using a witness from a member containing the given point.

We write $\pi : X \to I$ for the projection given by $\pi(\mathrm{top}(t)) = t$,
$\pi(\mathrm{seq}(m)) = e(m)$ and $\pi(\mathrm{line}(m, k)) = e(m)$. For any Euclidean open set
$W \subseteq I$, the preimage $\pi^{-1}(W)$ satisfies (1), (2) and (3) with $K = 0$ because $\pi$
is constant on $\{\mathrm{seq}(m)\} \cup \{\mathrm{line}(m, k) : k \in \mathbb{Z}\}$ and matches
$\mathrm{top}(e(m))$, and satisfies (4) because $\sigma_n \to \lim \sigma$ in $I$. Hence $\pi$ is
continuous.

## Description

The Khalimsky sequence interval is [connected](connected.md), [scattered](scattered.md) and
[paracompact](paracompact.md), yet [not strongly connected](strongly-connected.md). Since
[scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀; since
[scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)
and $X$ is connected with more than one point, it is not T₁. Since
[paracompact spaces are countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md)
and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md),
it is countably metacompact. Since
[normal paracompact connected scattered spaces are strongly connected](../../theorems/normal-paracompact-connected-scattered-implies-strongly-connected.md)
and [compact connected scattered spaces are strongly connected](../../theorems/compact-connected-scattered-implies-strongly-connected.md),
it is neither normal nor compact.
