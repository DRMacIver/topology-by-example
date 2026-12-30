---
name: Locally contractible products with finitely many exceptions
kind: general
concerns: {properties: [locally-contractible, contractible]}
status: lean
lean: TopologyByExample.LocalHomotopy.localContractible_product_iff
---
## Statement

Let $(X_i)_{i\in I}$ be [locally contractible](../properties/locally-contractible.md)
spaces with nonempty product. The product is locally contractible if
and only if all but finitely many $X_i$ are [contractible](../properties/contractible.md).

## Proof

If the product is locally contractible, choose a point $x$, a contractible
open set $U$ containing it, and a basic open box $B$ with $x\in B\subseteq U$.
For every coordinate $i$ unrestricted in $B$, vary just $x_i$ and keep all
other coordinates fixed. This embeds $X_i$ in $B$ and projection onto
coordinate $i$ is a left inverse on $U$. The contraction of $U$ therefore
induces a contraction of $X_i$. This direction only uses the existence of
one contractible neighbourhood.

Conversely, take a basic open box at a point $x$. Include in its finite
support all the indices of noncontractible factors. For each index in the
enlarged support, shrink the corresponding open set to a contractible
open neighbourhood of $x_i$. All remaining coordinates are unrestricted
and their spaces are contractible. The new box contracts by running
the contractions simultaneously in every coordinate. The homotopy is
continuous by the product topology. $\blacksquare$
