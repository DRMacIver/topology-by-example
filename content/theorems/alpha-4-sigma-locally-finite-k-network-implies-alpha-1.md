---
name: From $\alpha_4$ to $\alpha_1$ with a σ-locally finite $k$-network
kind: implication
hypotheses: [alpha-4, sigma-locally-finite-k-network]
conclusion: alpha-1
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.alphaOne
lean_proof: "@TopologyByExample.SigmaLocallyFiniteKNetwork.alphaOne X t h1 h2"
---
## Statement

Every [$\alpha_4$](../properties/alpha-4.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix $x$. Call a set absorbing at $x$ if it contains the intersection $P$
of all neighbourhoods of $x$ and contains all but finitely many points
of each countably infinite set converging to $x$. We first construct a
decreasing sequence of absorbing sets $B_n(x)$ such that every
neighbourhood of $x$ contains one of them.

Write the network as a union of locally finite families $\mathcal N_i$.
Given an open neighbourhood $U$ of $x$, let $V_n$ be the union of all
members of $\mathcal N_0,\ldots,\mathcal N_n$ contained in $U$. Every
compact subset of $U$ lies in $V_n$ for all sufficiently large $n$, by
the finite covering property of the network. This applies to $P$, since
any open set covering $x$ covers $P$.

If no $V_n$ is absorbing, then for each sufficiently large $n$ there is a
countably infinite set $S_n\subseteq U\setminus V_n$ converging to $x$.
By $\alpha_4$ some countably infinite set $A\subseteq\bigcup_n S_n$
converges to $x$ and meets infinitely many $S_n$. But $\{x\}\cup A$ is a
compact subset of $U$, so eventually $A\subseteq V_n$, a contradiction.

For each $i$ fix, independently of $U$, a neighbourhood $W_i$ of $x$
meeting only finitely many members of $\mathcal N_i$. In an absorbing
$V_n$ keep only the members from each layer $i$ that meet $W_i$. Their
union still contains $V_n\cap\bigcap_{i\le n}W_i$, so is absorbing.
These finite unions come from a single countable list. Enumerate the
absorbing ones, repeating if necessary, and take successive finite
intersections to obtain the promised $B_n(x)$.

Given countably infinite sets $T_n$ converging to $x$, put
$$T=\bigcup_n(T_n\cap B_n(x)).$$
This countably infinite set contains all but finitely many points of
each $T_n$. Every neighbourhood of $x$ contains all but finitely many
pieces of the union in full and misses only finitely many points of
each remaining piece. Thus $T$ converges to $x$. $\blacksquare$
