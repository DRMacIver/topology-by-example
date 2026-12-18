---
name: Coherence of a product of a KC space and a coherent Alexandrov space
kind: transfer
operator: product
clauses:
  - [~arg1.kc-space, ~arg2.alexandrov, ~arg2.coherent, result.coherent]
  - [~arg1.alexandrov, ~arg1.coherent, ~arg2.kc-space, result.coherent]
status: lean
lean: TopologyByExample.coherentSpace_prod_of_kc_alexandrov
lean_proof: >-
  ⟨fun hk ha hc ↦ @TopologyByExample.coherentSpace_prod_of_kc_alexandrov X Y _ _ hk ha hc,
  fun ha hc hk ↦ @TopologyByExample.coherentSpace_prod_of_alexandrov_kc X Y _ _ ha hc hk⟩
---
## Statement

The [product](../operators/product.md) of a [KC](../properties/kc-space.md)
space and a [coherent](../properties/coherent.md)
[Alexandrov](../properties/alexandrov.md) space is coherent.

## Proof

Write $X$ for the KC space and $Y$ for the Alexandrov space. Let $K,L$
be compact saturated subsets of $X\times Y$ and let $\mathcal F$ be
an ultrafilter containing $K\cap L$. It has a limit $(x,b)$ in $K$.

We claim that $\mathcal F$ also has a limit in $L$ with first coordinate
$x$. The fibre $L\cap(\{x\}\times Y)$ is compact since the compact
singleton $\{x\}$ is closed in $X$. If no point of the fibre is a limit,
we can cover it by finitely many open sets outside $\mathcal F$.
Deleting their union from $L$ leaves a compact set still belonging
to $\mathcal F$. Its projection to $X$ is compact, hence closed, and
misses $x$. This contradicts convergence of the projected ultrafilter
to $x$.

Choose such a limit $(x,d)$ in $L$. The least open neighbourhoods
$N_b,N_d$ of $b,d$ are saturated and compact, since any open set
containing either point contains its least open neighbourhood.
By coherence $N_b\cap N_d$ is compact. The projection of $\mathcal F$
to $Y$ contains this intersection and thus has a limit $y$ there.
Now $(x,y)$ is a limit of $\mathcal F$ and belongs to every open
neighbourhood of each of $(x,b)$ and $(x,d)$. Saturation puts $(x,y)$
in $K\cap L$, proving compactness. Interchanging the factors gives
the other order. $\blacksquare$
