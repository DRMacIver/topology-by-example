---
name: Directed ultrafilter limits and coherence of products
kind: general
status: lean
lean: TopologyByExample.coherentSpace_prod_of_directed_limits
concerns:
  properties: [coherent, alexandrov]
---
## Statement

Suppose that whenever an ultrafilter on $X$ converges both to $a$ and
to $c$, it also converges to a point lying in every neighbourhood of
$a$ and in every neighbourhood of $c$. If $Y$ is a
[coherent](../properties/coherent.md) [Alexandrov](../properties/alexandrov.md)
space, then $X\times Y$ is coherent.

## Proof

First, $Y$ has the same property of ultrafilter limits as $X$.
Write $N_b$ for the least open neighbourhood of $b\in Y$. It is
saturated and compact, since every open set containing $b$ contains
$N_b$. If an ultrafilter converges to $b$ and $d$, it contains
$N_b\cap N_d$. Coherence makes this intersection compact, so the
ultrafilter has a limit in it.

Now let $K,L$ be compact saturated subsets of the product. Any
ultrafilter containing $K\cap L$ has a limit $(a,b)$ in $K$ and
a limit $(c,d)$ in $L$. Its first projection converges to both
$a$ and $c$, and its second to both $b$ and $d$. Choose a limit in
each factor as above. The resulting pair is a limit of the original
ultrafilter and belongs to every open neighbourhood of each of
$(a,b)$ and $(c,d)$, by the open rectangle basis. Since $K$ and
$L$ are saturated, this pair lies in both. Thus $K\cap L$ is compact.
$\blacksquare$
