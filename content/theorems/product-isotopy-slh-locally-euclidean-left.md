---
name: Product of an isotopy strongly locally homogeneous space with a locally Euclidean right factor
kind: transfer
operator: product
conditions: [arg1.isotopy-slh]
clauses:
  - [~arg1.completely-regular, ~arg2.completely-regular, ~arg2.locally-euclidean, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.ProductIsotopySLH.prod_slh_of_isotopySLH_left
lean_proof: "fun h1 h2 h3 ↦ by let := c1; let := h1; let := h2; exact TopologyByExample.ProductIsotopySLH.prod_slh_of_isotopySLH_left h3"
---
## Statement

Let $U$ be an open subset of a space $X$. An *isotopy supported in $U$* is a
family of homeomorphisms $H_t \colon X \to X$ for $t \in [0, 1]$ such that
$H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t, x)$, each $H_t$ fixes every
point outside $U$, and $H_1$ is the identity. A space is *isotopy strongly
locally homogeneous* if it has a base of open sets $U$ such that for all
$a, b \in U$ some isotopy supported in $U$ has $H_0(a) = b$.

If $X$ is [completely regular](../properties/completely-regular.md) and isotopy
strongly locally homogeneous, and $Y$ is completely regular and
[locally Euclidean](../properties/locally-euclidean.md), then $X \times Y$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

*$Y$ is isotopy strongly locally homogeneous.* This holds for every regular
locally Euclidean space. Let $W$ be an open neighbourhood of a point. By
regularity some coordinate ball $U \subseteq W$ around the point has its closure
inside the domain of the chart. For $a \in U$ take a smaller coordinate ball
around $a$ inside $U$. Translations tapered to the identity towards its boundary
give isotopies supported in it that carry $a$ to every sufficiently near point,
and they extend by the identity to all of $Y$. Isotopies supported in $U$ can be
composed and inverted at each time, so being joined by one is an equivalence
relation on $U$ with open classes. Since $U$ is connected, there is one class.

*The product.* The space $X \times Y$ has a base of sets $U_1 \times U_2$ where
$U_1$ and $U_2$ belong to the bases of $X$ and $Y$ in the definition. Given
$(a_1, a_2), (b_1, b_2) \in U_1 \times U_2$, choose isotopies $F$ supported in
$U_1$ with $F_0(a_1) = b_1$ and $G$ supported in $U_2$ with $G_0(a_2) = b_2$.
By complete regularity, pick continuous functions
$u \colon X \to [0, 1]$ with $u(a_1) = 0$ and $u \equiv 1$ outside $U_1$, and
$v \colon Y \to [0, 1]$ with $v(b_2) = 0$ and $v \equiv 1$ outside $U_2$.
The maps $(p, q) \mapsto (p, G_{u(p)}(q))$ and
$(p, q) \mapsto (F_{v(q)}(p), q)$ are homeomorphisms of $X \times Y$ that fix
every point outside $U_1 \times U_2$. The first carries $(a_1, a_2)$ to
$(a_1, b_2)$, and the second carries $(a_1, b_2)$ to $(b_1, b_2)$.
$\blacksquare$
