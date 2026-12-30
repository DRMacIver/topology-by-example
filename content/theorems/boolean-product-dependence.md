---
name: Small coordinate sets determining maps on dense subspaces
kind: general
concerns: {properties: [t2, second-countable]}
status: lean
lean: TopologyByExample.StarUltrafilters.dependencies
---
## Statement

Let $e:X\to K\times 2^J$ have dense range and induce the topology
of $X$. Let $Y$ be Hausdorff, and let $\theta$ be infinite with
$|K|,w(Y)\le\theta$. For any continuous $f:X\to Y$ one can choose
$F\subseteq J$ of size at most $\theta$ so that $f(x)=f(y)$ whenever
$e(x)$ and $e(y)$ agree on $K$ and all the bits in $F$.

## Proof

Fix a base for $Y$ of size at most $\theta$. For each basic $B$ write
$f^{-1}B=e^{-1}U_B$ with $U_B$ open in the product. Take the union of
the [coordinate sets separating opens](boolean-product-open-support.md)
for all the $U_B$.

If $f(x)\ne f(y)$, take disjoint neighbourhoods $B,V$ of these values
with $B$ basic and $V$ open. Write $f^{-1}V=e^{-1}W$ with $W$ open.
The intersection $U_B\cap W$ is open and misses the dense range, so
is empty. The chosen coordinates distinguish $e(x)$ and $e(y)$. $\blacksquare$
