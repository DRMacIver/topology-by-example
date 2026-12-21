---
name: '$\mathfrak{d} = \aleph_1$ implies $\mathrm{cov}(\mathcal{M}) = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.dominatingNumber_eq_aleph_one_implies_meagreCoveringNumber_eq_aleph_one
axiom_implication:
  hypothesis: dominating-number-aleph-one
  conclusion: meagre-covering-aleph-one
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5, Theorem 5.9
---
## Statement

[$\mathfrak{d} = \aleph_1$](../axioms/dominating-number-aleph-one.md) implies [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](../axioms/meagre-covering-aleph-one.md).

## Proof

Let $\mathcal{D} \subseteq \mathbb{N}^{\mathbb{N}}$ be a dominating family of cardinality $\mathfrak{d} = \aleph_1$. For each $g \in \mathcal{D}$ and $k \in \mathbb{N}$, the set $F_{g,k} = \{f \in \mathbb{N}^{\mathbb{N}} : \forall n \ge k,\; f(n) \le g(n)\}$ is closed in Baire space and has empty interior: any basic clopen neighbourhood constrains only finitely many coordinates, so changing a single unconstrained coordinate $m \ge k$ to $g(m) + 1$ produces a point outside $F_{g,k}$. Thus $M_g = \bigcup_{k \in \mathbb{N}} F_{g,k}$ is meagre for every $g \in \mathcal{D}$. Because $\mathcal{D}$ is dominating, every $f \in \mathbb{N}^{\mathbb{N}}$ belongs to $M_g$ for some $g \in \mathcal{D}$, so $\{M_g : g \in \mathcal{D}\}$ is a meagre cover of $\mathbb{N}^{\mathbb{N}}$ of cardinality at most $\aleph_1$. By the Baire category theorem $\aleph_1 \le \mathrm{cov}(\mathcal{M})$, whence $\mathrm{cov}(\mathcal{M}) = \aleph_1$. $\blacksquare$
