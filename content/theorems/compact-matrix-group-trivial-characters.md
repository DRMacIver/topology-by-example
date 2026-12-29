---
name: Trivial characters force zero centre in the complexified Lie algebra
kind: general
status: lean
lean: TopologyByExample.MaltsevCompact.Lie.Model.centreFree
concerns:
  properties: [compact, connected, admits-topological-group-structure]
---
## Statement

Let $G$ be a group with a [compact](../properties/compact.md)
[connected](../properties/connected.md) topology and an injective continuous
homomorphism $\rho:G\to U(n)$ into a finite-dimensional unitary group.
Suppose every continuous character $G\to\mathbb C^\times$ is trivial.
Here a *character* means a group homomorphism.
If $\mathfrak g$ is the real Lie algebra of $\rho(G)$, then
$L=\mathfrak g+i\mathfrak g$ has zero centre.

## Proof

Compactness identifies $G$ homeomorphically with its image, a closed
subgroup of $U(n)$. The Lie algebra $\mathfrak g$ consists of the
skew-Hermitian matrices $A$ with $\exp(tA)\in\rho(G)$ for all real $t$.
By the closed subgroup theorem its exponential contains an identity
neighbourhood, which generates $\rho(G)$ by connectedness.

Suppose $A\in\mathfrak g$ commutes with $L$. It then commutes with
$\rho(G)$. If $A\ne0$, unitary diagonalisation gives a nonzero eigenvalue
$ir$ with $r$ real. Its eigenspace $V$ is invariant under $\rho(G)$.
Taking the determinant of $\rho(g)$ on $V$ gives a continuous character
whose value at any $g$ with $\rho(g)=\exp(tA)$ is
$\exp(irt\dim_{\mathbb C}V)$. This is nontrivial, a contradiction.

The space $L$ is closed under adjoints. Hence if $A+iB$ is central in
$L$ with $A,B\in\mathfrak g$, its adjoint $-A+iB$ is central too.
Thus $A$ and $B$ are central and both vanish. $\blacksquare$
