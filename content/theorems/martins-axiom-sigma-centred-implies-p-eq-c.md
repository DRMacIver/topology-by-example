---
name: 'Martin’s axiom for $\sigma$-centred posets implies $\mathfrak{p} = \mathfrak{c}$'
kind: general
status: lean
lean: TopologyByExample.SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred
axiom_implication:
  hypothesis: martins-axiom-sigma-centred
  conclusion: pseudo-intersection-number-continuum
references:
  - source: halbeisen-2025-combinatorial-set-theory
    locator: Chapter 14
  - source: kunen-1980-independence-proofs
    locator: Chapter II, §2
---
## Statement

[Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md) implies that [the pseudo-intersection number equals the continuum](../axioms/pseudo-intersection-number-continuum.md).

## Proof

Let $\mathcal{F}$ be a family of fewer than $\mathfrak{c}$ subsets of $\mathbb{N}$ with the strong finite intersection property. Form the Mathias-like forcing poset $P$ of pairs $(s, E)$ where $s \subseteq \mathbb{N}$ is finite and $E \subseteq \mathcal{F}$ is finite, ordered so that $(s', E')$ extends $(s, E)$ when $s \subseteq s'$, $E \subseteq E'$, and $s' \setminus s \subseteq \bigcap E$. Conditions sharing the same finite stem $s$ are mutually compatible, so $P$ is $\sigma$-centred. For each $F \in \mathcal{F}$ and each $n \in \mathbb{N}$, the sets $\{(s, E) : F \in E\}$ and $\{(s, E) : \exists m \ge n,\; m \in s\}$ are open dense in $P$. Applying $\mathsf{MA}(\sigma\text{-centred})$ to this family of at most $\max\{\aleph_0, |\mathcal{F}|\} < \mathfrak{c}$ dense sets yields a filter $G$ whose union of stems $A = \bigcup_{(s, E) \in G} s$ is an infinite pseudo-intersection of $\mathcal{F}$. $\blacksquare$
