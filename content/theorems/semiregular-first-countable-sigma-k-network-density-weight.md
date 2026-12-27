---
name: A weight bound for semiregular first countable spaces with a σ-locally finite $k$-network
kind: implication
hypotheses: [semiregular, first-countable, sigma-locally-finite-k-network, density-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.weight_of_semiregular
---
## Statement

Every [semiregular](../properties/semiregular.md)
[first countable](../properties/first-countable.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
and [density at most $\mathfrak c$](../properties/density-at-most-c.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. From the network
discard the nowhere dense members. The remaining family $\mathcal P$
has size at most $\mathfrak c$. Indeed, in each locally finite layer
the closures are still locally finite. Each remaining member has a
point of $D$ in the interior of its closure, and each such point
belongs to only finitely many closures in the layer.

For $x$ in an open set $U$ there is a finite union of network members
contained in $U$ and containing an open neighbourhood $V$ of $x$.
This follows from first countability and the $k$-network condition
as in the [countable π-base argument](first-countable-weakly-lindelof-sigma-locally-finite-k-network-implies-countable-pi-weight.md).
Remove the discarded members from this finite family. The remaining
union $A$ contains a dense subset of $V$, since only finitely many
nowhere dense sets have been removed. Thus
$$
x\in V\subseteq\operatorname{int}\overline A
\subseteq\operatorname{int}\overline U.
$$
For regular open $U$ the last set is $U$. Since these $U$ form a
base, so do the interiors of the closures of all finite unions of
members of $\mathcal P$. There are at most $\mathfrak c$ of them. $\blacksquare$
