---
name: Completely metrizable strongly locally homogeneous spaces are countable dense homogeneous
kind: implication
hypotheses: [completely-metrizable, strongly-locally-homogeneous]
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $A$ and $B$ be countable dense sets and fix a compatible complete metric.
We build homeomorphisms $h_n$ from $X$ to itself, starting with the identity.
At each step we retain finitely many matches $h_n(a)=b$ with $a\in A$ and
$b\in B$. Process the points of $A$ and $B$ in turn, alternating between
the two sets and skipping points already matched. If $X$ is empty the identity
suffices. Otherwise use enumerations with repetitions if needed.

*Matching one more point.* Given an unmatched $a\in A$, choose an open set
$U$ about $h_n(a)$ as in the definition of strong local homogeneity, avoiding
the matched targets. Take it small enough that both $U$ and $h_n^{-1}(U)$
have diameter less than $2^{-n}$. Choose $b\in B\cap U$ and a homeomorphism
$g$ fixing the complement of $U$ and sending $h_n(a)$ to $b$.
Set $h_{n+1}=g\circ h_n$. For an unmatched $b\in B$, choose $U$ about $b$
with the same restrictions and take $a\in A\cap h_n^{-1}(U)$.
The same construction matches $a$ to $b$.

*Passing to the limit.* The change from $h_n$ to $h_{n+1}$ moves each image
by less than $2^{-n}$. The same bound holds for the inverses because any
change takes place inside $h_n^{-1}(U)$. Completeness thus gives continuous
uniform limits $h$ and $k$ of the maps and their inverses. For each $x$,
$h(h_n^{-1}(x))$ tends to $h(k(x))$ by continuity and to $x$ by uniform
convergence. Hence $h\circ k$ is the identity, and interchanging the maps gives
$k\circ h$ equal to the identity. All matches persist, so $h(A)=B$. $\blacksquare$
