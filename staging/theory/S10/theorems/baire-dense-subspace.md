---
name: A space with a dense Baire subspace is a Baire space
kind: general
status: lean
lean: TopologyByExample.baireSpace_of_dense
concerns:
  properties: [baire]
---
## Statement

Let $D$ be a dense subset of a space $X$ that is a [Baire space](../properties/baire.md) in the
subspace topology. Then $X$ is a Baire space.

## Proof

Let $G_0, G_1, \dots$ be dense open subsets of $X$. Each $G_n \cap D$ is open in $D$. It is dense
in $D$: a nonempty set open in $D$ has the form $W \cap D$ with $W$ open in $X$; then $W$ is
nonempty, so $W \cap G_n$ is a nonempty open set, which meets the dense set $D$, and
$W \cap G_n \cap D \subseteq (W \cap D) \cap (G_n \cap D)$. Since $D$ is a Baire space,
$\bigcap_n (G_n \cap D)$ is dense in $D$. A set dense in $D$ is dense in $X$, since $D$ is dense
in $X$: a nonempty open set $W$ of $X$ meets $D$, so $W \cap D$ is a nonempty open set of $D$,
which meets the set. So $\bigcap_n G_n$, which contains $\bigcap_n (G_n \cap D)$, is dense in $X$.
$\blacksquare$
