---
name: Not regular at the added point
status: lean
lean: TopologyByExample.AlteredLongRay.not_regular_at_infty
order: 1
---
## Statement

The set $A = \{(\beta, 0) : \beta < \omega_1\}$ is closed in $X$ and does not contain $\infty$, and
every open set containing $A$ meets every open set containing $\infty$.

## Proof

The complement of $A$ is $U_0$, which is open, so $A$ is closed; and $\infty \notin A$. Let $V
\supseteq A$ and $W \ni \infty$ be open. Then $W$ contains some $U_\gamma$. The set $V \cap L$ is open
in $L$ and contains $(\gamma, 0)$, so it contains an interval $[(\gamma, 0), u)$ with
$u > (\gamma, 0)$. A point $q$ strictly between $(\gamma, 0)$ and $\min(u, (\gamma, \tfrac12))$ has
the form $(\gamma, t)$ with $t > 0$, so $q \in V \cap U_\gamma \subseteq V \cap W$. $\blacksquare$
