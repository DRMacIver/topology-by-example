---
name: Strongly locally homogeneous spaces with an abelian homeomorphism group have trivial first homology
kind: implication
hypotheses:
  - abelian-homeomorphism-group
  - strongly-locally-homogeneous
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.trivialFirstHomologySpace_of_abelianHomeo_of_stronglyLocallyHomogeneous
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Write $x \equiv y$ if $x$ and $y$ are topologically indistinguishable (they belong to the same open sets). We first show that every indistinguishability class $[x] = \{y \in X : x \equiv y\}$ is open.

Suppose for a contradiction that $[x]$ is not open. By strong local homogeneity, choose an open neighbourhood $U$ of $x$ such that for any two points $u, v \in U$ there is a self-homeomorphism of $X$ sending $u$ to $v$. Because $[x]$ is not open, we cannot have $U \subseteq [x]$ (otherwise every $y \in [x]$ would lie in $U$, giving $[x] = U$ open). Hence there exists $y \in U$ with $y \not\equiv x$. Choose an open set $W$ containing exactly one of $x$ and $y$.

*Case 1: $x \in W$ and $y \notin W$.* By strong local homogeneity applied to the open neighbourhood $U \cap W$ of $x$, choose an open neighbourhood $V \subseteq U \cap W$ of $x$ such that any two points of $V$ are related by a self-homeomorphism fixing $X \setminus V$ pointwise. As $[x]$ is not open, pick $z \in V$ with $z \not\equiv x$. Choose $f \in \operatorname{Homeo}(X)$ with $f(x) = z$ fixing $X \setminus V$ pointwise, and choose $g \in \operatorname{Homeo}(X)$ with $g(x) = y$. Since $y \notin V$, we have $f(y) = y$. Commutativity gives
$$g(z) = g(f(x)) = f(g(x)) = f(y) = y = g(x),$$
so $z = x$ by injectivity of $g$, contradicting $z \not\equiv x$.

*Case 2: $y \in W$ and $x \notin W$.* Choose $g \in \operatorname{Homeo}(X)$ with $g(x) = y$. Because homeomorphisms preserve indistinguishability, $[x] = g^{-1}([y])$, so $[y]$ is also not open. Apply strong local homogeneity to $U \cap W$ around $y$ to get an open neighbourhood $V \subseteq U \cap W$ of $y$ (hence $x \notin V$) with locally supported transitivity, and pick $z \in V$ with $z \not\equiv y$. Choose $f \in \operatorname{Homeo}(X)$ with $f(y) = z$ fixing $X \setminus V$ pointwise. Since $x \notin V$, commutativity gives
$$z = f(y) = f(g(x)) = g(f(x)) = g(x) = y,$$
contradicting $z \not\equiv y$.

Thus every indistinguishability class is open, so the Kolmogorov quotient $Y = X/{\equiv}$ is discrete. Every continuous map from a cube $[0, 1]^n$ ($n \ge 1$) into a discrete space is constant (as $[0, 1]^n$ is connected), so all higher homotopy groups $\pi_n(Y, y)$ ($n \ge 1$) are trivial. Because the quotient map $X \to Y$ is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md) (sending each class back to a chosen representative defines a continuous section whose composite with the quotient is homotopic to the identity), every homotopy group $\pi_n(X, x)$ ($n \ge 1$) is trivial. In particular, $\pi_1(C, x)$ is trivial for every path component $C$ of $X$, so by the Hurewicz theorem $H_1(C; \mathbb{Z}) = 0$ on every path component, and hence $H_1(X; \mathbb{Z}) = 0$. $\blacksquare$
