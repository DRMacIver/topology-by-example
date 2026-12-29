---
name: Continuous maps are constant on all but countably many tips
order: 3
status: lean
lean: TopologyByExample.LuzinTraces.Family.constant_off_countable
---
## Statement

Let $X$ be the Ψ-space of any family satisfying the
[two conditions](../index.md), and let $Y$ be a second countable
Hausdorff space. For every continuous $f:X\to Y$ there is a
countable $E\subseteq\omega_1$ such that the values $f(p_i)$
for $i\notin E$ are all equal.

## Proof

Fix a countable base for $Y$. For each basic open set $B$ put
$I_B=\{i:f(p_i)\in B\}$. Let $E$ be the union of the countable
sets among the $I_B$. Then $E$ is countable.

If $i,j\notin E$ and $f(p_i)\ne f(p_j)$, choose disjoint basic open
neighbourhoods of these values. Their inverse images are disjoint
open sets, each containing uncountably many tips. This contradicts
[the restriction on disjoint open sets](disjoint-open-sets.md).
$\blacksquare$
