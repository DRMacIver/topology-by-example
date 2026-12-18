---
name: An ultraconnected factor preserves nontrivial injective path connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.ultraconnected, ~arg2.injectively-path-connected, arg2.totally-path-disconnected, result.injectively-path-connected]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected
lean_proof: |
  fun _ _ ↦ by
    by_cases h : TopologyByExample.TotallyPathDisconnectedSpace Y
    · exact Or.inl h
    · exact Or.inr
        (TopologyByExample.injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected h)
---
## Statement

If $X$ is [ultraconnected](../properties/ultraconnected.md) and $Y$ is
[injectively path connected](../properties/injectively-path-connected.md) and
[not totally path disconnected](../properties/totally-path-disconnected.md),
then $X\times Y$ is injectively path connected.

## Proof

Because $Y$ is not totally path disconnected, it admits a nonconstant path and
therefore has at least two points. Let $(x, i)$ and $(y, j)$ be distinct points
of $X \times Y$.

*Case $i \ne j$.* Because $Y$ is injectively path connected, there is an injective
continuous path $p : I \to Y$ from $i$ to $j$. Because $X$ is ultraconnected, it
is [path connected](ultraconnected-implies-path-connected.md), so there is a
continuous path $q : I \to X$ from $x$ to $y$. Then $t \mapsto (q(t), p(t))$ is
a continuous path in $X \times Y$ from $(x, i)$ to $(y, j)$, and it is
injective because its second coordinate $p$ is injective.

*Case $i = j$.* Then $x \ne y$. Because $X$ is ultraconnected, the nonempty
closed sets $\overline{\{x\}}$ and $\overline{\{y\}}$ meet at some point
$z \in \overline{\{x\}} \cap \overline{\{y\}}$. Because $Y$ has at least two
points, choose $w \in Y \setminus \{i\}$ and an injective continuous path
$p : I \to Y$ from $i$ to $w$. Define $\alpha = (q, r) : I \to X \times Y$ by
$$
q(t) = \begin{cases}
x & \text{if } 0 \le t < \tfrac{1}{2}, \\
z & \text{if } t = \tfrac{1}{2}, \\
y & \text{if } \tfrac{1}{2} < t \le 1,
\end{cases}
\qquad
r(t) = \begin{cases}
p(2t) & \text{if } 0 \le t \le \tfrac{1}{2}, \\
p(2 - 2t) & \text{if } \tfrac{1}{2} \le t \le 1.
\end{cases}
$$

The second coordinate $r$ is continuous because the two formulas agree at
$t = \tfrac{1}{2}$ (both equal $w$). To see that $q$ is continuous, let
$U \subseteq X$ be open. If $z \in U$, then $z \in \overline{\{x\}} \cap \overline{\{y\}}$
forces $x \in U$ and $y \in U$, so $q^{-1}(U) = I$; if $z \notin U$, then
$q^{-1}(U)$ is one of $\emptyset$, $[0, \tfrac{1}{2})$, $(\tfrac{1}{2}, 1]$, or
$[0, \tfrac{1}{2}) \cup (\tfrac{1}{2}, 1]$, all of which are open in $I$. Hence
$\alpha$ is a continuous path from $(x, i)$ to $(y, i)$.

Finally, $\alpha$ is injective. Since $p$ is injective, $r$ is injective on
$[0, \tfrac{1}{2})$ and on $(\tfrac{1}{2}, 1]$, and $r(t) = w$ holds only at
$t = \tfrac{1}{2}$, so $\alpha(\tfrac{1}{2}) = (z, w)$ is not attained
elsewhere. Any $s \in [0, \tfrac{1}{2})$ and $t \in (\tfrac{1}{2}, 1]$ have
distinct first coordinates $q(s) = x \ne y = q(t)$. Thus $X \times Y$ is injectively
path connected. $\blacksquare$
