---
name: Eight critical cardinals for open-cover selections
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.bounding_dominating_critical_cardinals
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
- source: tsaban-2017-selection
  locator: Lemmas 1.4 and 2.7
---
## Statement

For a property $P$ of subspaces of $\mathbb{R}$, its *critical cardinal*
$\operatorname{non}(P)$ is the least cardinality of a subspace of $\mathbb{R}$
failing $P$, when such subspaces exist. For the
[open-cover selection properties](selection-principles.md), the following
critical cardinals hold (where $\mathfrak{b}$ and $\mathfrak{d}$ are the
[bounding and dominating numbers](bounding-dominating-splitting-numbers.md)).

| Property $P$ | $\operatorname{non}(P)$ |
| --- | --- |
| Hurewicz $= U_{\mathrm{fin}}(\mathcal{O}, \Gamma)$ | $\mathfrak{b}$ |
| $S_1(\Gamma, \Gamma)$ | $\mathfrak{b}$ |
| Menger $= S_{\mathrm{fin}}(\mathcal{O}, \mathcal{O})$ | $\mathfrak{d}$ |
| $S_1(\Gamma, \mathcal{O})$ | $\mathfrak{d}$ |
| $S_1(\Gamma, \Omega)$ | $\mathfrak{d}$ |
| $S_{\mathrm{fin}}(\Gamma, \Omega)$ | $\mathfrak{d}$ |
| $S_{\mathrm{fin}}(\Omega, \Omega)$ | $\mathfrak{d}$ |
| $U_{\mathrm{fin}}(\mathcal{O}, \Omega)$ | $\mathfrak{d}$ |

## Proof

*Lower bounds.* Every subspace of $\mathbb{R}$ is second countable, so the
[small-cardinality bounds](small-cardinal-selection.md) immediately give the
lower bounds for Hurewicz, Menger, $S_1(\Gamma, \Gamma)$,
$S_1(\Gamma, \Omega)$, and $S_{\mathrm{fin}}(\Omega, \Omega)$. Because every
$\omega$-cover is a cover, $S_1(\Gamma, \Omega)$ implies
$S_1(\Gamma, \mathcal{O})$; and [every $S_1$ property implies the corresponding $S_{\mathrm{fin}}$ property](selection-principles.md),
so $S_1(\Gamma, \Omega)$ implies $S_{\mathrm{fin}}(\Gamma, \Omega)$. For
$U_{\mathrm{fin}}(\mathcal{O}, \Omega)$, given a sequence of open covers
$\mathcal{U}_n$ without finite subcovers of a Lindelöf space $X$, extract a
countable subcover $\{U_{n,k} : k \in \mathbb{N}\}$ from each $\mathcal{U}_n$;
the increasing finite unions $W_{n,m} = \bigcup_{k \le m} U_{n,k}$ form a
$\gamma$-cover of $X$, and applying $S_1(\Gamma, \Omega)$ to these
$\gamma$-covers yields finite subfamilies of $\mathcal{U}_n$ whose unions form
an $\omega$-cover. Thus $S_1(\Gamma, \Omega)$ implies
$U_{\mathrm{fin}}(\mathcal{O}, \Omega)$, giving all eight lower bounds.

*Upper bounds.* Choose an unbounded family $B \subseteq \mathbb{N}^{\mathbb{N}}$
of cardinality $\mathfrak{b}$ and a dominating family
$D \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\mathfrak{d}$. The space
$\mathbb{N}^{\mathbb{N}}$ embeds into $\mathbb{R}$ as a subspace of the
Cantor set: sending $k \in \mathbb{N}$ to the binary sequence with a single $1$
at index $k$ embeds discrete $\mathbb{N}$ into $\{0, 1\}^{\mathbb{N}}$ (the
cylinder with coordinate $k$ equal to $1$ isolates the $k$-th image point), so
taking the countable product embeds $\mathbb{N}^{\mathbb{N}}$ into
$(\{0, 1\}^{\mathbb{N}})^{\mathbb{N}} \cong \{0, 1\}^{\mathbb{N}}$, which in
turn embeds into $\mathbb{R}$ via
$(s_n)_{n \in \mathbb{N}} \mapsto \sum_{n=0}^\infty 2 s_n / 3^{n+1}$.

The images of $B$ and $D$ in $\mathbb{R}$ are zero-dimensional Lindelöf
subspaces of cardinalities $\mathfrak{b}$ and $\mathfrak{d}$ that admit
continuous maps onto $B$ and $D$ in $\mathbb{N}^{\mathbb{N}}$ (the inverse of
the embedding). By the
[continuous-image characterisations](selection-continuous-images.md), these two
subspaces fail Hurewicz and Menger, respectively, giving the upper bounds for
Hurewicz and Menger. The
[basic implications](basic-selection-implications.md) show that
$S_1(\Gamma, \Gamma)$ implies Hurewicz and $S_1(\Gamma, \mathcal{O})$ implies
Menger (and $S_1(\Gamma, \Omega)$ implies $S_1(\Gamma, \mathcal{O})$), giving
the upper bounds for those three properties.

Finally, on any Lindelöf space $X$ (in particular, any subspace of $\mathbb{R}$),
each of the remaining three properties implies Menger. Given open covers
$\mathcal{U}_n$ of $X$: if some $\mathcal{U}_n$ has a finite subcover, select
that finite subcover at index $n$ and empty subfamilies elsewhere. Otherwise no
$\mathcal{U}_n$ has a finite subcover. For $U_{\mathrm{fin}}(\mathcal{O}, \Omega)$,
selecting finite subfamilies whose unions form an $\omega$-cover gives finite
subfamilies covering $X$. For $S_{\mathrm{fin}}(\Gamma, \Omega)$ and
$S_{\mathrm{fin}}(\Omega, \Omega)$, replace each $\mathcal{U}_n$ by the
increasing finite unions $W_{n,m} = \bigcup_{k \le m} U_{n,k}$ of a countable
subcover, which form a $\gamma$-cover (and hence an
[$\omega$-cover](gamma-and-omega-covers.md)); choosing a finite subfamily of
the $W_{n,m}$ at each $n$ whose union covers $X$ and taking the largest index
$m_n$ selected at each $n$ yields finite subfamilies
$\{U_{n,0}, \dots, U_{n, m_n}\} \subseteq \mathcal{U}_n$ covering $X$.
Consequently the non-Menger subspace of $\mathbb{R}$ of cardinality
$\mathfrak{d}$ fails all three remaining properties, giving all eight upper
bounds. $\blacksquare$
