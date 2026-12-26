---
name: Bardyla–Osipov space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BardylaOsipov.Space Cardinal.aleph0
  module: TopologyByExample.Spaces.BardylaOsipov
forms:
  subject: the Bardyla–Osipov space
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 3 and its proof", note: 'The case $\kappa=\aleph_0$, using finite lists to join the points.'}
---
## Definition

The **Bardyla–Osipov space** $B$ consists of certain maximal families of closed sets in a space of finite lists. We define first the space from which the entries are drawn, then the topology on lists, and finally the families and their topology.

*The deleted plank.* Let $\omega_2$ and $\omega_3$ be the least [ordinals](../../glossary/ordinal-and-cofinality.md) of cardinality $\aleph_2$ and $\aleph_3$ respectively. Give each closed ordinal interval its [order topology](../../glossary/order-topology.md) and put
$$
 P=([0,\omega_2]\times[0,\omega_3])\setminus\{(\omega_2,\omega_3)\}
$$
with the subspace topology from the product. Its top edge $T=[0,\omega_2)\times\{\omega_3\}$ and its right edge $K=\{\omega_2\}\times[0,\omega_3)$ are disjoint closed sets.

*The chain.* Take a copy of $P$ for each integer $n$. For every $k\in\mathbb Z$ identify corresponding points of $T$ at levels $2k$ and $2k+1$, and corresponding points of $K$ at levels $2k-1$ and $2k$. Write $[n,p]$ for the class of $p$ in level $n$. Adjoin two distinct points $a$ and $b$ to obtain the [Jones chain](../../glossary/jones-chain.md) $J$. A subset $U$ of $J$ is open if $\{p:[n,p]\in U\}$ is open in $P$ for every $n$ and the following conditions hold.

- If $a\in U$, then $U$ contains all levels with sufficiently small index.
- If $b\in U$, then $U$ contains all levels with sufficiently large index.

These conditions are preserved by arbitrary unions and by finite intersections, since finitely many tails in either direction contain a common tail in that direction.

*Finite lists.* Let $H$ consist of all finite lists of elements of $J\setminus\{a,b\}$, including the empty list $\varepsilon$. Write $xw$ for the list beginning with $x$ and followed by $w$. Each list $w$ determines a map $\phi_w:J\to H$ by
$$
 \phi_w(a)=w,\qquad \phi_w(b)=\varepsilon,\qquad
 \phi_w(x)=xw\quad(x\ne a,b).
$$
A set $U\subseteq H$ is open precisely when $\phi_w^{-1}(U)$ is open in $J$ for every $w$. This gives a topology since inverse images preserve unions and intersections.

*The Wallman extension.* A family of closed subsets of $H$ is *centred* if each finite subfamily has nonempty intersection. The points of $B$ are those maximal centred families $p$ of closed subsets of $H$ which contain the closure of some countable subset of $H$. For $U$ open in $H$ put
$$
 \langle U\rangle=\{p\in B:\text{some }F\in p\text{ satisfies }F\subseteq U\}.
$$
These sets form a base for the topology on $B$. Indeed, each maximal centred family contains $H$ and is closed under finite intersections, since adjoining such an intersection preserves centredness. Thus $\langle H\rangle=B$ and $\langle U\rangle\cap\langle V\rangle=\langle U\cap V\rangle$.

## Description

This is an [infinite](finite.md) [regular](regular.md) [T₁](t1.md) space in which [countable sets have compact closure](omega-bounded.md), so it is [countably compact](../../theorems/omega-bounded-implies-countably-compact.md). Yet [every continuous real-valued function is constant](strongly-connected.md). In fact [every continuous map into a T₁ space in which singletons are countable intersections of open sets is constant](results/constant-maps.md).
