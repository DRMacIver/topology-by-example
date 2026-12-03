---
name: Club guessing with cofinal intersections
abbreviation: '$\clubsuit^*$'
consistency: 'This principle follows from diamond-star, which holds in the constructible universe, and is consistent relative to ZFC.'
lean: TopologyByExample.OrdinalCombinatorics.ClubGuessingStar
references:
- {source: good-1996-dowker-manifolds, locator: "Section 1, p. 2", note: "consistency: constructibility implies diamond-star, which implies this principle"}
- {source: godel-1940, locator: "the constructible universe", note: "consistency of constructibility relative to ZFC"}
---
## Statement

A subset of $\omega_1$ is *closed unbounded* (or *club*) if it is unbounded in
$\omega_1$ and contains the supremum of every nonempty bounded subset. A subset
$S$ of a nonzero limit ordinal $\alpha$ is *cofinal* in $\alpha$ if every
$\beta < \alpha$ satisfies $\beta < \gamma$ for some $\gamma \in S$.

The **club-guessing principle $\clubsuit^*$** states that one can assign to each
nonzero countable limit ordinal $\alpha < \omega_1$ the range $R_\alpha$ of a
strictly increasing sequence $(\beta_n)_{n \in \mathbb{N}}$ cofinal in $\alpha$,
so that for every uncountable set $A \subseteq \omega_1$ the set
$$
\{\alpha < \omega_1 : \alpha \text{ is a nonzero limit ordinal and } A \cap R_\alpha \text{ is cofinal in } \alpha\}
$$
contains a closed unbounded subset of $\omega_1$.
