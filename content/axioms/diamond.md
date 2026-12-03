---
name: Diamond on the first uncountable ordinal
abbreviation: '$\diamondsuit$'
negation: '$\diamondsuit$ fails'
consistency: 'Diamond holds in the constructible universe; its negation follows from the failure of CH. Both are consistent relative to ZFC.'
lean: TopologyByExample.OrdinalCombinatorics.Diamond
references:
- {source: jensen-1972-fine-structure, locator: "Lemma 6.5, pp. 293–294", note: "consistency: diamond holds in the constructible universe"}
- {source: godel-1940, locator: "the constructible universe", note: "consistency of constructibility relative to ZFC"}
- {source: cohen-1963, locator: "parts I and II", note: "consistency of the negation: the failure of CH implies the failure of diamond, since diamond implies CH"}
---
## Statement

A subset of $\omega_1$ is *closed unbounded* (or *club*) if it is unbounded in
$\omega_1$ and contains the supremum of every nonempty bounded subset. A subset
of $\omega_1$ is *stationary* if it meets every club subset of $\omega_1$.

The **diamond principle** $\diamondsuit$ states that there is a sequence
$(D_\alpha)_{\alpha < \omega_1}$ with $D_\alpha \subseteq \alpha$ for each
$\alpha < \omega_1$ such that, for every $A \subseteq \omega_1$, the set
$$
\{\alpha < \omega_1 : D_\alpha = A \cap \alpha\}
$$
is stationary in $\omega_1$.

It implies the [continuum hypothesis](ch.md), since
[diamond implies the continuum hypothesis](../theorems/diamond-implies-ch.md).
