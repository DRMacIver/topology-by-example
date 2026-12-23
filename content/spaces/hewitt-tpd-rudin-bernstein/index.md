---
name: Hewitt TPD condensation over Rudin's Bernstein space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittTPDRudinBernstein.Space
  module: TopologyByExample.Spaces.HewittTPDRudinBernstein
forms:
  subject: the Hewitt TPD condensation over Rudin's Bernstein space
---
## Definition

Let $B$ be [Rudin's Bernstein space](../rudin-bernstein-space/index.md). Let $L$ be the subspace of the [Niemytzki plane](../niemytzki-plane/index.md) that consists of the $x$-axis and the points of the [Bernstein connected set](../bernstein-connected-set/index.md) in the open upper half-plane. Partition the $x$-axis into two sets $H$ and $K$, where $H$ is a Bernstein subset of the axis.

Let $T$ be the corkscrew built in the definition of [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/index.md). It consists of copies of $L$ indexed by $\mathbb Z$ and two ideal ends $a^-$ and $a^+$. The copies $2m$ and $2m+1$ are glued along $H$, and the copies $2m-1$ and $2m$ along $K$. The neighbourhoods of $a^+$ contain all copies with sufficiently large index, and those of $a^-$ all copies with sufficiently small index. Write $q_n:L\to T$ for the inclusion of the $n$-th copy, and call the points of $T\setminus\{a^-,a^+\}$ its *ordinary points*.

Every ordinary point of $T$ is of the form $q_n(y)$ with $n\in\mathbb Z$ and $y\in L$, and $y$ is determined by the point. We denote the point by $(k,y)$, where $k=\lfloor n/2\rfloor$ if $y\in H$, $k=\lfloor (n+1)/2\rfloor$ if $y\in K$, and $k=n$ otherwise. Since $q_{2m}$ and $q_{2m+1}$ agree on $H$, and $q_{2m-1}$ and $q_{2m}$ agree on $K$, the number $k$ is well defined. So the ordinary points correspond bijectively to $\mathbb Z\times L$.

Let $I = B \sqcup \mathbb{R}$, and take the disjoint union of $B$ with one copy of the ordinary points of $T$ for each index $i \in I$:
$$X = B \sqcup (I \times \mathbb{Z} \times L).$$
Because $|I| \ge \mathfrak{c} = |\mathbb{Z} \times L|$ and $|I| \ge |B|$, both $X$ and $X \times X$ have the same cardinality as $I$; fix a bijection $\Gamma : I \to X \times X$.

Write $\iota : B \to X$ for the inclusion of $B$, and for each $i \in I$ define $c_i : T \to X$ by mapping each ordinary point $(k, y)$ of $T$ to $(i, k, y) \in X$, sending $a^+$ to the first coordinate of $\Gamma(i)$, and sending $a^-$ to the second coordinate of $\Gamma(i)$. Equip $X$ with the final topology induced by $\iota$ and the family $\{c_i : i \in I\}$, so that $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in I$.

## Description

The Hewitt TPD condensation over Rudin's Bernstein space is [regular](regular.md), [strongly connected](strongly-connected.md), [locally connected](locally-connected.md), [totally path disconnected](totally-path-disconnected.md), [not countably metacompact](countably-metacompact.md), and [nontrivial](subsingleton.md). Because [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md) and [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), it is Urysohn and Hausdorff.

Being nontrivial and strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), hence not completely regular (as [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md)). Because it is nontrivial, Hausdorff, and locally connected, it is not biconnected (since [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)). Being nontrivial and totally path disconnected, it is not path connected (as [totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), and being connected and nontrivial, it is not locally path connected (as [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)).
