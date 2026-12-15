---
name: The one-point compactification of a Hausdorff space is $k_2$-Hausdorff
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, result.k2-hausdorff]
status: lean
lean: TopologyByExample.SatL.kTwoHausdorff_onePoint
lean_proof: "fun h ↦ @TopologyByExample.SatL.kTwoHausdorff_onePoint X _ h"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [$k_2$-Hausdorff](../properties/k2-hausdorff.md). No local compactness of $X$ is needed.

## Proof

Write $X^* = X \cup \{\infty\}$. Let $K$ be a compact Hausdorff space, let $f, g : K \to X^*$ be
continuous, and put $Z = \{z \in K : f(z) = g(z)\}$. Let $z$ lie in the closure of $Z$. We show
$f(z) = g(z)$, which proves that $Z$ is closed.

*Both values in $X$.* Suppose $f(z) = a$ and $g(z) = b$ with $a \neq b$. Choose disjoint open sets
$U \ni a$ and $V \ni b$ of $X$. They are open in $X^*$, so $f^{-1}(U) \cap g^{-1}(V)$ is a
neighbourhood of $z$. It meets $Z$ at some point $w$, and then $f(w) = g(w)$ lies in $U \cap V$,
which is empty.

*One value is $\infty$.* Suppose $f(z) = \infty$ and $g(z) = b \in X$; the other case is the same
with $f$ and $g$ exchanged, since the roles are symmetric. The set $g^{-1}(X)$ is an open
neighbourhood of $z$. Since $K$ is compact Hausdorff, hence regular, $z$ has a closed neighbourhood
$N$ with $g(N) \subseteq X$. The set $N \cap \overline{Z}$ is closed in $K$, hence compact, so
$C = g(N \cap \overline{Z})$ is a compact subset of $X$. As $X$ is Hausdorff, $C$ is closed in $X$,
and so $X^* \setminus C$ is open in $X^*$ and contains $\infty$. Therefore
$N \cap f^{-1}(X^* \setminus C)$ is a neighbourhood of $z$, and it contains a point $w$ of $Z$.
Then $w \in N \cap \overline{Z}$, so $f(w) = g(w) \in C$, contradicting
$f(w) \in X^* \setminus C$.

If both values are $\infty$ they agree, so in every case $f(z) = g(z)$. $\blacksquare$
