---
name: A product of two nonempty spaces has a KC square iff both factors do
kind: transfer
operator: product
rule: iff-all
property: kc-square
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoreProductTransfers.kcSquare_prod
axioms: []
status: lean
lean: TopologyByExample.CoreProductTransfers.kcSquare_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ [has a KC square](../properties/kc-square.md) if and only if $X$ and $Y$ both have KC squares.

## Proof

*If $X$ and $Y$ have KC squares.* By the characterisation on the [KC square](../properties/kc-square.md) page, a space has a KC square if and only if every compact subspace of it is closed and Hausdorff. Let $K \subseteq X \times Y$ be compact. Its projections $K_1 = \pi_1(K) \subseteq X$ and $K_2 = \pi_2(K) \subseteq Y$ are compact, hence closed and Hausdorff in $X$ and $Y$ respectively. Therefore $K_1 \times K_2$ is closed in $X \times Y$ and Hausdorff, and $K \subseteq K_1 \times K_2$. As a compact subset of a Hausdorff space, $K$ is Hausdorff and closed in $K_1 \times K_2$, hence closed in $X \times Y$.

*If $X \times Y$ has a KC square.* Since $Y$ is nonempty, choose $y_0 \in Y$. The map $f : X \times X \to (X \times Y) \times (X \times Y)$ defined by $f(x_1, x_2) = ((x_1, y_0), (x_2, y_0))$ is a topological embedding. For any compact set $K \subseteq X \times X$, the image $f(K)$ is compact in $(X \times Y) \times (X \times Y)$, hence closed; therefore $K = f^{-1}(f(K))$ is closed in $X \times X$. So $X$ has a KC square. Exchanging the roles of $X$ and $Y$ gives the same for $Y$, using the nonemptiness of $X$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty and therefore has a KC square, whatever $X$ is.
