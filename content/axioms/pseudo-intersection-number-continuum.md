---
name: The pseudo-intersection number equals the continuum
abbreviation: $\mathfrak p=\mathfrak c$
negation: $\mathfrak p<\mathfrak c$
consistency: $\mathfrak p=\mathfrak c$ follows from CH and from $\mathsf{MA}(\sigma\text{-centred})$; its negation $\mathfrak p<\mathfrak c$ holds in Cohen extensions where $\mathfrak p=\aleph_1<\mathfrak c$. Both are consistent relative to ZFC.
lean: TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), §3, pp. 114–116
  note: consistency of $\mathfrak p=\mathfrak c$ (follows from CH and from $\mathsf{MA}(\sigma\text{-centred})$)
- source: halbeisen-2025-combinatorial-set-theory
  locator: Chapter 9 and Chapter 14
  note: consistency of the negation $\mathfrak p<\mathfrak c$ (holds in Cohen extensions)
---
## Statement

A family $\mathcal{F}$ of subsets of $\mathbb{N}$ has the *strong finite intersection property* if every finite subfamily of $\mathcal{F}$ has infinite intersection. A set $A \subseteq \mathbb{N}$ is a *pseudo-intersection* of $\mathcal{F}$ if $A$ is infinite and $A \setminus F$ is finite for every $F \in \mathcal{F}$. The *pseudo-intersection number* $\mathfrak{p}$ is the least cardinality of a family with the strong finite intersection property that has no pseudo-intersection.

The axiom **$\mathfrak{p} = \mathfrak{c}$** asserts that every family of fewer than $\mathfrak{c}$ subsets of $\mathbb{N}$ with the strong finite intersection property admits a pseudo-intersection.
