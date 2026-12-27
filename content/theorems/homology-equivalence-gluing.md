---
name: Gluing homology equivalences over open covers
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.HomologyIso.of_cover
---
## Statement

Let $X=U\cup V$ and $Y=S\cup T$ be open covers. Suppose a continuous
map $f:X\to Y$ takes $U$ into $S$ and $V$ into $T$. Fix a commutative
ring $R$. If all three maps
$$
U\longrightarrow S,\qquad V\longrightarrow T,\qquad
U\cap V\longrightarrow S\cap T
$$
induce isomorphisms on singular homology over $R$ in all degrees,
then so does $f$.

## Proof

In positive degrees the hypotheses give both
[injectivity](mayer-vietoris-injective.md) and
[surjectivity](mayer-vietoris-surjective.md) by comparison of the
Mayer–Vietoris sequences.

In degree zero $H_0(X;R)$ is the quotient of $H_0(U;R)\oplus H_0(V;R)$
by the image of $H_0(U\cap V;R)$ under the pair of inclusions, with
a minus sign on the second. The same presentation holds for $Y$.
The isomorphism of the direct sums carries the first relation
submodule onto the second by naturality and the isomorphism on the
intersection. Hence the induced map of quotients is an isomorphism.
$\blacksquare$
