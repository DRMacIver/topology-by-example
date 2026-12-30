---
name: 'A free idempotent ultrafilter on finite sums'
kind: general
concerns:
  properties: [compact, t2]
status: lean
lean: TopologyByExample.PlanarLipschitz.idempotent_finite_sums
references:
  - {source: fernandez-breton-ultrafilters-ramsey, locator: "Lemma 15", note: "the Ellis–Numakura lemma, with the minimal subsemigroup argument"}
---
## Statement

For a sequence $a=(a_j)_{j\ge0}$ of positive integers write
$\operatorname{FS}(a)$ for the sums $\sum_{j\in J} a_j$ over
nonempty finite sets of indices $J$.
There is a free ultrafilter $p$ on $\mathbb N$, that is, one
containing no finite set, which contains $\operatorname{FS}(a)$ and
is *idempotent*, meaning $p+p=p$, where
$$
B\in p+q
\quad\Longleftrightarrow\quad
\{m:\{n:m+n\in B\}\in q\}\in p.
$$

## Proof

Give the ultrafilters the [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) topology with basic clopen sets
$\widehat B=\{p:B\in p\}$. Indeed, the ultrafilter axioms give
closed conditions on characteristic functions in the compact
cube $\{0,1\}^{\mathcal P(\mathbb N)}$, each condition involving
only finitely many coordinates. The formula defines an ultrafilter
because taking the set of $m$ in the display preserves intersections
and complements. Applying the formula twice gives associativity,
since either order tests $i+j+k\in B$ with the same three nested
ultrafilter quantifiers. Each translation $p\mapsto p+q$ is
continuous by the displayed formula.

Write $S_k=\operatorname{FS}((a_j)_{j\ge k})$. The intersection
$L=\bigcap_k\widehat{S_k}$ is nonempty compact by nesting.
It is a subsemigroup. Indeed, for each $m\in S_k$, choose a sum
representing $m$ and take $\ell$ larger than every index used.
Then $m+S_\ell\subseteq S_k$, which gives $S_k\in p+q$
for $p,q\in L$.

By compactness and Zorn's lemma choose a minimal nonempty compact
subsemigroup $T$ of $L$. For $p\in T$, the set $T+p$ is again
such a subsemigroup, hence equals $T$. Consequently
$\{q\in T:q+p=p\}$ is a nonempty compact subsemigroup, also equal
to $T$. Thus $p+p=p$.

The only principal idempotent is the one at zero, since
$m+m=m$ forces $m=0$. As $0\notin S_0$, our $p$ is free.
$\blacksquare$
