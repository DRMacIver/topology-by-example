---
name: 'T₁ spaces with σ-locally finite networks are D-spaces'
kind: implication
hypotheses: [t1, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.vanDouwen_of_t1_sigmaLocallyFiniteNetwork
---
## Statement

Every [$T_1$ space](../properties/t1.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Write the network as $\bigcup_{n\ge0}\mathcal B_n$, where each
$\mathcal B_n$ is locally finite. Let $N$ be a neighbourhood assignment.
Start with $K_0=\varnothing$. Having chosen $K_n$, put
$$
U_n=\bigcup_{y\in K_n}N(y).
$$
For each $B\in\mathcal B_n$, choose one $y\in B\setminus U_n$ with
$B\subseteq N(y)$ if possible. Adjoin all the chosen points to $K_n$
to form $K_{n+1}$.

The sets $U_n$ cover the space. Indeed, for any $x$, take
$B\in\mathcal B_n$ with $x\in B\subseteq N(x)$. If $x\notin U_n$,
a point is chosen for $B$, so $x\in B\subseteq U_{n+1}$.

Let $D=\bigcup_n K_n$. Each point $x$ has a neighbourhood $U_n$
meeting $D$ only in points of $K_n$, since later choices avoid $U_n$.
Only finitely many levels contributed to $K_n$. Local finiteness at each
level gives a smaller neighbourhood meeting $K_n$ in finitely many points.
By $T_1$ we can remove all of these points except $x$ itself. Thus
$D$ is closed discrete and its assigned neighbourhoods cover the space. $\blacksquare$
