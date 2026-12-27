---
name: Continuous maps into regular spaces
order: 5
when: [large-open-sets]
status: lean
lean: TopologyByExample.CountableDeletion.continuous_iff
---
## Statement

Suppose every nonempty open set of $X$ is uncountable. For any
[regular](../../../properties/regular.md) space $Y$, a map $f:X'\to Y$
is continuous if and only if the same map $X\to Y$ is continuous.

## Proof

*Continuity on $X$ gives continuity on $X'$.* The identity $X'\to X$
is continuous, so compose with it.

*Continuity on $X'$ gives continuity on $X$.* Given $x\in X$ and a
neighbourhood $W$ of $f(x)$, take a closed neighbourhood $K$ of $f(x)$
contained in $W$. The preimage $f^{-1}K$ is a closed neighbourhood of
$x$ in $X'$. Take an open neighbourhood $V$ of $x$ in $X$ for which
$V\setminus f^{-1}K$ is countable. Every point of $V$ lies in the
closure of $f^{-1}K$ in $X'$, since each basic neighbourhood at that
point meets $V$ uncountably. Thus $V\subseteq f^{-1}K\subseteq f^{-1}W$,
giving continuity at $x$ in the original topology. $\blacksquare$
