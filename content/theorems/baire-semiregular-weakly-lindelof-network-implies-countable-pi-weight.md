---
name: Countable π-weight from a σ-locally finite network in a weakly Lindelöf semiregular Baire space
kind: implication
hypotheses: [baire, semiregular, weakly-lindelof, sigma-locally-finite-network]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.NetworkPiBase.countablePiWeight
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md)
[semiregular](../properties/semiregular.md) [Baire](../properties/baire.md)
space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [countable π-weight](../properties/countable-pi-weight.md).

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$
locally finite. Replace each $A\in\mathcal N_n$ by
$V_A=\operatorname{int}\overline A$ and discard the empty sets.
Each resulting family is locally finite, since an open set meeting
$\overline A$ meets $A$. Hence each family is countable. Indeed,
cover the space by open sets each meeting only finitely many members
of the family. Countably many of these open sets have dense union,
so together they meet every member.

To see that the resulting countable family is a π-base, let $U$ be
nonempty and open. Take a nonempty regular open $W\subseteq U$.
Some $y\in W$ lies off the boundaries of all the $\overline A$.
Indeed, for each $n$ the union of these boundaries over $\mathcal N_n$
is closed and nowhere dense by local finiteness, so the Baire property
applies. Choose a network member $A$ with $y\in A\subseteq W$.
Then $y\in V_A\subseteq\operatorname{int}\overline W=W\subseteq U$. $\blacksquare$
