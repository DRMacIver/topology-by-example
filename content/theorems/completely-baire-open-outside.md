---
name: Complete Baireness from a subspace and open neighbourhoods
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.of_open_outside
---
## Statement

Let $X$ be a [completely Baire](../properties/completely-baire.md)
subspace of $Y$. If every point of $Y\setminus X$ has a completely Baire
open neighbourhood in $Y$, then $Y$ is completely Baire.

## Proof

Let $F$ be closed in $Y$ and $U$ a nonempty open subset of $F$.
We show that $U$ contains a nonempty open Baire subspace.

If $U\subseteq X$, then $U$ is open in $F\cap X$, which is Baire
because it is closed in $X$. Thus $U$ itself is Baire.
Otherwise take a completely Baire open neighbourhood $V$ of a point
of $U\setminus X$. Now $F\cap V$ is Baire, so its nonempty open
subspace $U\cap V$ is Baire and is open in $U$.

A space meagre in itself has every open subspace meagre in itself,
by restricting a countable cover by nowhere dense sets. Hence $U$
is of second category. The [local Baire criterion](baire-of-open-second-category.md)
shows that $F$ is Baire. $\blacksquare$
