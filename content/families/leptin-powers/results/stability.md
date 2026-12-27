---
name: 'Stability of products with Leptin powers'
order: 11
status: lean
lean: TopologyByExample.Leptin.stable
---
## Statement

Let $X$ admit a
[presentation by a proper map](../../../theorems/proper-countable-network-presentations.md)
and let $\kappa$ be infinite. Suppose $f:X\times Y\to T$ is
continuous and onto and $i:T\to Z$ is a continuous injection into
a Urysohn space of weight at most $\kappa$. Then $T$ has a network
of size at most $\kappa$.

## Proof

The product is [Lindelöf](lindelof-product.md). Take the
[determining columns](columns.md) $A$ for $i\circ f$.
By injectivity, $f$ is still onto when restricted to $X\times Y_A$,
where $Y_A$ consists of the arrays supported on these columns.
Indeed, truncating an array to $A$ preserves the value.

A network for $Y_A$ is obtained by prescribing whole rows on any
finite set of rows. There are at most $\kappa$ such prescriptions.
Write $X$ as a continuous image of $F$ with a proper map $p:F\to M$
to a space with a countable network. The product
$p\times\operatorname{id}_{Y_A}$ is proper with target having a
network of size at most $\kappa$. Apply the
[network lemma](../../../theorems/proper-maps-image-networks.md)
to the resulting surjection $F\times Y_A\to T$. $\blacksquare$
