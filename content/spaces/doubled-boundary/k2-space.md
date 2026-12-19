---
value: true
status: lean
lean: TopologyByExample.DoubledBoundary.two
lean_proof: TopologyByExample.DoubledBoundary.two required_pos_ch
---
Let $U\subseteq X$ have open preimage under every continuous map from
a compact Hausdorff space. Write $W=U\cap Y$ and $B=U\cap\mathbb N$.

The map $q:K\to V$ in the [construction of $f$](results/attaching-map.md)
is open. If an open subset of $K$ contains either limit, its image
contains all but finitely many natural numbers. Hence the product
map $q^{\omega_1}:K^{\omega_1}\to Y$ is a continuous open surjection,
as one sees on basic open sets. Its domain is compact Hausdorff.
Composing with the inclusion of $Y$ in $X$ shows that the preimage
of $W$ is open, so $W$ is open.

Define $g:\beta\mathbb N\to X$ by sending the principal ultrafilter
at $n$ to $n$ and every free ultrafilter $p$ to $f(p)$. To verify
continuity, let $O$ be open in $X$. At every free $p\in g^{-1}(O)$
the set
$$
f^{-1}(O\cap Y)\cap\widehat{O\cap\mathbb N}
$$
is an open neighbourhood of $p$ contained in $g^{-1}(O)$. Principal
ultrafilters are isolated.

Since $\beta\mathbb N$ is compact Hausdorff, $g^{-1}(U)$ is open. If
$p$ is free and $f(p)\in W$, take $C\in p$ with
$\widehat C\subseteq g^{-1}(U)$. Considering principal ultrafilters
gives $C\subseteq B$, so $B\in p$. This proves that $U$ is open.
$\blacksquare$
