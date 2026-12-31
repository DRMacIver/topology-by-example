---
name: 'Selection from countably compact neighbourhoods via a monotonically normal image'
kind: general
concerns:
  properties: [monotonically-normal, countably-compact, countable-tightness, strictly-frechet-urysohn, alpha-1]
status: lean
lean: TopologyByExample.AlphaMonotone.selection
---
## Statement

Suppose $Y$ admits a continuous injection into a
[monotonically normal](../properties/monotonically-normal.md)
space and every point of $Y$ has a
[countably compact](../properties/countably-compact.md) neighbourhood.
Then $Y$ has [$\alpha_1$](../properties/alpha-1.md).
If $Y$ also has [countable tightness](../properties/countable-tightness.md)
it is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

*Countable traces.* Fix $p\in Y$, a countably compact neighbourhood
$K$ of $p$ and a countable set $S\subseteq Y$. Put
$$
B=\{p\}\cup(S\cap K),\qquad C=K\cap\overline B.
$$
Here $C$ is the closure of $B$ in $K$, so is separable and countably
compact even if $K$ is not closed in $Y$. Restricting the injection
to $C$ shows that $C$ is
[first countable](monotone-normality-separable-countably-compact-injection.md).
Lift a countable local base at $p$ in $C$ to neighbourhoods in
$Y$, intersect with $K$ and take successive finite intersections.
The resulting decreasing neighbourhoods $U_n$ of $p$ have the
property that every neighbourhood of $p$ contains $S\cap U_n$ for
some $n$, since $S\cap K\subseteq C$.

*Amalgamation.* Given countably infinite sets $S_n$ converging to
$p$, use these neighbourhoods for $S=\bigcup_n S_n$. The set
$$
A=\bigcup_n(S_n\cap U_n)
$$
contains all but finitely many points of each $S_n$ and is countably
infinite. For a neighbourhood $W$ of $p$ take $m$ with
$S\cap U_m\subseteq W$. Only the first $m$ terms of the union can
contribute points outside $W$, each contributing finitely many.
Thus $A$ converges to $p$.

*Strict Fréchet selection.* Suppose $Y$ has countable tightness and
$p\in\overline{A_n}$ for each $n$. Choose countable $B_n\subseteq A_n$
with $p\in\overline{B_n}$, and use the trace construction for
$S=\bigcup_n B_n$. Choose $b_n\in B_n\cap U_n$. For $W$ and $m$ as
above, $b_n\in W$ for all $n\ge m$. $\blacksquare$
