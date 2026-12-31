---
name: 'Selection when countable sets have countably many sequential limits'
kind: general
concerns:
  properties: [weakly-first-countable, alpha-4, alpha-1, countable-fan-tightness, strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.RadialMore.Weak.of_countable_limits
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md).
Suppose that for every countable $C\subseteq X$ the set $s(C)$ of all
limits of sequences in $C$ is countable. Then
[$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_1$](../properties/alpha-1.md), and
[countable fan tightness](../properties/countable-fan-tightness.md)
implies [strict Fréchet–Urysohn selection](../properties/strictly-frechet-urysohn.md).

## Proof

*The fourth $\alpha$-property.* Fix a countable subspace $C$.
Use the [countable family of witnesses](weak-base-sequential-closure-witnesses.md)
$\mathcal L$ for $C$ and $V_n=X$. At $x\in C$ take the traces of this
family on $C$, together with the trace of the intersection $K$ of all
open neighbourhoods of $x$.

Let $U$ be open in $X$ with $x\in U$, and let $S\subseteq C$ be
infinite and converge to $x$. If $S\cap K$ is infinite the trace of
$K$ suffices. Otherwise $S\setminus K$ is still infinite and converges
to $x$, so $x\in\overline{S\setminus K}$. A witness from $\mathcal L$
lies inside $U$ and meets $S\setminus K$ infinitely often.

Thus each point of $C$ has a countable family of sets witnessing
convergence to it. Since $\alpha_4$ passes to subspaces, the
[selection theorem for such families](alpha-4-countable-cs-star-no-separation.md)
gives $\alpha_1$ on $C$. Take for $C$ the union of the given rows
and their common limit to obtain $\alpha_1$ on $X$.

*Fan tightness.* For every such $C$ the
[trace of each neighbourhood filter](weak-base-fan-trace.md)
has a countable base, again using $V_n=X$. Now suppose
$x\in\overline{A_n}$ for every $n$. Repeating one row in the fan
condition gives countable tightness, so we can choose countable
$C_n\subseteq A_n$ retaining $x$ in the closure. Use a decreasing base
$W_n$ on $C=\bigcup_n C_n$ at $x$. Choose $a_n\in W_n\cap C_n$.
Then $a_n\to x$. $\blacksquare$
