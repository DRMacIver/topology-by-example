---
name: "Cluster-point closure in βℕ"
construction: base
lean:
  type: TopologyByExample.BetaNatClusterClosure.Space
  module: TopologyByExample.Spaces.BetaNatClusterClosure
forms:
  subject: the cluster-point closure in $\beta\mathbb{N}$
---
## Definition

Work in the [Stone–Čech compactification $\beta\mathbb{N}$](../stone-cech-naturals/index.md), the space of ultrafilters on $\mathbb{N}$. Fix a free ultrafilter $\mathcal{V}$ on $\mathbb{N}$ and an injection $s \mapsto \#s$ from the finite sequences of zeros and ones to $\mathbb{N}$. For $b \in \{0, 1\}^{\mathbb{N}}$ let $b|n$ be the sequence of the first $n$ terms of $b$. The *branch ultrafilter* of $b$ is
$$u_b = \{A \subseteq \mathbb{N} : \{n : \#(b|n) \in A\} \in \mathcal{V}\}.$$
Different $b$ share only finitely many initial segments, so the $\mathfrak{c}$ ultrafilters $u_b$ are distinct.

Since $\beta\mathbb{N}$ is compact, every sequence in it has a cluster point. Fix a function assigning to every sequence in $\beta\mathbb{N}$ one of its cluster points. The space is the smallest subset of $\beta\mathbb{N}$ that contains every $u_b$ and contains the chosen cluster point of each sequence of its own points, with the subspace topology.

## Description

As a subspace of $\beta\mathbb{N}$, this space is completely regular and zero-dimensional. It is [countably compact](countably-compact.md), has [cardinality $\mathfrak{c}$](cardinality-c.md), and is [anticompact](anticompact.md).
