---
name: The deleted square under an inducing surjection
kind: general
concerns: {properties: [lindelof-deleted-square, lindelof]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.inducing_iff
---
## Statement

Let $f:X\to Y$ be a surjection such that the open sets of $X$ are
exactly the preimages of open sets of $Y$. Write $E$ for the set of
points of $Y$ whose fibres contain at least two points.
Then $X$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) if and only if the following subspace of $Y^2$ is [Lindelöf](../properties/lindelof.md).
$$
(Y^2\setminus\Delta_Y)\cup\{(y,y): y\in E\}.
$$

## Proof

The map $f\times f$ induces the product topology, so its restriction
to the deleted square induces the subspace topology. Lindelöfness can
therefore be tested on the image, by pulling covers back and expressing
covers of the domain as preimages. Every pair of distinct points of $Y$
has a preimage off the diagonal. For a pair $(y,y)$ this holds exactly
when $y\in E$. $\blacksquare$
