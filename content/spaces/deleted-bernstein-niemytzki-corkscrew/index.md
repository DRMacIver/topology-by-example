---
name: Deleted Bernstein–Niemytzki corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted
  module: TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
forms:
  subject: the deleted Bernstein–Niemytzki corkscrew
---
## Definition

The **deleted Bernstein–Niemytzki corkscrew** is obtained from the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md) $X$ by removing the lower ideal end $a^-$ and giving the remaining set $Y = X \setminus \{a^-\}$ the subspace topology. Its points are the surviving upper ideal end $a^+$ together with the images $q_n(N)$ ($n \in \mathbb{Z}$) of the copies of the [Niemytzki plane](../niemytzki-plane/index.md), glued alternately along $H = \{(x, 0) : x \in B\}$ and $K = \{(x, 0) : x \in \mathbb{R} \setminus B\}$ as in $X$.

Because $\{a^-\}$ is closed in $X$, the space $Y$ is an open subspace of $X$. A subset $U \subseteq Y$ is open if and only if $q_n^{-1}(U)$ is open in $N$ for every $n \in \mathbb{Z}$ and, whenever $a^+ \in U$, $U$ contains $q_n(N)$ for all sufficiently large $n$.

## Description

The deleted Bernstein–Niemytzki corkscrew is [regular](regular.md), [Hausdorff](t2.md), and [functionally Hausdorff](functionally-hausdorff.md), yet [not completely regular](completely-regular.md): no continuous function to $I = [0, 1]$ separates $a^+$ from the complement of a neighbourhood disjoint from a neighbourhood of $a^-$ in $X$.

It is [connected](connected.md), [locally path connected](locally-path-connected.md), and [countably metacompact](countably-metacompact.md). Since [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), and [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md), it is injectively path connected and locally injectively path connected; because [nontrivial functionally Hausdorff spaces are not strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md) and [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md), it is neither strongly connected nor biconnected.
