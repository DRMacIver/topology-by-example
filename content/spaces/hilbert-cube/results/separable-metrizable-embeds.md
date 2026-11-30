---
name: Every separable metrizable space embeds in it
status: lean
lean: TopologyByExample.HilbertCube.exists_isEmbedding
order: 1
---
## Statement

Every separable metrizable space $X$ is homeomorphic to a subspace of $Q$: there is
an embedding $f : X \to Q$.

## Proof

If $X$ is empty, the empty map is an embedding. Otherwise fix a metric $d$ inducing
the topology of $X$ and a sequence $(a_n)_{n \in \mathbb{N}}$ whose terms form a
dense subset of $X$ (enumerate a countable dense set, with repetitions if it is
finite). Define $f : X \to Q$ by
$$f(x)_n = \min(d(x, a_n), 1).$$
Each coordinate of $f$ is continuous, so $f$ is continuous.

*Claim.* For $x \in X$ and $0 < \varepsilon \le 1$ there is an open set $W \ni f(x)$
of $Q$ with $f^{-1}(W) \subseteq B(x, \varepsilon)$. Choose $n$ with
$d(x, a_n) < \varepsilon / 3$, by density, and let
$W = \{z \in Q : |z_n - f(x)_n| < \varepsilon / 3\}$. If $f(y) \in W$, then
$f(y)_n < f(x)_n + \varepsilon / 3 < 2\varepsilon / 3 < 1$, so
$d(y, a_n) = f(y)_n < 2 \varepsilon / 3$ and
$d(x, y) \le d(x, a_n) + d(a_n, y) < \varepsilon$.

*$f$ is injective.* If $x \ne y$, apply the claim with
$\varepsilon = \min(d(x, y), 1)$: then $y \notin f^{-1}(W)$, so $f(y) \ne f(x)$.

*$f$ is an embedding.* Let $U \subseteq X$ be open. For each $x \in U$ choose
$0 < \varepsilon_x \le 1$ with $B(x, \varepsilon_x) \subseteq U$ and $W_x$ as in the
claim, and let $V = \bigcup_{x \in U} W_x$, open in $Q$. Then
$U \subseteq f^{-1}(V) \subseteq \bigcup_{x \in U} B(x, \varepsilon_x) \subseteq U$,
so $U = f^{-1}(V)$. Hence the topology of $X$ is the one induced by $f$, and $f$,
being continuous and injective, is a homeomorphism onto its image. $\blacksquare$

This is Urysohn's embedding theorem.
