---
value: true
status: lean
lean: instance
---
Let $\mathcal U$ be an [ultrafilter](../../glossary/filter-and-ultrafilter.md)
on the space of chains. Put
$$
C=\{t\in T:K_t\in\mathcal U\}.
$$
The set $C$ is downward closed because $s\le t$ implies
$K_t\subseteq K_s$. Any two nodes in $C$ belong to a common chain,
since their two sets of chains have nonempty intersection. Thus $C$
is a point of the space.

If $C$ omits $t$, then $X\setminus K_t\in\mathcal U$. If $C$ meets
level $\alpha$ at $t$, then $K_t\subseteq H_\alpha$, so
$H_\alpha\in\mathcal U$. Every subbasic neighbourhood of $C$ therefore
belongs to $\mathcal U$, which proves convergence to $C$. $\blacksquare$
