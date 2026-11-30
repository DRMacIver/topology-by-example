---
name: A continuous strictly increasing map between linearly ordered spaces is an embedding
kind: general
status: lean
lean: TopologyByExample.isInducing_of_strictMono_of_continuous
concerns:
  properties: [linearly-orderable]
---
## Statement

Let $X$ and $Y$ carry the order topologies of linear orders, and let $f : Y \to X$ be continuous and
strictly increasing. Then the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets
$U$ of $X$.

## Proof

Preimages of open sets are open, since $f$ is continuous. Conversely, the open rays of $Y$ form a
subbase of its topology, and they are preimages of open rays of $X$: since $f$ is strictly
increasing and the orders are linear, $f(y) > f(a)$ if and only if $y > a$, so
$\{y : y > a\} = f^{-1}(\{x : x > f(a)\})$, and likewise $\{y : y < a\} = f^{-1}(\{x : x < f(a)\})$.
Preimages commute with unions and finite intersections, so every open set of $Y$ is the preimage of
an open set of $X$. $\blacksquare$
