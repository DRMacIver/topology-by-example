---
value: true
status: lean
lean: TopologyByExample.NegativeSplit.generated
---
## Proof

Suppose the inverse image of $U\subseteq X$ under every continuous
map from a compact Hausdorff space is open. Applying the hypothesis
to the identity from the [compact](../split-compactum/compact.md)
[Hausdorff](../split-compactum/t2.md) space $K$ shows that $U$ is
open in $K$.

If $x\in U$ and $y$ lies in every neighbourhood of $x$ in $X$, then
$y\in U$. Indeed, the map on $\{0\}\cup\{1/n:n\ge1\}$ taking $0$
to $x$ and all other points to $y$ is continuous, so the inverse
image of $U$ must be open at zero.

Take $x\in U\cap R$. Each $y\notin U$ therefore has $y_i=1$ for
some $i$ with $x_i=0$. These positive coordinate sets are open in
$K$ and cover the compact set $K\setminus U$. A finite subcover
gives finitely many negative tests whose intersection is a
neighbourhood of $x$ in $X$ contained in $U$. The remaining points
of $U$ are isolated, so $U$ is open in $X$. $\blacksquare$
