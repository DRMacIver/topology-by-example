---
name: 'A σ-locally finite $\pi$-base from a $k$-network'
kind: implication
hypotheses: [first-countable, sigma-locally-finite-k-network]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.piBase
---
## Statement

Every [first countable](../properties/first-countable.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Write the network as a union of locally finite families $\mathcal N_i$,
and set $\mathcal C_n=\bigcup_{i\le n}\mathcal N_i$. For each $n$ take
the open sets
$$V(\mathcal F)=\operatorname{int}\bigcup\mathcal F$$
for finite $\mathcal F\subseteq\mathcal C_n$ minimal under inclusion
subject to $V(\mathcal F)\ne\varnothing$.

Each point has an open neighbourhood $W$ meeting only finitely many
members of $\mathcal C_n$. If $W$ meets $V(\mathcal F)$, the members
of $\mathcal F$ meeting $W$ cover the nonempty open set
$W\cap V(\mathcal F)$. By minimality these must be all the members
of $\mathcal F$. There are only finitely many choices for such a
family, proving local finiteness at each $n$.

To see that these sets form a $\pi$-base, fix a point $x$ in a
nonempty open set $U$ and choose a decreasing countable neighbourhood
base $W_n$ at $x$ inside $U$. Suppose no finite union of network
members inside $U$ is a neighbourhood of $x$. For each $n$ take an
open neighbourhood $O_n$ of $x$ meeting only finitely many members of
$\mathcal C_n$. Choose $x_n\in W_n\cap O_n$ outside all the members
of $\mathcal C_n$ contained in $U$. This is possible because only
finitely many of them meet $O_n$.

Now $x_n\to x$. The sequence and its limit form a compact subset
of $U$, covered inside $U$ by finitely many network members. All
of these belong to some $\mathcal C_n$, contradicting the choice
of $x_n$. Thus some finite union inside $U$ has nonempty interior.
Reduce the family to one minimal with this property to obtain the
required $V(\mathcal F)\subseteq U$. $\blacksquare$
