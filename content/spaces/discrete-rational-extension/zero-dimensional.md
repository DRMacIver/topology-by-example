---
value: true
status: lean
lean: TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
---
We show that the singletons of rationals and the intervals $(a, b)$ with $a < b$ rational are open
and closed, and that they form a base.

The space is Hausdorff, its topology being finer than the Euclidean one, so each singleton
$\{q\}$ is closed; it is open since $q$ is rational. An interval $(a, b)$ with rational endpoints is
Euclidean open, hence open. Its complement is $(-\infty, a) \cup (b, \infty) \cup \{a\} \cup \{b\}$,
the union of a Euclidean open set and two sets of rationals, so it is open, and $(a, b)$ is closed.

These sets form a base: a neighbourhood of a rational $q$ contains $\{q\}$, and a neighbourhood of
an irrational $x$ contains an interval $(x - \varepsilon, x + \varepsilon)$, which contains
$(a, b)$ for rationals $x - \varepsilon < a < x < b < x + \varepsilon$. $\blacksquare$
