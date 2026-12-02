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

For each nonzero countable limit ordinal $\alpha$, let $R_\alpha$ be the range
of a strictly increasing sequence cofinal in $\alpha$.
The principle $\clubsuit^*$ asserts that these sequences can be chosen so that,
for every uncountable $A\subseteq\omega_1$, the set
$$
\{\alpha<\omega_1:A\cap R_\alpha\text{ is cofinal in }\alpha\}
$$
contains a closed unbounded subset of $\omega_1$.
