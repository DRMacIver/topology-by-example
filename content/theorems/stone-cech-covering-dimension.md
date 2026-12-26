---
name: An upper bound on covering dimension under Stone–Čech compactification
kind: general
concerns: {properties: [normal, finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.coveringDimLe_stoneCech
---
## Statement

If a [normal](../properties/normal.md) space $X$ has
[covering dimension](../properties/finite-dimensional.md) at most $n$,
then its [Stone–Čech compactification](../glossary/stone-cech-compactification.md)
also has covering dimension at most $n$.

## Proof

Write $j:X\to\beta X$ for the canonical map. Given a finite open cover
$(U_i)$ of $\beta X$, choose an open cover $(W_i)$ with
$\overline{W_i}\subseteq U_i$. Such a shrinking in a normal space is
obtained one member at a time, keeping that member's closure inside
the original set while covering the closed set missed by all the others.

Shrink $(j^{-1}(W_i))$ to an open cover $(V_i)$ of $X$ of multiplicity
at most $n+1$. Shrink again to an open cover $(T_i)$ with
$\overline{T_i}\subseteq V_i$. The closed sets
$$
K_i=\overline{j(\overline{T_i})}
$$
cover $\beta X$ because their finite union contains the dense set $j(X)$.
Also $K_i\subseteq\overline{W_i}\subseteq U_i$.

If $n+2$ of the $K_i$ had a common point, the corresponding
$\overline{T_i}$ would have a common point by the
[finite intersection theorem](stone-cech-finite-closed-intersection.md).
This would contradict the multiplicity bound on $(V_i)$.
Now [expand the closed family](normal-open-swelling.md) to open sets
inside the corresponding $U_i$ with multiplicity at most $n+1$.
$\blacksquare$
