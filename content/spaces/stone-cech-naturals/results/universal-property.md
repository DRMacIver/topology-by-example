---
name: Every map from $\mathbb{N}$ to a compact Hausdorff space extends uniquely
status: lean
lean: TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
order: 1
---
## Statement

Let $K$ be a compact Hausdorff space and $f : \mathbb{N} \to K$ any map. Then
there is exactly one continuous map $g : \beta\mathbb{N} \to K$ with
$g(\hat{n}) = f(n)$ for every $n \in \mathbb{N}$.

## Proof

For $u \in \beta\mathbb{N}$ let
$$F_u = \bigcap_{A \in u} \overline{f(A)}.$$

*Claim 1: if $y \in F_u$ and $W$ is an open set containing $y$, then
$f^{-1}(W) \in u$.* Otherwise $A = \mathbb{N} \setminus f^{-1}(W)$ belongs to
$u$, and $f(A)$ misses the open set $W$, so $y \notin \overline{f(A)}$, a
contradiction.

*Claim 2: $F_u$ has exactly one point.* The closed sets $\overline{f(A)}$,
$A \in u$, have the finite intersection property: for
$A_1, \dots, A_k \in u$ the intersection $A_1 \cap \dots \cap A_k$ belongs to $u$,
so it is nonempty, and $\overline{f(A_1)} \cap \dots \cap \overline{f(A_k)}$
contains its image under $f$. Since $K$ is compact, $F_u$ is nonempty. If
$y \ne z$ were two points of $F_u$, choose disjoint open sets $Y \ni y$ and
$Z \ni z$. By Claim 1, $f^{-1}(Y)$ and $f^{-1}(Z)$ both belong to $u$, so their
intersection, which is empty, belongs to $u$, which is impossible.

Define $g(u)$ to be the point of $F_u$.

*$g$ extends $f$.* The set $\{n\}$ belongs to $\hat{n}$, and
$\overline{f(\{n\})} = \{f(n)\}$, since points of the Hausdorff space $K$ are
closed. So $F_{\hat{n}} \subseteq \{f(n)\}$, and $g(\hat{n}) = f(n)$.

*$g$ is continuous.* Let $u \in \beta\mathbb{N}$, and let $V$ be an open set
containing $g(u)$. The space $K$ is regular, since
[compact spaces are weakly locally compact](../../../theorems/compact-implies-weakly-locally-compact.md)
and [weakly locally compact Hausdorff spaces are regular](../../../theorems/t2-weakly-locally-compact-implies-regular.md).
By the [equivalent form](../../../properties/regular.md) of regularity, $V$
contains a closed neighbourhood $D$ of $g(u)$. Its interior $W$ is an open set
with $g(u) \in W \subseteq \overline{W} \subseteq D \subseteq V$.
By Claim 1, $A = f^{-1}(W)$ belongs to $u$, so $\widehat{A}$ is an open set
containing $u$. For every $v \in \widehat{A}$ we have
$g(v) \in \overline{f(A)} \subseteq \overline{W} \subseteq V$. So $g$ maps a
neighbourhood of $u$ into $V$.

*Uniqueness.* Let $h : \beta\mathbb{N} \to K$ be continuous with
$h(\hat{n}) = f(n)$ for every $n$. The set $\{v : g(v) = h(v)\}$ is closed, since
$K$ is Hausdorff and $g$ and $h$ are continuous, and it contains every $\hat{n}$.
The set $\{\hat{n} : n \in \mathbb{N}\}$ is
[dense in $\beta\mathbb{N}$](../separable.md), so $g = h$. $\blacksquare$
