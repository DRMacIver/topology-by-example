---
name: T₁ biconnected spaces are totally path disconnected
kind: implication
hypotheses: [t1, biconnected]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
---
## Statement

Every [T₁](../properties/t1.md) [biconnected](../properties/biconnected.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Suppose for contradiction that $\gamma : [0, 1] \to X$ is a continuous path with
$\gamma(0) \neq \gamma(1)$ in a T₁ biconnected space $X$. Restricting to the image
$Y = \gamma([0, 1])$ yields a T₁ biconnected subspace and a continuous surjection
$g : [0, 1] \to Y$ with $g(0) \neq g(1)$. Let $U \subseteq [0, 1]$ be the union of
all open sets on which $g$ is constant, and let $K = [0, 1] \setminus U$ be its
closed complement. Since $g$ is nonconstant and $[0, 1]$ is connected, $K$ is
nonempty.

For every open interval $J \subseteq [0, 1]$ meeting $K$, we have $g(J \cap K) = g(J)$:
any point $s \in J \setminus K$ belongs to a connected component $C$ of $U \cap J$,
whose closure in $J$ meets $K$ at some point $r$; because $g$ is constant on $C$ and
singletons in $Y$ are closed, $g(r) = g(s)$. In particular, $g(K) = Y$, and for every
open interval $J$ meeting $K$, the image $g(J)$ is connected and nondegenerate (it is
not contained in a single fibre).

It follows that $Y$ is hyperconnected: every nonempty open subset $G \subseteq Y$
meets $g(K)$, so $g^{-1}(G)$ contains an open interval $J$ meeting $K$, whence $G$
contains the nondegenerate connected set $g(J)$; by biconnectedness any two nonempty
open sets of $Y$ intersect. Moreover, for each open interval $J$ meeting $K$, the
image $A = g(J)$ contains a nonempty open set $W_J \subseteq Y$: if $Y \setminus A$
has at most one point it is closed by T₁, making $A$ open; otherwise biconnectedness
forces $Y \setminus A$ to be disconnected, yielding two open sets $U_1, U_2 \subseteq Y$
meeting $Y \setminus A$ with $U_1 \cap U_2 \subseteq A$, and hyperconnectedness makes
$W_J = U_1 \cap U_2$ nonempty.

For every nonempty open $W \subseteq Y$, the preimage $K \cap g^{-1}(W)$ is open and
dense in $K$. Applying the Baire category theorem in the compact Hausdorff space $K$
to the countable family of open rational intervals $J$ meeting $K$ produces a point
$t_0 \in K$ with $y_0 = g(t_0) \in W_J \subseteq g(J)$ for every such $J$. Thus every
point of $K$ lies in the closure of $g^{-1}(\{y_0\})$, which equals $g^{-1}(\{y_0\})$
by T₁. Hence $Y = g(K) = \{y_0\}$, contradicting $g(0) \neq g(1)$. $\blacksquare$
