---
name: 'Under $\mathfrak{d} > \aleph_1$, every Lindelöf space of cardinality $\aleph_1$ is Menger'
kind: implication
axioms: ['~dominating-number-aleph-one']
hypotheses: [lindelof, cardinality-aleph-one]
conclusion: menger
status: lean
lean: TopologyByExample.CohenAndRandomTopology.not_dominatingNumber_eq_aleph_one_lindelof_aleph_one_implies_menger
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: Theorem 4.4
- source: tsaban-2017-selection
  locator: §2
---
## Statement

Assume [$\mathfrak{d} > \aleph_1$](../axioms/dominating-number-aleph-one.md). Every [Lindelöf](../properties/lindelof.md) space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is [Menger](../properties/menger.md).

## Proof

Let $X$ be a Lindelöf space of cardinality $\aleph_1$, and let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $X$. Since $X$ is Lindelöf and each $\mathcal{U}_n$ is nonempty (as $|X| = \aleph_1 > 0$), extract for each $n \in \mathbb{N}$ a sequence $(U_{n,k})_{k \in \mathbb{N}}$ of members of $\mathcal{U}_n$ covering $X$ (enumerating a countable subcover with repetitions if finite).

For each $x \in X$, define $f_x \in \mathbb{N}^{\mathbb{N}}$ by choosing $f_x(n) \in \mathbb{N}$ with $x \in U_{n, f_x(n)}$. The family $\{f_x : x \in X\} \subseteq \mathbb{N}^{\mathbb{N}}$ has cardinality at most $\aleph_1 < \mathfrak{d}$, so it is not dominating. Hence there exists $g \in \mathbb{N}^{\mathbb{N}}$ that is not eventually dominated by any $f_x$.

For each $n \in \mathbb{N}$, set $\mathcal{F}_n = \{U_{n,k} : k \le g(n)\} \subseteq \mathcal{U}_n$, which is finite. Given any $x \in X$, because $g \not\le^* f_x$ there exists $n \in \mathbb{N}$ with $f_x(n) < g(n)$, so $x \in U_{n, f_x(n)} \in \mathcal{F}_n$. Thus $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ covers $X$, proving that $X$ is Menger. $\blacksquare$
