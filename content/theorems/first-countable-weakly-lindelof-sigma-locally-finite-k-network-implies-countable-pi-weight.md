---
name: Countable π-weight from a σ-locally finite $k$-network in a first countable weakly Lindelöf space
kind: implication
hypotheses: [first-countable, weakly-lindelof, sigma-locally-finite-k-network]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.countablePiWeight_of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md)
[weakly Lindelöf](../properties/weakly-lindelof.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
has [countable π-weight](../properties/countable-pi-weight.md).

## Proof

Write the network as a union of locally finite families $\mathcal N_n$.
Fix $x\in U$ with $U$ open. We first show that some finite union of
network members inside $U$ is a neighbourhood of $x$.

Choose a decreasing neighbourhood base $(V_n)$ at $x$ inside $U$, with
$V_n$ meeting only finitely many members of the first $n+1$ families.
If no finite union works, choose $x_n\in V_n$ outside every member
of these families contained in $U$. Then $x_n\to x$, so finitely
many network members inside $U$ cover this sequence and its limit.
They all belong to the first $n+1$ families for some $n$, contradicting
the choice of $x_n$.

Now discard the nowhere dense network members. Only countably many
members remain in each family. Indeed, the interiors of the closures
form a locally finite family of open sets. Cover the space by open
sets each meeting only finitely many of those interiors. A countable
subfamily with dense union meets every nonempty interior.

Take all nonempty interiors of finite unions of the remaining network
members. They form a countable π-base. In fact, each nonempty open $U$
contains a finite union of original network members with nonempty
interior. Removing the closures of the discarded members from this
interior leaves a nonempty open set covered by the remaining members
of the finite family. $\blacksquare$
