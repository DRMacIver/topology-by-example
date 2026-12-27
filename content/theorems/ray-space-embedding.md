---
name: Order embeddings and ray spaces
kind: general
concerns: {operators: [ray-resolution]}
status: lean
lean: TopologyByExample.RayResolution.isEmbedding_relabel_iff
---
## Statement

For a function $f:X\to Y$ the map of
[ray spaces](../operators/ray-resolution.md) sending $(p,t)$
to $(f(p),t)$ is a topological embedding if and only if $f$
is an order embedding for the orders on labels.

## Proof

*From a topological embedding.* Injectivity on points at height
one gives injectivity of $f$. By
[continuity](ray-space-relabel.md) it preserves strict order.
If $f(p)<f(q)$, the images of $(q,1/(n+1))$ converge to the
image of $(p,1)$. The inverse on the image is continuous, so
the original sequence converges to $(p,1)$, giving $p<q$ by
the same sequence test.

*From an order embedding.* The inverse image of $B(f(p),V,d)$
is exactly $B(p,V,d)$. Indeed the only label mapping to $f(p)$
is $p$, and the labels mapping strictly above $f(p)$ are precisely
those strictly above $p$. The map is continuous and injective
and these equalities give continuity of its inverse on the image.
$\blacksquare$
