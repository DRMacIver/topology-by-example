---
name: 'Existence of a Luzin set implies $\mathrm{non}(\mathcal{M}) = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.SetTheory.existsLuzinSet_implies_meagreUniformityNumber_eq_aleph_one
axiom_implication:
  hypothesis: exists-luzin-set
  conclusion: meagre-uniformity-aleph-one
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, pp. 205–208
- source: blass-2003-combinatorial-cardinal
  locator: §5
---
## Statement

The [existence of a Luzin set](../axioms/exists-luzin-set.md) implies [$\mathrm{non}(\mathcal{M}) = \aleph_1$](../axioms/meagre-uniformity-aleph-one.md).

## Proof

Let $L \subseteq \mathbb{N}^{\mathbb{N}}$ be a Luzin set. Since $L$ is uncountable, choose a subset $L_0 \subseteq L$ of cardinality $\aleph_1$. If $L_0$ were meagre in $\mathbb{N}^{\mathbb{N}}$, then $L \cap L_0 = L_0$ would be countable by the defining property of a Luzin set, contradicting $|L_0| = \aleph_1$. Hence $L_0$ is non-meagre, so $\mathrm{non}(\mathcal{M}) \le \aleph_1$. Since every countable subset of $\mathbb{N}^{\mathbb{N}}$ is a countable union of nowhere-dense singletons and therefore meagre, $\aleph_1 \le \mathrm{non}(\mathcal{M})$, giving $\mathrm{non}(\mathcal{M}) = \aleph_1$. $\blacksquare$
