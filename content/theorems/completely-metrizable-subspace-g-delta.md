---
name: A completely metrizable subspace of a metrizable space is a $G_\delta$ set
kind: general
status: lean
lean: TopologyByExample.isGδ_range_of_isEmbedding
concerns:
  properties: [completely-metrizable, metrizable]
references:
  - {source: engelking, locator: "Theorem 4.3.24, p. 274", note: "the theorem, with its converse for completely metrizable ambient spaces"}
---
## Statement

Let $Y$ be a [metrizable](../properties/metrizable.md) space, $Z$ a
[completely metrizable](../properties/completely-metrizable.md) space and $f : Z \to Y$ an
embedding, that is, a homeomorphism of $Z$ onto its image $f(Z)$ with the subspace topology.
Then $f(Z)$ is a $G_\delta$ subset of $Y$: an intersection of countably many open subsets of $Y$.

## Proof

Fix a metric $d$ on $Y$ inducing its topology and a complete metric $\rho$ on $Z$ inducing its
topology. For $n \in \mathbb{N}$ let $U_n$ be the set of points $y \in Y$ that have an open
neighbourhood $V$ with $\rho(a, b) < 1/(n+1)$ whenever $f(a), f(b) \in V$. Each $U_n$ is open,
since such a $V$ lies in $U_n$. The set $G = \overline{f(Z)} \cap \bigcap_n U_n$ is a $G_\delta$
set, because a closed subset $F$ of a metric space is one: $F = \bigcap_n \{y : d(y, F) <
1/(n+1)\}$ when $F$ is nonempty, and the empty set is open. We show that $f(Z) = G$.

*$f(Z) \subseteq G$.* Let $z \in Z$ and $n \in \mathbb{N}$, and put $r = 1/(2(n+1))$. The ball
$\{a : \rho(a, z) < r\}$ is open in $Z$, so, $f$ being an embedding, it is $f^{-1}(V)$ for some
open set $V$ of $Y$, which contains $f(z)$. If $f(a), f(b) \in V$, then
$\rho(a, b) \le \rho(a, z) + \rho(z, b) < 2r = 1/(n+1)$. So $f(z) \in U_n$.

*$G \subseteq f(Z)$.* Let $y \in G$, and for each $n$ choose an open neighbourhood $V_n$ of $y$
witnessing $y \in U_n$. The set $W_n = V_0 \cap \dots \cap V_n \cap \{w : d(w, y) < 1/(n+1)\}$ is
an open neighbourhood of $y$, and $y$ lies in the closure of $f(Z)$, so there is $z_n \in Z$ with
$f(z_n) \in W_n$. Then $d(f(z_n), y) < 1/(n+1)$, so $f(z_n) \to y$. The sequence $(z_n)$ is
Cauchy for $\rho$: given $\varepsilon > 0$, choose $N$ with $1/(N+1) < \varepsilon$; for
$m, n \ge N$ both $f(z_m)$ and $f(z_n)$ lie in $V_N$, so $\rho(z_m, z_n) < \varepsilon$. As $\rho$
is complete, $z_n \to a$ for some $a \in Z$, and then $f(z_n) \to f(a)$ by continuity. Limits in
the metric space $Y$ are unique, so $y = f(a) \in f(Z)$. $\blacksquare$

Taking for $f$ the inclusion of a subset, a subset of $Y$ that is completely metrizable in the
subspace topology is a $G_\delta$ set.
