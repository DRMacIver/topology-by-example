---
name: The one-point compactification of the line
status: lean
lean: TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
order: 2
---
## Statement

The circle $S^1$ is homeomorphic to the one-point compactification
$\mathbb{R} \cup \{\infty\}$ of the real line.

## Proof

Let $N = i$. *Stereographic projection* from $N$ sends $z = a + bi \in S^1 \setminus \{N\}$
to the point where the line through $N$ and $z$ meets the real axis,
$$\sigma(a + bi) = \frac{a}{1 - b},$$
and its inverse is
$$\sigma^{-1}(u) = \frac{2u}{u^2 + 1} + \frac{u^2 - 1}{u^2 + 1}\, i .$$
Both formulas are continuous, and a direct computation shows that
$\sigma^{-1}(u)$ has modulus one and is not $N$, that $\sigma(\sigma^{-1}(u)) = u$, and
that $\sigma^{-1}(\sigma(z)) = z$ (using $a^2 = (1 - b)(1 + b)$). So $\sigma$ is a
homeomorphism of $S^1 \setminus \{N\}$ onto $\mathbb{R}$.

Define $h : \mathbb{R} \cup \{\infty\} \to S^1$ by $h(u) = \sigma^{-1}(u)$ and
$h(\infty) = N$. It is a bijection. It is continuous at each real point, since
$\mathbb{R}$ is open in $\mathbb{R} \cup \{\infty\}$. It is continuous at $\infty$:
as $|u| \to \infty$, $\sigma^{-1}(u) \to i = N$, so for each neighbourhood $W$ of
$N$ there is $R$ with $\sigma^{-1}(u) \in W$ for $|u| > R$, and
$\{\infty\} \cup \{u : |u| > R\}$ is a neighbourhood of $\infty$, its complement
$[-R, R]$ being compact. A continuous bijection from a compact space onto a
Hausdorff space is a homeomorphism, and $\mathbb{R} \cup \{\infty\}$ is compact.
$\blacksquare$
