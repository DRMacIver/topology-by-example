---
name: 'Closure by sequences of length $\omega_1$'
order: 7
status: lean
lean: TopologyByExample.ThinBranch.closure_profile
---
## Statement

Every point in the closure of a subset $D\subseteq G$ is the limit
of an $\omega_1$-sequence in $D$. The tightness of $G$ is $\aleph_1$.

## Proof

For $x\in\overline D$, choose $x_\alpha\in D$ for $\alpha<\omega_1$
agreeing with $x$ on $x\cup\bigcup_{\beta<\alpha}x_\beta$. This
test is [countable](supports.md). Each coordinate outside $x$ now
occurs at most once, and all coordinates of $x$ occur throughout.
Thus every countable test is eventually satisfied.

This bounds tightness above. Countable sets are closed in a
Hausdorff P-space, so countable tightness would make every set
closed, contrary to the [absence of isolated points](../values/isolated.md). $\blacksquare$
