---
name: Club and stationary sets
aliases: [club, closed unbounded, stationary set, Pressing Down Lemma, "Fodor's lemma"]
topics: [set-theory-and-cardinals, order-and-domain]
summary: Closed unbounded (club) subsets and stationary subsets of an ordinal of uncountable cofinality, together with Fodor's Pressing Down Lemma.
---
## Definition

Let $\kappa$ be a limit [ordinal](ordinal-and-cofinality.md) of uncountable cofinality (most commonly $\kappa = \omega_1$).

- A subset $C \subseteq \kappa$ is **closed unbounded** (abbreviated **club**) in $\kappa$ if $C$ is cofinal in $\kappa$ (unbounded) and closed in the [order topology](order-topology.md) on $\kappa$ (that is, whenever $\lambda < \kappa$ is a limit ordinal and $C \cap \lambda$ is cofinal in $\lambda$, then $\lambda \in C$).
- A subset $S \subseteq \kappa$ is **stationary** in $\kappa$ if $S \cap C \ne \emptyset$ for every club subset $C \subseteq \kappa$.

## The club filter and Fodor's lemma

For any regular uncountable cardinal $\kappa$, the intersection of fewer than $\kappa$ club subsets of $\kappa$ is again club, so the supersets of club sets form a $\kappa$-complete filter (the *club filter*) on $\kappa$. Stationary sets are precisely the subsets of $\kappa$ that are positive with respect to the club filter.

A function $f : S \to \kappa$ on a subset $S \subseteq \kappa$ is *regressive* if $f(\alpha) < \alpha$ for all nonzero $\alpha \in S$. **Fodor's Pressing Down Lemma** states that if $\kappa$ is a regular uncountable cardinal and $f : S \to \kappa$ is regressive on a stationary set $S \subseteq \kappa$, then $f$ is constant on some stationary subset $S' \subseteq S$.

Club and stationary sets are fundamental in set-theoretic topology, for instance in proving that [$\omega_1$](../spaces/omega-one/index.md) is not [paracompact](../properties/paracompact.md), and in formulating combinatorial principles such as [$\diamondsuit$](../axioms/diamond.md) and [club guessing](../axioms/club-guessing-star.md).
