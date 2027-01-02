---
name: 'Continuous images of a generalised tower with the finite sets give $\alpha_2$ on branches'
kind: general
concerns:
  spaces: [cantor-set]
  properties: [alpha-2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.generalized_tower_images
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
In [Cantor space](../spaces/cantor-set/index.md) identify subsets
of $\mathbb N$ with their characteristic functions. Write
$L=\mathrm{Fin}\cup\{x[\mathbb N]:x\in X\}$, where
$\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

For every continuous $g:L\to 2^{\mathbb N}$, the
[one-point compactification](../operators/one-point-compactification.md)
$K(g[L])$ of the [Ψ-space of the branches](../families/psi-spaces/index.md)
of $g[L]$ has [$\alpha_2$](../properties/alpha-2.md).

## Proof

The space $L$ satisfies
[$S_1(\Gamma,\Gamma)$](alpha-branch-tower-gamma.md).
Apply the [closed membership criterion](alpha-gamma-closed-tests.md)
to the family indexed by $z\in L$ whose member at $z$ consists of
the codes of all finite prefixes of $g(z)$. For a fixed prefix,
membership means that $g(z)$ lies in its cylinder. The cylinder
is clopen and $g$ is continuous, so the membership set is closed
in $L$.

The distinct members of this family are exactly the branches of
$g[L]$. Repetitions leave unchanged the condition of meeting
each branch only finitely often. Thus the
[compactified Ψ-space test](compact-psi-alpha-correspondence.md)
gives $\alpha_2$ on $K(g[L])$. $\blacksquare$
