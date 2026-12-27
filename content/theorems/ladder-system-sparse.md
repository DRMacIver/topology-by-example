---
name: 'A stationary set with few accumulation points of each square term'
kind: general
status: lean
lean: TopologyByExample.LadderSystems.Square.stationary_sparse
---
## Statement

Let $(C_\gamma)_{\gamma<\omega_2}$ satisfy the conditions of
[closure-free square](../axioms/square-omega-one.md). There is a
stationary set $S\subseteq\omega_2$ of ordinals of countable
cofinality such that for each $\gamma$ at most one
$\alpha\in S\cap\gamma$ is approached from below by $C_\gamma$.

## Proof

The ordinals $\alpha<\omega_2$ of countable cofinality are
[stationary](ladder-system-countable-limits.md). At each such $\alpha$
the set $C_\alpha$ is countable. Indeed, take an increasing sequence
cofinal in $\alpha$ and choose in $C_\alpha$ a point at least as
large as each successive term. The strict initial segments ending
at the chosen points are countable and cover $C_\alpha$.

The order types of these $C_\alpha$ are thus all below $\omega_1$.
One order type occurs on a stationary set $S$, since the union of
$\aleph_1$ nonstationary subsets of $\omega_2$ is nonstationary.

If $\alpha<\beta<\gamma$ are both approached from below by
$C_\gamma$, coherence gives
$C_\alpha=C_\gamma\cap\alpha$ and $C_\beta=C_\gamma\cap\beta$.
Some point of $C_\gamma$ lies strictly between $\alpha$ and $\beta$.
Hence $C_\alpha$ is a proper initial segment of $C_\beta$.
Their order types differ, so they cannot both have indices in $S$. $\blacksquare$
