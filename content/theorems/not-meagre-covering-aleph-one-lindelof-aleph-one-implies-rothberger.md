---
name: 'Under $\mathrm{cov}(\mathcal{M}) > \aleph_1$, every Lindelöf space of cardinality $\aleph_1$ is Rothberger'
kind: implication
axioms: ['~meagre-covering-aleph-one']
hypotheses: [lindelof, cardinality-aleph-one]
conclusion: rothberger
status: lean
lean: TopologyByExample.CohenAndRandomTopology.not_meagreCoveringNumber_eq_aleph_one_lindelof_aleph_one_implies_rothberger
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: Theorem 4.2
- source: tsaban-2017-selection
  locator: §2
---
## Statement

Assume [$\mathrm{cov}(\mathcal{M}) > \aleph_1$](../axioms/meagre-covering-aleph-one.md). Every [Lindelöf](../properties/lindelof.md) space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is [Rothberger](../properties/rothberger.md).

## Proof

Let $X$ be a Lindelöf space of cardinality $\aleph_1$, and let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $X$. Since $X$ is nonempty and Lindelöf, choose for each $n \in \mathbb{N}$ a sequence $(U_{n,k})_{k \in \mathbb{N}}$ of members of $\mathcal{U}_n$ covering $X$. For each $x \in X$, define $f_x \in \mathbb{N}^{\mathbb{N}}$ with $x \in U_{n, f_x(n)}$ for every $n \in \mathbb{N}$.

For each $x \in X$, put $A_x = \{g \in \mathbb{N}^{\mathbb{N}} : \forall n \in \mathbb{N},\; g(n) \ne f_x(n)\}$. Each $A_x$ is closed in Baire space $\mathbb{N}^{\mathbb{N}}$ and has empty interior: any basic clopen neighbourhood restricts only finitely many coordinates, so setting one unconstrained coordinate $m$ to $f_x(m)$ gives a point outside $A_x$. Thus each $A_x$ is nowhere dense, hence meagre.

The family $\{A_x : x \in X\}$ has cardinality at most $\aleph_1 < \mathrm{cov}(\mathcal{M})$, so it does not cover $\mathbb{N}^{\mathbb{N}}$. Pick $g \in \mathbb{N}^{\mathbb{N}} \setminus \bigcup_{x \in X} A_x$. Then for every $x \in X$ there exists $n \in \mathbb{N}$ with $g(n) = f_x(n)$, whence $x \in U_{n, g(n)}$. Therefore $\{U_{n, g(n)} : n \in \mathbb{N}\}$ is a single-selection cover of $X$, proving that $X$ is Rothberger. $\blacksquare$
