---
name: Proper inverse images of Lindelöf Σ-spaces
kind: general
concerns: {properties: [lindelof-sigma]}
status: lean
lean: TopologyByExample.LindelofSigma.preimage
---
## Statement

Suppose $f:X\to Y$ is continuous and closed with compact fibres.
If $Y$ is a [Lindelöf Σ-space](../properties/lindelof-sigma.md), so is $X$.

## Proof

A compact set $K$ in $Y$ has compact preimage. Indeed, given an open
cover of the preimage, choose for each $y\in K$ a finite subfamily
covering the fibre above $y$. Its union $U$ contains the preimage of the
open neighbourhood $Y\setminus f[X\setminus U]$ of $y$. Finitely many
such neighbourhoods cover $K$.

Take inverse images both of the compact cover and of its countable family
$\mathcal N$. Whenever $f^{-1}[K]$ lies in an open set $W$, find
$N\in\mathcal N$ with $K\subseteq N\subseteq Y\setminus f[X\setminus W]$.
Then $f^{-1}[K]\subseteq f^{-1}[N]\subseteq W$. $\blacksquare$
