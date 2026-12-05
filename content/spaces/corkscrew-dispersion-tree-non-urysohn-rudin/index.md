---
name: Tychonoff corkscrew dispersion tree over the countable non-Urysohn space and Rudin’s Dowker space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.S1ClusterCT2NonUrysohnNonCM.nontrivial}
lean:
  type: TopologyByExample.S1ClusterCT2NonUrysohnNonCM
  module: TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohnRudin
forms:
  subject: the Tychonoff corkscrew dispersion tree over the countable non-Urysohn space and Rudin’s Dowker space
references:
  - {source: rudin-1971-dowker, locator: '§I–III, pp. 179–184', note: 'source for Rudin’s Dowker space; the corkscrew dispersion tree is an additional construction'}
---
## Definition

Let $B = M \sqcup D$ be the disjoint sum of [the countable Hausdorff space that is not Urysohn](../non-urysohn-space/index.md) $M$ and [Rudin’s Dowker space](../rudin-dowker-space/index.md) $D$, and let $T$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md) with ideal ends $a^-$ and $a^+$ and ordinary points $\mathbb{Z} \times P$, where $P$ is the [deleted Tychonoff plank](../deleted-tychonoff-plank/index.md).

Define the set of *nodes* $N$ recursively in stages: stage $0$ consists of a copy of $B$, and for each already-constructed node $w \in N$ and each ordinary point $(k, y) \in \mathbb{Z} \times P$, we adjoin a fresh child node $(w, k, y)$ at the next stage. Every node $w \in N$ has a well-defined finite *depth* $d(w) \in \mathbb{N}$ (with $d(b) = 0$ for $b \in B$ and $d(w, k, y) = d(w) + 1$) and a unique stage-$0$ ancestor $\rho(w) \in B$.

The underlying set of the space is $X = \{a\} \sqcup N$, where $a$ is a single additional point called the *apex*. Write $\iota : B \to X$ for the inclusion of stage $0$, and for each node $w \in N$ define the *corkscrew map* $c_w : T \to X$ by $c_w(a^-) = w$, $c_w(a^+) = a$, and $c_w(k, y) = (w, k, y)$ for $(k, y) \in \mathbb{Z} \times P$. Equip $X$ with the final topology induced by $\iota$ and the family $\{c_w : w \in N\}$: a subset $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_w^{-1}(U)$ is open in $T$ for every $w \in N$. Equivalently, a subset $F \subseteq X$ is closed if and only if $\iota^{-1}(F)$ is closed in $B$ and $c_w^{-1}(F)$ is closed in $T$ for every $w \in N$.

## Description

This space is [Hausdorff](t2.md), [not Urysohn](urysohn.md), [strongly connected](strongly-connected.md), [not countably metacompact](countably-metacompact.md), [nontrivial](subsingleton.md), and [has a dispersion point](has-dispersion-point.md) at the apex $a$. Because it is Hausdorff, it is T₁ (as [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md)) and T₀. Because it is T₀ and not Urysohn, it is not regular (as [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md)).

Being nontrivial and strongly connected, it is connected (as [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md)) and not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Having a dispersion point, it is biconnected (since [a dispersion point implies biconnectedness](../../theorems/dispersion-point-implies-biconnected.md)), totally path disconnected (since [T₁ spaces with a dispersion point are totally path disconnected](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md)), not path connected (since [totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), and not locally connected (since [locally connected spaces with a dispersion point are path connected](../../theorems/dispersion-point-locally-connected-implies-path-connected.md)).
