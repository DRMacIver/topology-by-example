---
name: "Splitting a discrete subset into closed discrete sets"
kind: general
concerns: {properties: [t1, discrete, sigma-locally-finite-network]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.closed_discrete_layers
---
## Statement

In a [$T_1$ space](../properties/t1.md) $X$ with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md),
each [discrete](../properties/discrete.md) subset $D$ is a
countable union of sets closed and discrete in $X$.

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each family
locally finite. Let $D_n$ consist of the points $x\in D$ for
which some $N\in\mathcal N_n$ has $N\cap D=\{x\}$.
Every $x\in D$ lies in some $D_n$, by applying the network
property to an open set isolating $x$ in $D$.

A neighbourhood meeting only finitely many members of
$\mathcal N_n$ meets $D_n$ in a finite set. Thus the singletons
of $D_n$ form a [locally finite family](locally-finite-singletons-closed-discrete.md)
and $D_n$ is closed and discrete. $\blacksquare$
