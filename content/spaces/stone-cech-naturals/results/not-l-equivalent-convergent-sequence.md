---
name: 'Not $l$-equivalent to a compactum with a convergent sequence'
status: lean
lean: TopologyByExample.CpLinear.not_lEquivalent_betaNat
---
## Statement

Let $Y$ be a compact Hausdorff space containing an injective sequence converging to a point of
$Y$. Then there is no linear homeomorphism from $C_p(\beta\mathbb{N})$ onto $C_p(Y)$; that is,
$\beta\mathbb{N}$ and $Y$ are not $l$-equivalent.

## Proof

Suppose $h : C_p(\beta\mathbb{N}) \to C_p(Y)$ is a linear homeomorphism, and let $s_n \to y$ with
the $s_n$ distinct and different from $y$. By the closed graph theorem $h$ and $h^{-1}$ are bounded
for the supremum norms. There are continuous $\psi_n : Y \to [0, 1]$ with pairwise disjoint
supports, $\psi_n(s_n) = 1$ and $\psi_n(y) = 0$. Put $u_k = h^{-1}(\psi_k)$ and
$\lambda_n(g) = h(g)(s_n) - h(g)(y)$. The functionals $\lambda_n$ are uniformly bounded, tend to
$0$ pointwise and satisfy $\lambda_n(u_k) = \delta_{kn}$; each value $h^{-1}(f)(m)$ depends only
on the values of $f$ on a finite set, so the $u_k$ are point-finite on $\mathbb{N}$, and their
finite sums are uniformly bounded on $\mathbb{N}$.

No such system exists in $C(\beta\mathbb{N})$. For $A \subseteq \mathbb{N}$ let $G_A$ be the
continuous extension of $\sum_{k \in A} u_k$ from $\mathbb{N}$ to $\beta\mathbb{N}$, and put
$\Theta_n(A) = \lambda_n(G_A) - [n \in A]$. Each $\Theta_n$ is bounded, additive on disjoint sets
and zero on singletons, hence nonzero on only countably many members of any almost disjoint
family. Taking an uncountable almost disjoint family, some member $B$ has $\Theta_n(B) = 0$ for
every $n$, so $\lambda_n(G_B) = 1$ for the infinitely many $n \in B$, contradicting
$\lambda_n(G_B) \to 0$. $\blacksquare$
