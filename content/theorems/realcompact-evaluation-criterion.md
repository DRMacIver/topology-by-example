---
name: Realcompactness and the evaluation embedding
kind: general
status: lean
lean: TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
references:
- source: gillman-jerison
  locator: Section 11.3 and Theorem 11.12
concerns:
  properties:
  - realcompact
---
## Statement

For a space $X$, define the evaluation map
$e : X \to \mathbb{R}^{C(X, \mathbb{R})}$ by $e(x)(f) = f(x)$ for $x \in X$ and
$f \in C(X, \mathbb{R})$. Then $e$ is a closed embedding if and only if $X$
admits a closed embedding into a product $\mathbb{R}^J$ of copies of
$\mathbb{R}$ for some index set $J$.

## Proof

*If $e$ is a closed embedding.* Taking $J = C(X, \mathbb{R})$ directly gives a
closed embedding of $X$ into $\mathbb{R}^J$.

*If $X$ admits a closed embedding into $\mathbb{R}^J$.* Let
$j : X \to \mathbb{R}^J$ be a closed embedding. For each $\alpha \in J$, the
coordinate map $j_\alpha : X \to \mathbb{R}$ belongs to $C(X, \mathbb{R})$.
Define $p : \mathbb{R}^{C(X, \mathbb{R})} \to \mathbb{R}^J$ by
$p(z)(\alpha) = z(j_\alpha)$; then $p$ is continuous and $p \circ e = j$. Since
$e$ is continuous and $j = p \circ e$ is an embedding, $e$ is also an
embedding: injectivity of $j$ makes $e$ injective, and for any open set
$W \subseteq X$, choosing an open set $U \subseteq \mathbb{R}^J$ with
$j^{-1}(U) = W$ gives $e^{-1}(p^{-1}(U)) = W$.

To see that $e(X)$ is closed in $\mathbb{R}^{C(X, \mathbb{R})}$, take
$q \notin e(X)$. If $p(q) \notin j(X)$, then since $j(X)$ is closed in
$\mathbb{R}^J$, the preimage $p^{-1}(\mathbb{R}^J \setminus j(X))$ is an open
neighbourhood of $q$ disjoint from $e(X)$.

Otherwise $p(q) = j(x)$ for some $x \in X$. Since $q \ne e(x)$, there exists
$f \in C(X, \mathbb{R})$ with $q(f) \ne f(x)$. Choose disjoint open intervals
$W, V \subseteq \mathbb{R}$ with $q(f) \in W$ and $f(x) \in V$. Because
$f^{-1}(V)$ is an open neighbourhood of $x$ and $j$ is an embedding, there is
an open neighbourhood $U$ of $j(x)$ in $\mathbb{R}^J$ with
$j^{-1}(U) \subseteq f^{-1}(V)$. Then
$p^{-1}(U) \cap \{z \in \mathbb{R}^{C(X, \mathbb{R})} : z(f) \in W\}$ is an open
neighbourhood of $q$ disjoint from $e(X)$: if $e(x')$ belonged to it, then
$j(x') = p(e(x')) \in U$ would give $x' \in j^{-1}(U) \subseteq f^{-1}(V)$, so
$f(x') \in V \cap W = \emptyset$, a contradiction. Thus $e(X)$ is closed, and
$e$ is a closed embedding. $\blacksquare$
