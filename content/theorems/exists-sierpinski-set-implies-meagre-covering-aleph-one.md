---
name: 'Existence of a Sierpiński set implies $\mathrm{cov}(\mathcal{M}) = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.SetTheory.existsSierpinskiSet_implies_meagreCoveringNumber_eq_aleph_one
axiom_implication:
  hypothesis: exists-sierpinski-set
  conclusion: meagre-covering-aleph-one
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, pp. 205–208
- source: blass-2003-combinatorial-cardinal
  locator: §5, Theorem 5.11
---
## Statement

The [existence of a Sierpiński set](../axioms/exists-sierpinski-set.md) implies [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](../axioms/meagre-covering-aleph-one.md).

## Proof

Let $S \subseteq \mathbb{R}$ be a Sierpiński set, and choose a subset $S_0 \subseteq S$ of cardinality $\aleph_1$. Because $S \cap N$ is countable for every Lebesgue-null set $N \subseteq \mathbb{R}$, the uncountable set $S_0$ does not have Lebesgue measure zero.

Decompose $\mathbb{R} = M \cup N$ into a meagre set $M$ and a Lebesgue-null $G_\delta$ set $N$: enumerate $\mathbb{Q} = \{q_k : k \in \mathbb{N}\}$ and put $N = \bigcap_{n \in \mathbb{N}} \bigcup_{k \in \mathbb{N}} (q_k - 2^{-(n+k+2)}, q_k + 2^{-(n+k+2)})$, which is dense, $G_\delta$, and has Lebesgue measure zero, so its complement $M = \mathbb{R} \setminus N$ is meagre. Consider the family $\mathcal{F} = \{a + M : a \in S_0\}$ of at most $\aleph_1$ translates of $M$, each meagre in $\mathbb{R}$. If there existed $x \in \mathbb{R} \setminus \bigcup \mathcal{F}$, then $x - a \notin M$ and hence $x - a \in N$ for every $a \in S_0$, meaning $x - S_0 \subseteq N$; by translation and reflection invariance of Lebesgue measure, $S_0$ would have measure zero, a contradiction. Therefore $\bigcup \mathcal{F} = \mathbb{R}$. Since $\mathbb{R}$ contains a [dense $G_\delta$ subspace homeomorphic to $\mathbb{N}^{\mathbb{N}}$](crowded-polish-baire-embedding.md), pulling $\mathcal{F}$ back along that embedding yields a meagre cover of $\mathbb{N}^{\mathbb{N}}$ of cardinality at most $\aleph_1$. Together with $\aleph_1 \le \mathrm{cov}(\mathcal{M})$, this gives $\mathrm{cov}(\mathcal{M}) = \aleph_1$. $\blacksquare$
