---
name: Rothberger finite powers of the generic Luzin set
kind: general
status: lean
lean: TopologyByExample.GenericLuzinSpace.rothberger_finite_power
axioms:
- ch
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: Theorem 2.12 in the preprint
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every finite power of the [generic Luzin set](../spaces/generic-luzin-set/index.md) is [Rothberger](selection-principles.md).

## Proof

We show that the constructed set $H \subseteq \mathbb{R}$ satisfies
$S_1(\Omega, \Omega)$ for arbitrary open $\omega$-covers.

Given any open $\omega$-cover $\mathcal{U}$ of $H$, we first extract a
countable $\omega$-subcover. For each $k \ge 1$, every $k$-tuple
$(x_1, \dots, x_k) \in H^k$ has finite coordinate set $\{x_1, \dots, x_k\}$
contained in some $U \in \mathcal{U}$, so $\{U^k : U \in \mathcal{U}\}$ is an
open cover of $H^k$. Because $H^k$ is a subspace of $\mathbb{R}^k$, it is
second countable and hence Lindelöf, so $\{U^k : U \in \mathcal{U}\}$ has a
countable subcover $\{U^k : U \in \mathcal{U}_k\}$. The countable union
$\mathcal{U}' = \bigcup_{k \ge 1} \mathcal{U}_k$ is then a countable
$\omega$-subcover of $\mathcal{U}$ (every nonempty finite subset of $H$ lies in
some member of $\mathcal{U}'$, and any member covers $\emptyset$).

Given a sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of open $\omega$-covers
of $H$, replace each $\mathcal{U}_n$ by a countable $\omega$-subcover
$\mathcal{U}'_n$, and write each member of $\mathcal{U}'_n$ as $H \cap V$ for
an open set $V \subseteq \mathbb{R}$. Applying the
[diagonal selection property](../spaces/generic-luzin-set/results/selection.md)
of $H$ picks one such ambient open set $V_n$ from each $n$ so that every finite
subset of $H$ lies in some $V_n$. Intersecting with $H$ yields $H \cap V_n \in \mathcal{U}_n$
forming an $\omega$-cover of $H$, establishing $S_1(\Omega, \Omega)$. By the
[finite-power theorem for $\omega$-selection](omega-selection-finite-powers.md),
every finite power $H^n$ is Rothberger. $\blacksquare$
