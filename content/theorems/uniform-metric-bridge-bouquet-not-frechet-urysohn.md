---
name: Uniform metric bridge bouquets that are not Fréchet–Urysohn
kind: general
status: lean
lean: TopologyByExample.LiphamUniformPort.not_frechetUrysohnSpace
concerns:
  spaces: [uniform-metric-bridge-port-bouquet-arens-square, uniform-metric-bridge-port-bouquet-omega-one]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a space $B$ let $X$ be the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $B$: a copy of $Y$ is attached at $p_0$ to every point $b\in B$, and all the copies share the other apexes. So $X=B\sqcup(P\setminus\{p_0\})\sqcup(B\times(Y\setminus P))$, with the maps $c_b:Y\to X$ given by $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $c_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md) is an example.

If $B$ is first countable and T₁ and has a point that is not isolated, then $X$ is not [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $b\in B$ be a point that is not isolated. Since $B$ is first countable, there is a sequence $(b_n)$ in $B\setminus\{b\}$ that converges to $b$. Let $A$ be the union of the sets $c_{b_n}(Y\setminus P)$. The space $Y$ is [connected](../spaces/uniform-metric-bridge-tree/biconnected.md) and Hausdorff with more than one point, so $p_0$ is not isolated. As $P$ is closed and discrete, $p_0$ lies in the closure of $Y\setminus P$. So $b_n=c_{b_n}(p_0)$ lies in the closure of $A$ for every $n$, and hence so does $b$.

Suppose that a sequence $(x_j)$ in $A$ converges to $b$. For $d\in B$ the copy $c_d(Y)$ is closed in $X$: it meets $B$ in $\{d\}$, which is closed because $B$ is T₁, and its inverse image under $c_e$ with $e\ne d$ is $P\setminus\{p_0\}$, which is closed in $Y$. If $d\ne b$, then $b\notin c_d(Y)$, so $x_j\in c_d(Y)$ for only finitely many $j$. No $x_j$ lies in $c_b(Y)$, because $b_n\ne b$ for all $n$. Thus the set $\{x_j:j\in\mathbb N\}$ has finite inverse image under every $c_d$, and it does not meet $B$. So it is closed in $X$, and it does not contain $b$, a contradiction. $\blacksquare$
