---
name: With a σ-locally finite network all points outside countably many locally finite sets are limits of injective sequences
kind: general
concerns:
  properties: [sigma-locally-finite-network, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.NodecOrbit.Network.most
---
## Statement

Let $X$ have a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
There are sets $D_n\subseteq X$ such that each point of $X$ has
a neighbourhood meeting $D_n$ in a finite set, for each fixed $n$.
Every point outside $\bigcup_nD_n$ is the limit of an
[injective sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Write the network as a union of locally finite layers. Let
$\mathcal A_n(x)$ consist of the members from levels $0$ through $n$
that contain $x$. Put
$$
D_n=\{x:\bigcap\mathcal A_n(x)\text{ is finite}\},
$$
taking the empty intersection to be $X$.

Near each point only finitely many network members from levels up to
$n$ occur. In such a neighbourhood only finitely many values of
$\mathcal A_n(x)$ are possible. Each value with finite intersection
accounts for only finitely many points. This gives the assertion
about $D_n$.

If $x$ lies in none of these sets, choose $x_n$ from
$\bigcap\mathcal A_n(x)$ avoiding the finitely many previous choices.
Every neighbourhood of $x$ contains a network member about $x$,
and all terms from that member's level onwards lie in it. $\blacksquare$
