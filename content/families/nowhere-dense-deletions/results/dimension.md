---
name: 'Unbounded covering dimension'
order: 33
status: lean
lean: TopologyByExample.ThinDeletion.no_dimension
when: [polish, uncountable]
---
## Statement

For uncountable Polish $X$, the refinement $X_\kappa$ has
no [finite covering dimension](../../../properties/finite-dimensional.md).

## Proof

Fix $n\ge 0$. In a [nowhere dense Cantor copy](cantor.md)
$C\subseteq X$ choose $n+2$ pairwise disjoint countable
sets $D_i$, each dense in $C$ in the original topology.
This is possible successively, since every nonempty relatively
open set in $C$ is uncountable and $C$ has a countable base.

Put $U_i=X\setminus\bigcup_{j\ne i}D_j$. These sets form a
[refined open](closed-discrete.md) cover. In any open shrinking
$V_i\subseteq U_i$ still covering the space, we must have
$D_i\subseteq V_i$. By the [open difference formula](open-difference.md)
write $V_i=W_i\setminus N_i$ with $W_i$ originally open and
$N_i$ an allowed deletion. Each $W_i\cap C$ is dense and open
in $C$, so their finite intersection is nonempty. Thus
$\bigcap_i W_i$ is a nonempty original open set. It cannot
be covered by the nowhere dense sets $N_i$, and a point left
over belongs to all $n+2$ members of the shrinking. $\blacksquare$
