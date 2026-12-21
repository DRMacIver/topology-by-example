---
name: 'Under $\mathfrak{b} = \aleph_1$ and $\mathrm{cov}(\mathcal{M}) > \aleph_1$, Baire space has a Rothberger non-Hurewicz subspace of cardinality $\aleph_1$'
kind: general
status: lean
axioms: [bounding-number-aleph-one, '~meagre-covering-aleph-one']
lean: TopologyByExample.CohenAndRandomTopology.boundingNumber_eq_aleph_one_and_not_meagreCovering_exists_rothberger_not_hurewicz
concerns:
  properties: [rothberger, cardinality-aleph-one]
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: §4
- source: tsaban-2017-selection
  locator: §2
---
## Statement

A space $X$ is *Hurewicz* if for every sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of open covers of $X$ with no finite subcover, there exist finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that every $x \in X$ belongs to $\bigcup \mathcal{F}_n$ for all but finitely many $n \in \mathbb{N}$.

Assume [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md) and [$\mathrm{cov}(\mathcal{M}) > \aleph_1$](../axioms/meagre-covering-aleph-one.md). There exists a subspace $S \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$ that is [Rothberger](../properties/rothberger.md) yet not Hurewicz.

## Proof

Since $\mathfrak{b} = \aleph_1$, choose an unbounded family $B \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$. Because Baire space is second countable, $B$ is Lindelöf of cardinality $\aleph_1$. Under $\mathrm{cov}(\mathcal{M}) > \aleph_1$, [every Lindelöf space of cardinality $\aleph_1$ is Rothberger](not-meagre-covering-aleph-one-lindelof-aleph-one-implies-rothberger.md), so $B$ is Rothberger.

To see that $B$ is not Hurewicz, suppose to the contrary that $B$ is Hurewicz. For each $n \in \mathbb{N}$, consider the open cover $\mathcal{U}_n = \{B \cap \{f \in \mathbb{N}^{\mathbb{N}} : f(n) \le k\} : k \in \mathbb{N}\}$ of $B$, and let $I = \{n \in \mathbb{N} : \sup_{f \in B} f(n) = \infty\}$. If $I$ were finite, then defining $g(n) = \sup_{f \in B} f(n)$ for $n \notin I$ and $g(n) = 0$ for $n \in I$ would yield $f \le^* g$ for every $f \in B$, contradicting that $B$ is unbounded. Thus $I$ is infinite; enumerate $I$ in increasing order as $(n_m)_{m \in \mathbb{N}}$. Each $\mathcal{U}_{n_m}$ is an open cover of $B$ with no finite subcover. Applying the Hurewicz property to $(\mathcal{U}_{n_m})_{m \in \mathbb{N}}$ yields finite subfamilies $\mathcal{F}_m \subseteq \mathcal{U}_{n_m}$ such that every $f \in B$ lies in $\bigcup \mathcal{F}_m$ for all sufficiently large $m$. Define $g \in \mathbb{N}^{\mathbb{N}}$ by letting $g(n_m)$ be the largest bound appearing in $\mathcal{F}_m$ (or $0$ if $\mathcal{F}_m = \emptyset$) and letting $g(n) = \sup_{f \in B} f(n)$ for $n \notin I$. Then every $f \in B$ satisfies $f \le^* g$, contradicting that $B$ is unbounded. Therefore $B$ is not Hurewicz. $\blacksquare$
