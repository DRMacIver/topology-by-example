---
name: Open maps from subspaces with full projections
kind: general
concerns: {properties: [compact, star-compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.open_fst
---
## Statement

Let $K$ be a topological space, $J$ a set and $2=\{0,1\}$ the discrete
space. Let $X$ carry the topology induced by a map $e:X\to K\times 2^J$.
If $e(X)$ projects onto $K\times 2^F$ for every $F$ of size at most
some infinite cardinal $\lambda$, then the first coordinate map $X\to K$
is open.

## Proof

For each open $U$ in the product the image of $e^{-1}(U)$ under the
first coordinate map is exactly the projection of $U$. Indeed, given
$(k,b)\in U$, choose a basic box in $U$ about this point. Some point of
$e(X)$ agrees with $(k,b)$ on $K$ and the finitely many bits defining
the box. This gives the reverse inclusion. Projections of open sets in
a product are open, and all open sets of $X$ arise as $e^{-1}(U)$. $\blacksquare$
