---
name: Ultrafilter closed extension of Rudin’s Dowker space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterRudinDowker
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
forms:
  subject: the ultrafilter closed extension of Rudin’s Dowker space
---
## Definition

An *ultrafilter* on $\mathbb{N}$ is a family $F$ of subsets of $\mathbb{N}$ not containing $\emptyset$, closed under supersets and pairwise intersections, and containing either $A$ or $\mathbb{N} \setminus A$ for every $A \subseteq \mathbb{N}$. It is *free* if it contains no finite set, or equivalently if it contains every cofinite subset of $\mathbb{N}$. Free ultrafilters on $\mathbb{N}$ exist by Zorn's lemma applied to families containing all cofinite sets and closed under finite intersections without containing $\emptyset$.

Fix a free ultrafilter $F$ on $\mathbb{N}$, and let $R$ be [Rudin’s Dowker space](../rudin-dowker-space/index.md). Form the disjoint sum
$$X = R \sqcup \mathbb{N},$$
writing $\iota_R : R \to X$ and $\iota_{\mathbb{N}} : \mathbb{N} \to X$ for the two canonical inclusions. A subset $U \subseteq X$ is open if and only if either $U = \emptyset$, or $\iota_R^{-1}(U)$ is open in $R$ and $\iota_{\mathbb{N}}^{-1}(U) \in F$.

This family defines a topology on $X$, the **ultrafilter closed extension of Rudin’s Dowker space**. It contains $\emptyset$ and $X$, since $\iota_R^{-1}(X) = R$ is open in $R$ and $\iota_{\mathbb{N}}^{-1}(X) = \mathbb{N} \in F$. The intersection of two open sets is empty if either set is empty, and otherwise its $\iota_R$-preimage is the intersection of two open subsets of $R$ while its $\iota_{\mathbb{N}}$-preimage is the intersection of two members of $F$. A union of open sets is empty if every member is empty; otherwise its $\iota_R$-preimage is a union of open subsets of $R$ and its $\iota_{\mathbb{N}}$-preimage contains the $\iota_{\mathbb{N}}$-preimage of a nonempty member, hence belongs to $F$.

The inclusion $\iota_R : R \to X$ is a closed embedding: every open set of $X$ has open $\iota_R$-preimage in $R$, every open subset $V \subseteq R$ satisfies $V = \iota_R^{-1}(\iota_R(V) \cup \iota_{\mathbb{N}}(\mathbb{N}))$ with $\iota_R(V) \cup \iota_{\mathbb{N}}(\mathbb{N})$ open in $X$, and the complement $\iota_{\mathbb{N}}(\mathbb{N})$ of $\iota_R(R)$ is open in $X$ because its $\iota_R$-preimage is $\emptyset$ and its $\iota_{\mathbb{N}}$-preimage is $\mathbb{N} \in F$.

Every statement on this page holds for every free ultrafilter $F$ on $\mathbb{N}$.

## Description

The ultrafilter closed extension of Rudin’s Dowker space is [T₁](t1.md), [hyperconnected](hyperconnected.md), and [biconnected](biconnected.md), yet [has no dispersion point](has-dispersion-point.md) and is [not countably metacompact](countably-metacompact.md).

Because it is hyperconnected and has more than one point, it is not Hausdorff (since [Hausdorff hyperconnected spaces have at most one point](../../theorems/hyperconnected-t2-implies-subsingleton.md)), yet it is connected (since [biconnected spaces are connected](../../theorems/biconnected-implies-connected.md)), locally connected (since [hyperconnected spaces are locally connected](../../theorems/open-sets-meet-locally-connected.md)), and strongly connected (since [hyperconnected spaces are strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md)). Because it is T₁ and biconnected, it is totally path disconnected (since [T₁ biconnected spaces are totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md)).
