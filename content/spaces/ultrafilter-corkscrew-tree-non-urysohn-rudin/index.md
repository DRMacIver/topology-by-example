---
name: Ultrafilter corkscrew tree over the countable non-Urysohn space and Rudin’s Dowker space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin
  module: TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
forms:
  subject: the ultrafilter corkscrew tree over the countable non-Urysohn space and Rudin’s Dowker space
references:
  - {source: rudin-1971-dowker, locator: '§I–III, pp. 179–184', note: 'source for Rudin’s Dowker space; the ultrafilter corkscrew tree is an additional construction'}
---
## Definition

An *ultrafilter* on $\mathbb{N}$ is a nonempty family $\mathcal{U}$ of subsets of $\mathbb{N}$ not containing $\emptyset$, closed under supersets and finite intersections, and containing either $A$ or $\mathbb{N} \setminus A$ for every $A \subseteq \mathbb{N}$. It is *free* if it contains every cofinite subset of $\mathbb{N}$. Fix a free ultrafilter $\mathcal{U}$ on $\mathbb{N}$, and let $\mathbb{N}_{\mathcal{U}} = \mathbb{N} \cup \{\infty\}$ carry the topology in which each $n \in \mathbb{N}$ is isolated and a set containing $\infty$ is open if and only if its intersection with $\mathbb{N}$ belongs to $\mathcal{U}$.

Let $P_{\mathcal{U}} = ((\omega_1 + 1) \times \mathbb{N}_{\mathcal{U}}) \setminus \{(\omega_1, \infty)\}$ be the ultrafilter deleted plank, with closed disjoint edges $H = \omega_1 \times \{\infty\}$ and $K = \{\omega_1\} \times \mathbb{N}$. Form the *ultrafilter half-corkscrew* $H_{\mathcal{U}}$ from $\mathbb{N}$-indexed copies of $P_{\mathcal{U}}$ by identifying $H$ across levels $2m$ and $2m + 1$ and $K$ across levels $2m + 1$ and $2m + 2$, and adjoining a lower ideal end $a^-$ whose basic neighbourhoods contain all levels $k \ge N$ for $N \in \mathbb{N}$. The right edge $K$ of level $0$ remains unglued as the free upper boundary $R_0 = \{r_n : n \in \mathbb{N}\}$, and we write $H_{\mathcal{U}}^{\circ} = H_{\mathcal{U}} \setminus (\{a^-\} \cup R_0)$ for the remaining ordinary points.

Let $S = N \sqcup D$ be the disjoint sum of [the countable Hausdorff space that is not Urysohn](../non-urysohn-space/index.md) $N$ and [Rudin’s Dowker space](../rudin-dowker-space/index.md) $D$.

Define the underlying set $X$ of **the ultrafilter corkscrew tree over the countable non-Urysohn space and Rudin’s Dowker space** recursively in stages: stage $0$ consists of a countable set of *apexes* $\{a_n : n \in \mathbb{N}\}$ together with a disjoint copy of $S$ via an inclusion $\iota : S \to X$; at each subsequent stage, for every already-constructed node $w \in X$ and every $p \in H_{\mathcal{U}}^{\circ}$, we adjoin a fresh child node $(w, p)$. Every point $w \in X$ has a finite *depth* $d(w) \in \mathbb{N}$, equal to $0$ on apexes and points of $\iota(S)$, and equal to $d(w) + 1$ on $(w, p)$.

For each $w \in X$, define the *half-corkscrew map* $c_w : H_{\mathcal{U}} \to X$ by $c_w(a^-) = w$, $c_w(r_n) = a_n$ for $n \in \mathbb{N}$, and $c_w(p) = (w, p)$ for $p \in H_{\mathcal{U}}^{\circ}$. Equip $X$ with the final topology induced by $\iota$ and the family $\{c_w : w \in X\}$: a subset $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $S$ and $c_w^{-1}(U)$ is open in $H_{\mathcal{U}}$ for every $w \in X$.

Every statement on this page holds for every free ultrafilter $\mathcal{U}$ on $\mathbb{N}$.

## Description

This space is [Hausdorff](t2.md), [not Urysohn](urysohn.md), [strongly connected](strongly-connected.md), [biconnected](biconnected.md), [dispersion-point-free](has-dispersion-point.md), [not countably metacompact](countably-metacompact.md), and [nontrivial](subsingleton.md). Because it is Hausdorff, it is T₁ (as [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md)) and T₀. Because it is T₀ and not Urysohn, it is not regular (as [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md)).

Being nontrivial and strongly connected, it is connected (as [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md)) and not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Being Hausdorff and biconnected, it is totally path disconnected (since [Hausdorff biconnected spaces are totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md)), not path connected (since [totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), and not locally connected (since [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)).
