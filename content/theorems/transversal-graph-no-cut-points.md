---
name: Transversal graphs of quadratic functions are connected and have no cut points
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.connected_noCut
concerns:
  properties: [connected]
---
## Statement

Let $X$ be the graph in the theorem on
[homeomorphisms of transversal graphs](transversal-graph-homeomorphisms.md), and use the notation of that theorem. Let $P,Q\subseteq X$ be closed
sets with $P\cup Q=X$ and $P\cap Q\subseteq\{o\}$ for a point $o\in X$. Then $P\subseteq\{o\}$ or
$Q\subseteq\{o\}$.

Consequently $X$ is [connected](../properties/connected.md), and so is $X\setminus\{o\}$ for every $o\in X$.

## Proof

Adding $o$ to both sets changes neither the hypothesis nor the conclusion, so we may assume that $P\cap Q=\{o\}$. The homeomorphism
$T_o$ maps $0$ to $o$, so we may also assume that $o=0$. All visible coordinates $\pi_k$ of this point are $0$.

*Claim: if $\pi_k(x)\ne0$ for some $x\in P$, then $\pi_k=0$ on $Q$.* Let $f\colon X\to X$ be the identity on $P$
and constant with value $0$ on $Q$. These definitions agree at $0$, and $P$ and $Q$ are closed, so $f$ is continuous.
The theorem on [continuous self-maps](transversal-sets-affine-maps.md) applies to $X$, as shown in the proof of the theorem on
homeomorphisms. So there are $t\in F$ and a vector $c$ with $\pi_k(f(y))=t\,\pi_k(y)+c$ for all $y\in X$. For $y=0$ we get $c=0$, and for
$y=x$ we get $\pi_k(x)=t\,\pi_k(x)$, so $t=1$. For $y\in Q$ this gives $0=\pi_k(y)$.

The claim also holds with $P$ and $Q$ exchanged. Suppose that there are $x\in P\setminus\{0\}$ and $y\in Q\setminus\{0\}$. The
visible coordinates determine the points of $X$. So there are $k$ and $j$ with $\pi_k(x)\neq0$ and $\pi_j(y)\ne0$. By the
claim $\pi_k=0$ on $Q$ and $\pi_j=0$ on $P$. Consider the point $z=T_x(y)$. We have
$$
\pi_k(z)=\varepsilon_k(x)\,\pi_k(y)+\pi_k(x)=\pi_k(x)\neq0,\qquad \pi_j(z)=\varepsilon_j(x)\,\pi_j(y)+\pi_j(x)=\varepsilon_j(x)\,\pi_j(y)\ne0 .
$$
So $z$ belongs neither to $Q$ nor to $P$, a contradiction.

*Consequences.* Let $X$ be the union of two disjoint closed sets $P$ and $Q$. By the first part, each point $o$ of $X$ satisfies
$P\subseteq\{o\}$ or $Q\subseteq\{o\}$. The space $X$ has more than two points, because by the theorem on [nearby
points](transversal-graph-nearby-points.md) the third entries of its visible coordinates can be prescribed. If $P$ and $Q$ were both nonempty, then one of them would have two points.
Taking $o$ in this set shows that the other set is contained in $\{o\}$, and this is impossible since the sets are disjoint. So $X$ is connected.

Let $X\setminus\{o\}$ be the union of two disjoint sets $P'$ and $Q'$ that are closed in $X\setminus\{o\}$. Then
$P'\cup\{o\}$ and $Q'\cup\{o\}$ are closed in $X$ and have only $o$ in common. So one of them is $\{o\}$, and $P'$ or $Q'$ is empty. $\blacksquare$
