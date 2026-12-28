---
name: First-countable subspaces are countable
order: 4
status: lean
lean: TopologyByExample.CountableDeletion.Moore.countable_of_firstCountable
---
## Statement

Every first-countable subspace of Moore's $L$-space is countable.

## Proof

Let $A$ be an uncountable subspace. By
[hereditary Lindelöfness](../hereditarily-lindelof.md), some $x\in A$
has only uncountable neighbourhoods in $A$. Otherwise countable open
sets would cover $A$ and countably many of them would suffice.

Suppose $(U_n)$ is a countable neighbourhood base at $x$ in $A$.
Each $U_n$ has [dense image](dense-projections.md) at all but countably
many circle coordinates. Choose $\alpha<\omega_1$ outside the union of
these countably many exceptional sets. Take a proper closed arc in the
circle with $p_x(\alpha)$ in its interior. Its preimage under the
$\alpha$-coordinate restricted to $A$ is a neighbourhood of $x$.
It contains no $U_n$, since their projections are dense in the circle.
$\blacksquare$
