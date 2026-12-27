---
name: 'Approaching a closure point by an ω₁-sequence'
order: 22
status: lean
lean: TopologyByExample.RankedSigma.closure_sequence
---
## Statement

Let $\mathcal F$ be any family of countable subsets of a set,
with the topology of agreement on countable tests. If $D\subseteq
\mathcal F$ and $x\in\overline D$ then some sequence
$(x_\xi)_{\xi<\omega_1}$ in $D$ converges to $x$.

## Proof

At stage $\xi$ choose $x_\xi\in D$ agreeing with $x$ on
$$
x\cup\bigcup_{\eta<\xi}x_\eta.
$$
This test is countable since $\xi$ is countable.

Fix a countable test $K$. For each member of $K$ appearing in
some $x_\xi$ record its first appearance. All these ordinals
are bounded strictly below some $\delta<\omega_1$.
For $\xi\ge\delta$, all members of $K$ that ever appear
are tested at stage $\xi$. Those that never appear are absent
from $x$ as well, since $x$ itself is tested at every stage.
Thus $x_\xi\cap K=x\cap K$ for every $\xi\ge\delta$. $\blacksquare$
