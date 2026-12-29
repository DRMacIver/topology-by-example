---
name: 'Interiors of singleton saturations from a σ-locally finite network'
kind: general
concerns: {properties: [sigma-locally-finite-network, almost-p-space]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.interior_saturation
---
## Statement

Let $X$ have a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
and let $x\in X$. If every $G_\delta$ set containing $x$ has nonempty
interior, then so does the *saturation* $K(x)$ of $\{x\}$, the
intersection of all open neighbourhoods of $x$.

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$
locally finite. In each network member $N$ that is not contained in
$K(x)$, choose $p_N\in N\setminus K(x)$. Some neighbourhood of $x$
misses $p_N$, so $x\notin\overline{\{p_N\}}$.

Let $F_n$ be the union of the closures of the chosen singletons in
level $n$. Each point has an open neighbourhood meeting only finitely
many members of $\mathcal N_n$. Such a neighbourhood can meet
$\overline{\{p_N\}}$ only if it contains $p_N$. Thus $F_n$ is locally
a finite union of closed sets, so it is closed.

The $G_\delta$ set $X\setminus\bigcup_n F_n$ contains $x$. Its
interior $W$ is therefore nonempty. Each network member contained
in $W$ lies in $K(x)$, since otherwise $W$ would contain its chosen
point. These network members cover $W$, giving $W\subseteq K(x)$.
$\blacksquare$
