---
name: 'Selections from countable neighbourhood bases on countable traces at infinity'
kind: general
concerns:
  properties: [countable-tightness, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.of_traces
---
## Statement

In the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ suppose the neighbourhood filter at $\infty$ has a countable
base on each countable subset.

Then each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

If $X^*$ has [countable tightness](../properties/countable-tightness.md)
then for any sets $A_n\subseteq X^*$ with $\infty\in\overline{A_n}$
we may choose $a_n\in A_n$ with $a_n\to\infty$.

## Proof

At ordinary points use the given selection property on the open
subspace $X$, discarding the added point from the given sets.
For countably infinite sets $S_n$ converging to $\infty$ take a
decreasing neighbourhood base $V_n$ on the trace $\bigcup_n S_n$.
Then $\bigcup_n(S_n\cap V_n)$ contains all but finitely many points
of each $S_n$ and converges to $\infty$. Indeed its part outside
$V_m$ is contained in $\bigcup_{n<m}(S_n\setminus V_m)$, a finite
union of finite sets. This satisfies all five selection requirements.

For the last assertion choose countable $B_n\subseteq A_n$ with
$\infty\in\overline{B_n}$. A decreasing base $V_n$ on the trace
$\bigcup_n B_n$ allows us to pick $a_n\in V_n\cap B_n$.
These points converge to $\infty$. $\blacksquare$
