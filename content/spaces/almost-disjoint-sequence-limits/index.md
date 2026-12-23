---
name: Limits of a maximal almost disjoint family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FamilyLimits.Example
  module: TopologyByExample.Spaces.FamilyLimits
forms:
  subject: the space of limits of a maximal almost disjoint family
---
## Definition

Let $T$ be the set of all finite sequences of natural numbers, and let $X$ be the disjoint union of $T$ and $\{0,1\}^{\mathbb N}$. For $t\in T$ let $C_t=\{t\frown n:n\in\mathbb N\}$ be the set of its one-term extensions. The sets $C_t$ are pairwise disjoint. By Zorn's lemma there is a maximal family $\mathcal A$ among the families of countably infinite subsets of $X$ that contain all sets $C_t$ and in which any two different members have a finite intersection. Indeed, the union of a nonempty chain of such families is such a family. Every infinite set $S\subseteq X$ has an infinite intersection with some $A\in\mathcal A$. Otherwise a countably infinite subset of $S$ could be added to $\mathcal A$.

The set $X$ has cardinality $\mathfrak c$, so it has $\mathfrak c$ countable subsets, and $|\mathcal A|\le\mathfrak c$. So there is an injective map $\ell:\mathcal A\to X$ with $\ell(C_t)=t$ for $t\in T$ and $\ell(A)\in\{0,1\}^{\mathbb N}$ for all other $A\in\mathcal A$. Fix such a map. The point $\ell(A)$ is called the *limit* of $A$.

A set $U\subseteq X$ is open if $A\setminus U$ is finite for each $A\in\mathcal A$ with $\ell(A)\in U$. Equivalently, a set $C\subseteq X$ is closed if $\ell(A)\in C$ for each $A\in\mathcal A$ for which $A\cap C$ is infinite. In particular points are closed. If the terms of a sequence in $A\in\mathcal A$ are pairwise different, the sequence converges to $\ell(A)$.

## Description

The space is [Hausdorff](t2.md), [sequentially compact](sequentially-compact.md) and [sequential](sequential.md). The finite sequences form a countable open set without isolated points, so it is [not a Baire space](baire.md). Since [sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md) and [countably compact regular spaces are Baire spaces](../../theorems/countably-compact-regular-implies-baire.md), it is not [regular](../../properties/regular.md).
