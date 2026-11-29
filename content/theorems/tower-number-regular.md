---
name: The tower number is a regular cardinal
kind: general
status: lean
lean: TopologyByExample.isRegular_towerNumber
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1(d), p. 116", note: "𝔱 is regular"}
---
## Statement

The [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak{t}$ is a regular
cardinal: it is infinite, and its initial ordinal (the least ordinal of
cardinality $\mathfrak{t}$) has cofinality $\mathfrak{t}$, that is, it is not the
supremum of fewer than $\mathfrak{t}$ smaller ordinals.

## Proof

Let $\tau$ be the least ordinal that indexes a tower $(T_\alpha)_{\alpha < \tau}$,
so that $\mathfrak{t} = |\tau|$. It is infinite, since
[the tower number is uncountable](tower-number-uncountable.md).

*A cofinal subfamily of a tower is a tower.* Let $C \subseteq \tau$ be cofinal:
every $\alpha < \tau$ has some $\gamma \in C$ with $\alpha \le \gamma$. The family
$(T_\gamma)_{\gamma \in C}$ is strictly almost decreasing, as a subfamily. If an
infinite $S$ were almost contained in every $T_\gamma$, $\gamma \in C$, then for
$\alpha < \tau$ and $\gamma \in C$ with $\alpha \le \gamma$, the set
$S \setminus T_\alpha \subseteq (S \setminus T_\gamma) \cup (T_\gamma \setminus T_\alpha)$
would be finite, so $S$ would be a pseudo-intersection of the tower, which is
impossible. So $(T_\gamma)_{\gamma \in C}$ is a tower,
indexed by the well-ordered set $C$.

*$\tau$ is regular.* Let $\kappa = \operatorname{cf}(\tau)$, the least order type
of a cofinal subset of $\tau$, and choose a cofinal $C \subseteq \tau$ of order
type $\kappa$. Reindexing the tower $(T_\gamma)_{\gamma \in C}$ along the order
isomorphism between $\kappa$ and $C$ gives a tower indexed by the ordinal
$\kappa$, so $\tau \le \kappa$ by the choice of $\tau$. Always
$\operatorname{cf}(\tau) \le \tau$, so $\tau = \operatorname{cf}(\tau)$.

By the theorem that
[the least ordinal that indexes a tower is the initial ordinal of the tower number](tower-length-initial-ordinal.md),
$\tau$ is the initial ordinal of $\mathfrak{t}$, and its cofinality is $\tau$, of
cardinality $\mathfrak{t}$.
$\blacksquare$
