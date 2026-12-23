---
name: Space of pairs of a Bernstein set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedBernstein.Pairs
  module: TopologyByExample.Spaces.PairedBernstein
forms:
  subject: the space of pairs of a Bernstein set
---
## Definition

Let $Z\subseteq\mathbb R$ be a [Bernstein set](../../glossary/special-sets-of-reals.md): both $Z$ and $\mathbb R\setminus Z$ meet every uncountable closed subset of $\mathbb R$. There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ such that $\sigma(z)\ne z$ for only countably many $z$, and such that for all nonempty open sets $U,V\subseteq Z$ there is a point $z\in U$ with $\sigma(z)\in V$. [Such a map exists](results/pairing.md), and we fix one.

The points of the space $X$ are the sets $\{z,\sigma(z)\}$ with $z\in Z$. For open $U\subseteq Z$ let $U^*$ be the set of all points of $X$ that are contained in $U$. Since $U^*\cap V^*=(U\cap V)^*$, these sets are a base of a topology on $X$. If $U\ne\emptyset$, then $U^*\ne\emptyset$ by the property of $\sigma$ for $V=U$.

## Description

The closures of any two nonempty open subsets of $X$ [meet](results/closures-meet.md). So $X$ is [strongly connected](strongly-connected.md) and [not Urysohn](urysohn.md), but it is [Hausdorff](t2.md), [semiregular](semiregular.md) and [locally connected](locally-connected.md). The countably many points with two elements hold the space together: if they are removed, a [totally disconnected space](has-countable-dispersion-set.md) remains.

The space is [second countable](second-countable.md) and of the [second category](second-category.md). Its [compact subsets are countable](results/compact-sets.md). Therefore it is [not σ-compact](sigma-compact.md), and it is [totally path disconnected](totally-path-disconnected.md). It is [not countably metacompact](countably-metacompact.md), although it is [Lindelöf](../../theorems/second-countable-implies-lindelof.md).
