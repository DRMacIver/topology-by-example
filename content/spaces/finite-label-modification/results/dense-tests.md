---
name: Continuum many disjoint dense Gδ sets
status: lean
lean: TopologyByExample.SpreadClosure.Tagged.disjoint_dense_gdelta
order: 2
---
## Statement

There are $\mathfrak c$ pairwise disjoint dense $G_\delta$ subsets.

## Proof

Write $f:X\to 2^{\mathbb N}$ for the restricted projection. Each
layer in the original $X$ is dense and countably compact. Its image
in Cantor space is dense and countably compact, hence closed. Thus
every binary sequence occurs at every label. Also, by irreducibility
of the projection from the absolute, each nonempty open set of $X$
contains the inverse image of some nonempty open set of Cantor space.

For $u\in 2^{\mathbb N}$ put
$$G_u=\bigcap_{n\in\mathbb N}\{x:n\in\ell(x)\ \text{or}\ f(x)(n)=u(n)\}.$$
Each term is open in the refined topology. To meet a nonempty
slice $V_{\ge p}$, choose a binary sequence whose entire fibre
is in $V$ and which agrees with $u$ outside a finite initial
segment. This is possible since a nonempty open set in Cantor
space can constrain only finitely many bits on some cylinder inside
it. Realise the chosen sequence at a label containing $p$ and all
indices of the initial segment. This gives density since every
nonempty open set contains a [slice](../../../theorems/modified-layers-local-pi-bases.md).

Finally partition $\mathbb N$ into infinitely many infinite sets.
Take the continuum many $u$ that are constant on each part.
Two distinct such sequences disagree infinitely often, so no finite
label permits a point to belong to both tests. $\blacksquare$
