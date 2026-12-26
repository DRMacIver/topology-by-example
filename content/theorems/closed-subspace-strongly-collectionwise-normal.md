---
name: Closed subspaces inherit strong collectionwise normality
kind: general
status: lean
lean: TopologyByExample.StronglyCollectionwiseNormalSpace.of_closedEmbedding
concerns:
  properties: [strongly-collectionwise-normal]
---
## Statement

If $f:Y\to X$ is a closed embedding and $X$ is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md),
then $Y$ is strongly collectionwise normal.

## Proof

Identify $Y$ with its closed image. Extend a neighbourhood $R$ of the
diagonal in $Y^2$ to $X^2$ by adding every pair with at least one
coordinate outside $Y$. This is a neighbourhood of the diagonal. At a
point of $X\setminus Y$ use the square of that open set. At $y\in Y$
choose a relatively open neighbourhood $U$ with $U^2\subseteq R$.
For any open $V$ in $X$ with $V\cap Y=U$, the square $V^2$ lies in
the extension.

Choose a diagonal neighbourhood $S$ in $X^2$ whose composite with
itself lies in the extension. Restricting $S$ to $Y^2$ gives a diagonal
neighbourhood whose composite with itself lies in $R$. $\blacksquare$
