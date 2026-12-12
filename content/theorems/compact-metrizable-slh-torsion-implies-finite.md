---
name: Compact metrizable strongly locally homogeneous spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses: [compact, metrizable, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_compact_metrizable_slh_torsion
---
## Statement

Every [compact](../properties/compact.md) [metrizable](../properties/metrizable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space
with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. Compactness gives a nonisolated point $p$, since
otherwise the singletons would form an open cover with no finite subcover.
We will find a homeomorphism $f$ with $f^n(p)\ne p$ for every $n\ge 1$.

*The space of homeomorphisms.* Fix a compatible metric on $X$ and give
$C(X,X)$ the uniform metric. It is complete since $X$ is complete.
Identify each homeomorphism $f$ with $(f,f^{-1})$ in $C(X,X)^2$, equipped
with the maximum of the two uniform metrics. These pairs form a closed
subspace, since the equations $f(g(x))=g(f(x))=x$ for all $x\in X$ are
closed conditions by continuity of evaluation. Thus the homeomorphisms
form a nonempty [Baire space](completely-metrizable-implies-baire.md).

*Avoiding returns.* For $n\ge 0$ let $D_n$ consist of the homeomorphisms
$f$ for which $f^i(p)\ne p$ for $1\le i\le n$. Each $D_n$ is open by
continuity of evaluation. We show that $D_{n+1}$ is dense in $D_n$.

Take $f\in D_n$ with $f^{n+1}(p)=p$, and let $\varepsilon>0$. Choose a
basic open neighbourhood $U$ of $p$ from strong local homogeneity that
misses $f^i(p)$ for $1\le i\le n$ and such that both $U$ and $f^{-1}(U)$ have
diameter less than $\varepsilon$. This is possible by continuity of
$f^{-1}$. Since $p$ is nonisolated, some homeomorphism $k$ moves $p$
while fixing every point outside $U$.

Put $h=k\circ f$. The first $n$ positive iterates of $p$ are unchanged,
and $h^{n+1}(p)=k(p)\ne p$. Thus $h\in D_{n+1}$. Where $h$ and $f$
differ, both values lie in $U$. Where $h^{-1}$ and $f^{-1}$ differ, both
values lie in $f^{-1}(U)$. Hence the distance between the two pairs is
less than $\varepsilon$.

Since $D_0$ is the whole space, induction gives density of every $D_n$.
By the Baire category theorem their intersection is nonempty. Any
homeomorphism in it has infinite order, a contradiction. $\blacksquare$
