---
name: The neighbourhood game in nodec spaces with only finite discrete subspaces
kind: implication
hypotheses: [nodec, no-infinite-discrete-subspace]
conclusion: w-space
status: lean
lean: TopologyByExample.NodecSpace.wSpace
---
## Statement

Every [nodec](../properties/nodec.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is a [$W$-space](../properties/w-space.md).

## Proof

Fix $x$. There are [countably many](no-infinite-discrete-subspace-implies-countable-regular-opens.md)
and hence [finitely many](finite-regular-open-algebra.md) regular open
sets. Let $W$ be the intersection of all regular open neighbourhoods
of $x$. This open neighbourhood is almost contained in every
neighbourhood $V$ of $x$. Indeed, taking an open neighbourhood
$U\subseteq V$, we have
$$
W\setminus V\subseteq\operatorname{int}\overline U\setminus U
\subseteq\partial U.
$$
The boundary is nowhere dense, hence [discrete](nodec-iff-nowhere-dense-discrete.md)
and therefore finite.

At each round play $W$ minus all previous replies that some
neighbourhood of $x$ omits. This is a neighbourhood because only
finitely many replies have been made. For each neighbourhood $V$,
the replies outside it lie in the finite set $W\setminus V$ and
each can occur only once. The replies therefore converge to $x$.
$\blacksquare$
