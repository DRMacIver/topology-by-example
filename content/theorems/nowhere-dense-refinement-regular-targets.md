---
name: 'Continuous maps out of the α-topology'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
  properties: [regular]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.continuous_iff
---
## Statement

Let $Y$ be [regular](../properties/regular.md). A map $f:X\to Y$
is continuous if and only if it is continuous from the
[nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$.

## Proof

Refining the source preserves continuity. Conversely suppose $f$ is
continuous on $X^\alpha$. Fix $x\in X$ and a neighbourhood $W$ of
$f(x)$. Take a closed neighbourhood $F\subseteq W$ of $f(x)$.
Choose $U$ open and $E$ nowhere dense in $X$ with
$x\in U\setminus E\subseteq f^{-1}(F)$.

Every $y\in U$ lies in the refined closure of $U\setminus E$.
Indeed, if $V\setminus D$ is a basic refined neighbourhood of $y$,
then $U\cap V$ is nonempty and open in $X$, so it contains a point
outside the nowhere dense set $E\cup D$. Since $f^{-1}(F)$ is
refined closed, it contains $U$. This proves continuity at $x$ in
the original topology. $\blacksquare$
