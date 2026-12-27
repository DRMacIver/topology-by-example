---
name: 'Character below the continuum'
order: 21
status: lean
lean: TopologyByExample.ThinDeletion.character_lower
when: [polish, uncountable, below-continuum]
---
## Statement

If $X$ is uncountable Polish and $\kappa<\mathfrak c$,
then $\chi(X_\kappa)\ge\mathfrak c$.

## Proof

Suppose the character is smaller. Let $\mu<\mathfrak c$
be its maximum with $\lambda$. In a
[nowhere dense Cantor copy](cantor.md) $F$ choose
$p\in F$ with [large traces](condensation.md) for $\mu$.
Shrink a refined local base at $p$ to basic neighbourhoods
$V_i\setminus N_i$. Their number is at most $\mu$, so
$|\bigcup_iN_i|\le\mu$.

For each member $U$ of a countable original local base at
$p$, choose $y_U\in U\cap(F\setminus\{p\})$ outside
$\bigcup_i N_i$. The countable set $D$ of these points
is an allowed deletion. Every $V_i$ contains some $U$, so
$V_i\setminus N_i$ contains $y_U$. No member of the proposed
local base lies inside the neighbourhood $X\setminus D$. $\blacksquare$
