---
name: 'Spaces of maps from a $k$-Rothberger space to a finite discrete space have countable strong fan tightness'
kind: general
concerns:
  properties: [k-rothberger, finite, discrete, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.CompactDual.fan
---
## Statement

If $X$ is [$k$-Rothberger](../properties/k-rothberger.md) and $F$ is
finite and discrete, the [compact-open](../glossary/compact-open-topology.md)
space $C_k(X,F)$ has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $f\in\overline{A_n}$ for every $n$, where
$A_n\subseteq C_k(X,F)$. If $f$ belongs to some $A_n$, choose it
there and choose arbitrarily from the other nonempty sets.

Otherwise for each $n$ form the family of agreement sets
$$
\mathcal U_n=\{\{x\in X:g(x)=f(x)\}:g\in A_n\}.
$$
These sets are proper and open. Given compact $K\subseteq X$, the
[neighbourhood of agreement on $K$](compact-open-finite-agreement.md)
meets $A_n$. Thus $\mathcal U_n$ is a $k$-cover.

Choose one agreement set from each family so that the selected sets
form a $k$-cover. For each $n$ take $g_n\in A_n$ giving the selected
set. Every compact subset of $X$ is a set on which some $g_n$ agrees
with $f$, so the same neighbourhood base gives
$f\in\overline{\{g_n:n\in\mathbb N\}}$. $\blacksquare$
