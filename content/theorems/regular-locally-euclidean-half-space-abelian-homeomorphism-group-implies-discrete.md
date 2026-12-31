---
name: Regular spaces that are locally a Euclidean half-space with an abelian homeomorphism group are discrete
kind: implication
hypotheses:
  - regular
  - abelian-homeomorphism-group
  - locally-euclidean-half-space
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_regular_locallyEuclideanHalfSpace_abelianHomeoGroup
---
## Statement

Every [regular](../properties/regular.md) space that is [locally a Euclidean half-space](../properties/locally-euclidean-half-space.md) and has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [discrete](../properties/discrete.md).

## Proof

Let $X$ be such a space. Because $X$ [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), it [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md) and hence [is T₁](locally-hausdorff-implies-t1.md).

Suppose for a contradiction that $X$ is not discrete. If every point had a $0$-dimensional chart, each chart domain would be an open singleton and $X$ would be discrete. Hence some point $x_0 \in X$ admits an open neighbourhood homeomorphic to an open subset of $\mathbb{R}^k \times [0, \infty)$ for some $k \ge 0$.

Every nonempty open subset of $\mathbb{R}^k \times [0, \infty)$ contains a point whose last coordinate is strictly positive, because otherwise its projection onto $[0, \infty)$ would be the open singleton $\{0\}$, impossible by connectedness of $[0, \infty)$. Using the homeomorphism $\exp : \mathbb{R} \to (0, \infty)$, we obtain a point $p \in X$ and an open neighbourhood $U$ of $p$ homeomorphic to an open subset of $\mathbb{R}^{k+1}$.

Because $\mathbb{R}^{k+1}$ is [strongly locally homogeneous](euclidean-strong-local-homogeneity.md) and strong local homogeneity [passes to open subsets](open-subspace-strongly-locally-homogeneous.md), the subspace $U$ is strongly locally homogeneous. Moreover, $p$ is not isolated in $X$, since a singleton is not open in the connected space $\mathbb{R}^{k+1}$.

By regularity of $X$, choose a closed neighbourhood $K$ of $p$ in $X$ with $K \subseteq U$. Applying strong local homogeneity of $U$ to the open neighbourhood $\operatorname{int}(K)$ of $p$ yields an open neighbourhood $V_1 \subseteq \operatorname{int}(K)$ of $p$ in $U$ such that any point of $V_1$ can be carried to $p$ (and vice versa) by an autohomeomorphism of $U$ fixing $U \setminus V_1$. Since $p$ is not isolated, pick $c \in V_1 \setminus \{p\}$.

Because $X$ is T₁, $\operatorname{int}(K) \setminus \{c\}$ is an open neighbourhood of $p$ in $U$. Applying strong local homogeneity of $U$ once more yields an open neighbourhood $V_2 \subseteq \operatorname{int}(K) \setminus \{c\}$ of $p$ in $U$ with $c \notin V_2$, and since $p$ is not isolated we pick $b \in V_2 \setminus \{p\}$.

Choose autohomeomorphisms $f_U, g_U$ of $U$ such that $f_U(p) = b$ with $f_U = \mathrm{id}$ on $U \setminus V_2$, and $g_U(p) = c$ with $g_U = \mathrm{id}$ on $U \setminus V_1$. Because both $f_U$ and $g_U$ are the identity outside the closed subset $K \subseteq U$, extending each by the identity on $X \setminus U$ yields autohomeomorphisms $f, g$ of $X$ (continuous on the open cover $\{U, X \setminus K\}$). Then $f(p) = b$, $g(p) = c$, and $f(c) = c$ (as $c \notin V_2$). Commutativity of the homeomorphism group gives
$$g(b) = g(f(p)) = f(g(p)) = f(c) = c = g(p),$$
and injectivity of $g$ yields $b = p$, a contradiction. $\blacksquare$
