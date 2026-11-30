---
name: A space embeds in its product with a space as a vertical slice
kind: general
status: lean
lean: isEmbedding_prodMkRight
concerns:
  operators: [product]
---
## Statement

Let $X$ and $Y$ be spaces and let $x_0 \in X$. Then the map
$e : Y \to X \times Y$, $e(y) = (x_0, y)$, is an embedding: it is injective, and
the open sets of $Y$ are exactly the preimages $e^{-1}(W)$ of the open sets $W$
of $X \times Y$.

## Proof

The map $e$ is injective, since its second coordinate is $y$. It is continuous,
since both of its coordinates are, so the preimage of an open set is open.
Conversely, an open set $V \subseteq Y$ is the preimage $e^{-1}(X \times V)$ of
the open set $X \times V$. $\blacksquare$
