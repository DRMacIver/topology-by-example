---
name: Totally path disconnected spaces have trivial first homology
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md) space has
[trivial first homology](../properties/trivial-first-homology.md).

## Proof

Let $X$ be totally path disconnected. We compute its singular homology with
coefficients in a commutative ring $R$. Every singular simplex in $X$ is
constant, since any two points of the standard simplex are joined by a line
segment and its image is a path in $X$. Thus in each degree $n \ge 0$ the
singular chain module is the free $R$-module on the points of $X$.

For $n \ge 1$ all $n+1$ faces of the constant $n$-simplex at $x$ are the
constant $(n-1)$-simplex at $x$. Under the identifications above, the boundary
map is therefore multiplication by $\sum_{i=0}^n (-1)^i$. This is zero for odd
$n$ and the identity for even $n$. In each positive degree the kernel of the
outgoing boundary equals the image of the incoming one. Hence
$$
H_n(X;R)=0 \quad (n \ge 1), \qquad H_0(X;R) \cong \bigoplus_{x \in X} R,
$$
where the isomorphism follows because the boundary in degree $1$ is zero.
In particular $H_1(X;\mathbb{Z})=0$. $\blacksquare$
