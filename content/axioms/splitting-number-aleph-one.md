---
name: The splitting number is $\aleph_1$
abbreviation: $\mathfrak s=\aleph_1$
negation: $\mathfrak s>\aleph_1$
consistency: $\mathfrak s=\aleph_1$ follows from CH and holds in Cohen extensions (even alongside $2^{\aleph_1}=\mathfrak c$). Its negation holds under $\mathsf{MA}(\sigma\text{-centred})+\neg\mathrm{CH}$, where $\mathfrak s=\mathfrak c>\aleph_1$. Both statements are relative to the consistency of ZFC.
lean: TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), §3, pp. 114–116
  note: consistency of $\mathfrak s=\aleph_1$ (follows from CH and holds in Cohen models)
- source: blass-2003-combinatorial-cardinal
  locator: §3 and §11
  note: consistency of the negation $\mathfrak s>\aleph_1$ (holds under $\mathsf{MA}+\neg\mathrm{CH}$, where $\mathfrak s=\mathfrak c$)
---
## Statement

A subset $S \subseteq \mathbb{N}$ *splits* an infinite set $A \subseteq \mathbb{N}$ if both $A \cap S$ and $A \setminus S$ are infinite. A family $\mathcal{S} \subseteq \mathcal{P}(\mathbb{N})$ of infinite sets is a *splitting family* if every infinite subset of $\mathbb{N}$ is split by some member of $\mathcal{S}$. The *splitting number* $\mathfrak{s}$ is the least cardinality of a splitting family.

The axiom **$\mathfrak{s} = \aleph_1$** asserts that there exists a splitting family of cardinality $\aleph_1$. Since $\aleph_1 \le \mathfrak{t} \le \mathfrak{s} \le \mathfrak{d} \le \mathfrak{c}$, its negation is $\mathfrak{s} > \aleph_1$, and it follows from the [continuum hypothesis](ch.md).
