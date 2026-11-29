---
name: The least ordinal that indexes a tower is the initial ordinal of the tower number
kind: general
status: lean
lean: TopologyByExample.ord_towerNumber
---
## Statement

Let $\tau$ be the least ordinal that indexes a
[tower](../axioms/tower-number-aleph-one.md). Then $\tau$ is the least ordinal of
cardinality $\mathfrak{t}$.

## Proof

By definition $\mathfrak{t} = |\tau|$. Let $\kappa$ be the least ordinal of
cardinality $\mathfrak{t}$; then $\kappa \le \tau$. Fix a tower
$(T_\alpha)_{\alpha < \tau}$ and a bijection $g : \kappa \to \tau$. We show that
$\tau \le \kappa$.

Let $R$ be the set of $\xi < \kappa$ such that $g(\eta) < g(\xi)$ for every
$\eta < \xi$. The map $g$ is increasing on $R$. Its image $C = g(R)$ is cofinal
in $\tau$: for $\alpha < \tau$, let $\xi$ be the least ordinal with
$g(\xi) \ge \alpha$, which exists since $g$ is surjective; every $\eta < \xi$ has
$g(\eta) < \alpha \le g(\xi)$, so $\xi \in R$.

The family $(T_\gamma)_{\gamma \in C}$ is a tower indexed by the well-ordered set
$C$. It is strictly almost decreasing, as a subfamily of a tower. If an infinite $S$
were a pseudo-intersection of it, then for $\alpha < \tau$ and $\gamma \in C$ with
$\alpha \le \gamma$ the set
$S \setminus T_\alpha \subseteq (S \setminus T_\gamma) \cup (T_\gamma \setminus T_\alpha)$
would be finite, so $S$ would be a pseudo-intersection of the tower, which is
impossible.

The set $C$ is order-isomorphic, through $g$, to $R \subseteq \kappa$, and a
subset of an ordinal is order-isomorphic to an ordinal $\rho \le \kappa$.
Reindexing the tower $(T_\gamma)_{\gamma \in C}$ along these isomorphisms gives a
tower indexed by $\rho$, so $\tau \le \rho \le \kappa$ by the choice of $\tau$.
$\blacksquare$

In particular, since [the tower number is uncountable](tower-number-uncountable.md),
$\tau = \omega_1$ if $\mathfrak{t} = \aleph_1$, and $\tau > \omega_1$ otherwise.
