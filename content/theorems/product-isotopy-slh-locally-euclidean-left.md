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

If $X$ is [completely regular](../properties/completely-regular.md) and isotopy
strongly locally homogeneous, and $Y$ is completely regular and
[locally Euclidean](../properties/locally-euclidean.md), then $X \times Y$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Every regular locally Euclidean space is isotopy strongly locally homogeneous:
around any point in an open set $W$, a sufficiently small Euclidean coordinate
ball $U \subseteq W$ is connected and admits radially tapered ball isotopies
between nearby points supported inside $U$, so the equivalence classes under
isotopies supported in $U$ are clopen and hence all of $U$.

Given an open product neighbourhood $U_1 \times U_2$ in $X \times Y$ where $U_1$
and $U_2$ witness isotopy strong local homogeneity in $X$ and $Y$, and points
$(a_1, a_2), (b_1, b_2) \in U_1 \times U_2$, choose supported isotopies $H_1$
on $U_1$ from $a_1$ to $b_1$ and $H_2$ on $U_2$ from $a_2$ to $b_2$ ending at
the identity at time $1$. By complete regularity, pick continuous functions
$u \colon X \to [0, 1]$ with $u(a_1) = 0$ and $u \equiv 1$ outside $U_1$, and
$v \colon Y \to [0, 1]$ with $v(b_2) = 0$ and $v \equiv 1$ outside $U_2$.
The maps $(p, q) \mapsto (p, H_2(u(p), q))$ and
$(p, q) \mapsto (H_1(v(q), p), q)$ are homeomorphisms of $X \times Y$ supported
in $U_1 \times U_2$ whose composition carries $(a_1, a_2)$ to $(b_1, b_2)$.
$\blacksquare$
