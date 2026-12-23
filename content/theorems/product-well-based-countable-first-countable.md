---
name: Products of well-based and countable first countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.well-based, ~arg2.countable, ~arg2.first-countable, result.pseudoradial]
exchange: true
status: lean
lean: TopologyByExample.RadialMore.plank
lean_proof: "fun _ _ _ ↦ TopologyByExample.RadialMore.plank"
---
## Statement

Let $X$ be a [well-based](../properties/well-based.md) space and $Y$ a
[countable](../properties/countable.md) [first countable](../properties/first-countable.md) space.
Then the [product](../operators/product.md) $X\times Y$ is
[pseudoradial](../properties/pseudoradial.md).

The same holds with the two factors exchanged.

## Proof

Both factors are [radial](../properties/radial.md). If $x$ is in the closure of $E\subseteq X$ and
$(U_\alpha)_{\alpha<\lambda}$ is a decreasing well-ordered neighbourhood base at $x$, then points of
$E\cap U_\alpha$ form a transfinite sequence converging to $x$. A first countable space is radial
for the same reason.

Let $A\subseteq X\times Y$ be radially closed and let $(x,y)\in\overline A$. We show that $(x,y)\in
A$.

If $x$ has a countable neighbourhood base, so does $(x,y)$, and some sequence in $A$ converges to
it. Then $(x,y)\in A$.

Suppose that $x$ has no countable neighbourhood base. Then the intersection of countably many
neighbourhoods $N_i$ of $x$ is a neighbourhood of $x$. Let $(U_\alpha)_{\alpha<\lambda}$ be a
decreasing well-ordered base at $x$ and choose $\alpha_i$ with $U_{\alpha_i}\subseteq N_i$. The sets
$U_{\alpha_i}$ do not form a base, so some $U_\beta$ contains none of them. As the $U_\alpha$ are
nested, $U_\beta\subseteq U_{\alpha_i}$ for every $i$.

Suppose now that $(x,y)\notin A$. The section $\{v\in Y:(x,v)\in A\}$ is radially closed in $Y$, and
hence closed, so $V=\{v\in Y:(x,v)\notin A\}$ is an open neighbourhood of $y$. For $v\in V$ the
section $\{z\in X:(z,v)\in A\}$ is closed for the same reason, and it does not contain $x$. Since
$V$ is countable, some neighbourhood $N$ of $x$ misses these sections for all $v\in V$. Then
$N\times V$ is a neighbourhood of $(x,y)$ disjoint from $A$, a contradiction.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
