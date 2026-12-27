---
name: Testing an ω-cover on a countable part of one summand
kind: general
concerns: {properties: [strategically-rothberger, omega-lindelof]}
status: lean
lean: TopologyByExample.SelectionPrinciples.omega_test_sum
---
## Statement

Suppose $X$ is [strategically Rothberger](../properties/strategically-rothberger.md)
and $Y$ is [ω-Lindelöf](../properties/omega-lindelof.md).
Given an open $\omega$-cover $\mathcal U$ of the [sum](../operators/sum.md)
$X\sqcup Y$, there are a countable $D\subseteq X$ and a map
$q:X\sqcup Y\to D\sqcup Y$ such that the open sets $V$ with
$q^{-1}(V)\subseteq U$ for some $U\in\mathcal U$ form an $\omega$-cover
of $D\sqcup Y$.

## Proof

The [sum is ω-Lindelöf](sum-strategic-omega-selection.md), so retain a
countable $\omega$-subcover $\mathcal T$. Apply the
[countable test theorem](strategically-rothberger-countable-open-tests.md)
to the traces on $X$ of all members of $\mathcal T$. Send each $x$ to a
point of $D$ given by that theorem and fix $Y$ pointwise.

For $U\in\mathcal T$, the trace $V$ of $U$ on $D\sqcup Y$ satisfies
$q^{-1}(V)\subseteq U$. These traces cover every finite subset, since
$\mathcal T$ does. No open set satisfying the preimage condition can be
the whole space, since every member of $\mathcal U$ is proper. $\blacksquare$
