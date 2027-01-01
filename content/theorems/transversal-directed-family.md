---
name: 'Localisation and a small non-null set give ideals and strips for a common grid'
kind: general
status: lean
lean: TopologyByExample.Alpha.RandomPrinciples.family
---
## Statement

Assume the following four hypotheses.

1. There is a family $D\subseteq\mathcal P(\mathbb N)$ with
   [arithmetic closure, domination and localisation](transversal-directed-events.md).
2. The [continuum](../axioms/continuum-aleph-two.md) is $\aleph_2$.
3. The [bounding number](bounding-dominating-splitting-numbers.md)
   satisfies $\aleph_1<\mathfrak b$.
4. The [uniformity number of the null ideal](transversal-directed-ideals.md)
   satisfies $\operatorname{non}(\mathcal N)=\aleph_1$.

Then there is a family $(\mathcal J_i)_{i\in I}$ of
[groupwise dense ideals directed modulo finite sets for families
of size below $\mathfrak b$](transversal-directed-bounds.md)
on $\mathbb N$, indexed by a set of size $\aleph_1$, with
intersection equal to the ideal of finite sets. For each $i$ there
exists a sequence $(L_{i,\xi})_{\xi<\mathfrak b}$ in $\mathcal J_i$
with $E\subseteq^*L_{i,\xi}$ for each $E\in\mathcal J_i$ and all
sufficiently large $\xi$ depending on $E$. There also exist
[strips and test indices](transversal-directed-strips.md)
satisfying the three strip conditions and both cofinality requirements.

## Proof

Choose $D$ by the first hypothesis. The
[construction from a non-null set](transversal-directed-ideals.md)
applies with the remaining three hypotheses and gives the ideals.

The [bounds on the bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
give
$$
 \aleph_1<\mathfrak b\le\mathfrak d\le\mathfrak c=\aleph_2 .
$$
Hence $\mathfrak b=\mathfrak d=\mathfrak c$. The equality
$\mathfrak b=\mathfrak c$ gives the
[sequences of upper bounds](transversal-directed-bounds.md) for
the ideals. The equality $\mathfrak b=\mathfrak d$ gives the
[two cofinal families of strips](transversal-directed-strips.md).
$\blacksquare$

A [single countable transitive model of ZFC](transversal-directed-model.md)
witnesses the four hypotheses together.
