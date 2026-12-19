---
name: Weak bases and $\alpha_1$ in locally Hausdorff spaces
kind: implication
hypotheses: [weakly-first-countable, locally-hausdorff]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.alpha_of_local
lean_proof: "@TopologyByExample.WeakLimits.alpha_of_local X t h1 h2"
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space is [$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix a decreasing weak base $B_n(x)$. Suppose an infinite set $S$
converges to $x$ but $T=S\setminus B_k(x)$ is infinite. Choose an open
Hausdorff neighbourhood $H$ of $x$. The sets $B_n(y)\cap H$ for $y\in H$
form a weak base on $H$. Indeed, openness in $H$ implies openness in
$X$, and conversely the weak base test inside $H$ implies the test in
$X$ by taking a later basic set contained in $H$.

Now $T\cap H$ is infinite. The [simultaneous limits lemma](weak-base-many-limits.md)
in $H$ gives an infinite subset converging to a second point there.
Disjoint neighbourhoods of the two limits cannot both contain all but
finitely many points of this subset.

Thus for countably infinite sets $S_n$ converging to $x$, the union
$\bigcup_n(S_n\cap B_n(x))$ contains all but finitely many points of
each $S_n$. This countably infinite union converges to $x$. Indeed,
every neighbourhood of $x$ contains some $B_k(x)$, so misses points
only from the first $k$ pieces and only finitely many from each. $\blacksquare$
