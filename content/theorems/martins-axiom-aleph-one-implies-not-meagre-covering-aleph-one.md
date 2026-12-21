---
name: 'Martin’s axiom at $\aleph_1$ implies $\mathrm{cov}(\mathcal{M}) > \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one
axiom_implication:
  hypothesis: martins-axiom-aleph-one
  conclusion: ~meagre-covering-aleph-one
references:
- source: kunen-1980-independence-proofs
  locator: Chapter II, Theorem 2.22
- source: blass-2003-combinatorial-cardinal
  locator: §5
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md) implies [$\mathrm{cov}(\mathcal{M}) > \aleph_1$](../axioms/meagre-covering-aleph-one.md).

## Proof

Suppose for contradiction that $\mathrm{cov}(\mathcal{M}) = \aleph_1$, and let $\mathcal{F}$ be a family of $\aleph_1$ meagre subsets of $\mathbb{N}^{\mathbb{N}}$ covering $\mathbb{N}^{\mathbb{N}}$. Decomposing each $M \in \mathcal{F}$ into a countable union of nowhere-dense sets yields a family $\mathcal{N}$ of at most $\aleph_1 \cdot \aleph_0 = \aleph_1$ nowhere-dense subsets of $\mathbb{N}^{\mathbb{N}}$ whose union is $\mathbb{N}^{\mathbb{N}}$.

Let $P$ be the partial order of finite sequences of natural numbers ordered by prefix extension. Since $P$ is countable, it satisfies the countable chain condition. For each $n \in \mathbb{N}$, the set $D_n = \{s \in P : |s| \ge n\}$ is open dense. For each $K \in \mathcal{N}$, the set $D_K = \{s \in P : [s] \cap \overline{K} = \emptyset\}$ (where $[s]$ is the basic cylinder of functions extending $s$) is open dense: because $K$ is nowhere dense, $[s] \not\subseteq \overline{K}$, so choosing $f \in [s] \setminus \overline{K}$ and a basic cylinder $[t] \subseteq [s] \setminus \overline{K}$ containing $f$ yields an extension $t \ge s$ in $D_K$.

The family $\{D_K : K \in \mathcal{N}\} \cup \{D_n : n \in \mathbb{N}\}$ has cardinality at most $\aleph_1$. Applying $\mathsf{MA}(\aleph_1)$ yields a filter $G \subseteq P$ meeting every set in this family. The union of the stems in $G$ is a function $f \in \mathbb{N}^{\mathbb{N}}$ that lies outside $\overline{K}$ for every $K \in \mathcal{N}$, contradicting $\bigcup \mathcal{N} = \mathbb{N}^{\mathbb{N}}$. $\blacksquare$
