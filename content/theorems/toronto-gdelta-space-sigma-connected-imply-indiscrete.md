---
name: 'σ-connected Toronto spaces whose closed sets are $G_\delta$ are indiscrete'
kind: implication
hypotheses: [toronto, gdelta-space, sigma-connected]
conclusion: indiscrete
status: lean
lean: TopologyByExample.TorontoSpace.indiscrete_of_sigma
---
## Statement

Every [σ-connected](../properties/sigma-connected.md)
[Toronto space](../properties/toronto.md) in which [every closed set is a $G_\delta$](../properties/gdelta-space.md)
is [indiscrete](../properties/indiscrete.md).

## Proof

Suppose $X$ were a counterexample. It is
[$R_0$](gdelta-space-implies-r0.md), so the
[countable case](countable-r0-not-indiscrete-implies-not-sigma-connected.md)
is impossible and $X$ is uncountable. It is
[$T_0$](infinite-toronto-not-t0-implies-indiscrete.md)
and hence $T_1$. Since $X$ is
[connected](sigma-connected-implies-connected.md), it has no isolated points.
Thus each [proper closed subset](toronto-small-closed.md) has cardinality
less than $\kappa=|X|$.

Fix $x\in X$ and cover $X\setminus\{x\}$ by a sequence of closed sets
$F_n$. Recursively choose disjoint closed sets $D_n$ avoiding $x$ with
$|D_n|>|F_n|$. Indeed, $\{x\}$ and the earlier sets have closed union of
size less than $\kappa$. Its complement has size $\kappa$ and is a
countable union of closed sets. If each of these had size at most
$|F_n|$, the complement would have size at most
$\max(\aleph_0,|F_n|)<\kappa$. Take a larger one for $D_n$.

Now $|\bigcup_n D_n|=\sum_n |D_n|\ge\sum_n |F_n|\ge\kappa$.
By the Toronto property this union is homeomorphic to $X$. The
nonempty closed pieces $D_n$ contradict σ-connectedness. $\blacksquare$
