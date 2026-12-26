---
name: Countable Hausdorff feebly compact spaces have dense isolated points
kind: implication
hypotheses: [countable, t2, feebly-compact]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.FeeblyCompactSpace.dense_isolated
---
## Statement

In a [countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[feebly compact](../properties/feebly-compact.md) space the isolated points are dense.

## Proof

Suppose there is a nonempty open set $U_0$ containing no isolated point.
Enumerate the space as $x_0,x_1,\ldots$, allowing repetitions.
Given a nonempty open $U_n\subseteq U_0$, take $y\in U_n$ different from $x_n$.
This is possible since $U_n$ cannot be a singleton.
Separate $x_n$ and $y$ by disjoint open neighbourhoods $V_n$ and $W_n$.
Put $U_{n+1}=U_n\cap W_n$.

Now $V_n$ misses all the $U_m$ for $m>n$.
Thus no point has every neighbourhood meeting infinitely many of the $U_m$,
contradicting feeble compactness. $\blacksquare$
