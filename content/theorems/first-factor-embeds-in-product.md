---
name: A space embeds in its product with a space as a horizontal slice
kind: general
status: lean
lean: isEmbedding_prodMkLeft
concerns:
  operators: [product]
---
## Statement

Let $X$ and $Y$ be spaces and let $y_0 \in Y$. Then the map
$e : X \to X \times Y$, $e(x) = (x, y_0)$, is an embedding: it is injective, and
the open sets of $X$ are exactly the preimages $e^{-1}(W)$ of the open sets $W$
of $X \times Y$.

## Proof

The map $e$ is injective, since its first coordinate is $x$. It is continuous,
since both of its coordinates are, so the preimage of an open set is open.
Conversely, an open set $U \subseteq X$ is the preimage $e^{-1}(U \times Y)$ of
the open set $U \times Y$. $\blacksquare$
