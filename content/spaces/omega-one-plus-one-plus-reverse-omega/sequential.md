---
value: false
status: lean
lean: TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_sequentialSpace
---
Let $A$ be the set of countable ordinals. We show that $A$ is sequentially closed but not closed.

*$A$ is sequentially closed.* Let $(x_n)$ be a sequence in $A$ converging to a point $p$. The
countable set $\{x_n\}$ has an upper bound $b < \omega_1$, since a countable set of countable ordinals
has a countable supremum. The set $\{x : x \le b\}$ is closed, being the complement of an open ray,
and contains every $x_n$, so it contains $p$. Every point $x \le b$ is a countable ordinal, so
$p \in A$.

*$A$ is not closed.* The point $\omega_1$ is the least upper bound of $A$: it bounds $A$, every point
of $\omega^*$ lies above it, and no countable ordinal $\gamma$ bounds $A$, since $\gamma + 1 \in A$.
In the order topology the least upper bound of a nonempty set lies in its closure: a neighbourhood of
$\omega_1$ contains an interval $(\gamma, \omega_1]$ with $\gamma < \omega_1$, which contains
$\gamma + 1 \in A$. Since $\omega_1 \notin A$, the set $A$ is not closed. $\blacksquare$
