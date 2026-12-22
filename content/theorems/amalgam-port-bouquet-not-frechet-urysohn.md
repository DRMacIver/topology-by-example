---
name: Amalgam port bouquets that are not Fréchet–Urysohn
kind: general
status: lean
lean: TopologyByExample.LiphamPort.not_frechetUrysohnSpace
concerns:
  spaces: [amalgam-port-bouquet-omega-one, amalgam-port-bouquet-arens-square]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

If $B$ is first countable and T₁ and has a point that is not isolated, then $X$ is not [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $b\in B$ be a point that is not isolated, and let $(b_n)$ be a sequence in $B\setminus\{b\}$ that converges to $b$. Let $A$ be the union of the sets $\iota_{b_n}(Y\setminus P)$. The space $Y$ is [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md) and Hausdorff with more than one point, so $y_0$ is not isolated. As $P$ is closed and discrete, $y_0$ lies in the closure of $Y\setminus P$. So $b_n=\iota_{b_n}(y_0)$ lies in the closure of $A$ for every $n$, and hence so does $b$.

Suppose that a sequence $(x_j)$ in $A$ converges to $b$. For $d\in B$ the copy $\iota_d(Y)$ is closed in $X$: it meets $B$ in $\{d\}$, which is closed because $B$ is T₁, and its inverse image under $\iota_e$ with $e\ne d$ is $K$, which is closed in $Y$. If $d\ne b$, then $b\notin\iota_d(Y)$, so $x_j\in\iota_d(Y)$ for only finitely many $j$. No $x_j$ lies in $\iota_b(Y)$, because $b_n\ne b$ for all $n$. Thus the set $\{x_j:j\in\mathbb N\}$ has finite inverse image under every $\iota_d$, and it does not meet $B$. So it is closed in $X$, and it does not contain $b$, a contradiction. $\blacksquare$
