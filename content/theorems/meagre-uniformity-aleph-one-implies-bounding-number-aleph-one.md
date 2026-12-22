---
name: '$\mathrm{non}(\mathcal{M}) = \aleph_1$ implies $\mathfrak{b} = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.meagreUniformityNumber_eq_aleph_one_implies_boundingNumber_eq_aleph_one
axiom_implication:
  hypothesis: meagre-uniformity-aleph-one
  conclusion: bounding-number-aleph-one
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5, Theorem 5.9
---
## Statement

[$\mathrm{non}(\mathcal{M}) = \aleph_1$](../axioms/meagre-uniformity-aleph-one.md) implies [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md).

## Proof

Let $S \subseteq \mathbb{N}^{\mathbb{N}}$ be a non-meagre subset of cardinality $\mathrm{non}(\mathcal{M}) = \aleph_1$. Every bounded family $F \subseteq \mathbb{N}^{\mathbb{N}}$ is meagre: if $g \in \mathbb{N}^{\mathbb{N}}$ eventually dominates every $f \in F$, then $F \subseteq \bigcup_{k \in \mathbb{N}} \{f \in \mathbb{N}^{\mathbb{N}} : \forall n \ge k,\; f(n) \le g(n)\}$, and each term in this countable union is closed and nowhere dense in $\mathbb{N}^{\mathbb{N}}$. Consequently $S$ is unbounded, so $\mathfrak{b} \le |S| = \aleph_1$. Together with [$\aleph_1 \le \mathfrak{b}$](bounding-dominating-splitting-numbers.md), this gives $\mathfrak{b} = \aleph_1$. $\blacksquare$
