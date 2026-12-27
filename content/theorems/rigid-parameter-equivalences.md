---
name: The action of homotopy equivalences on the parameters
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.existsUnique_parameterHomeomorph
---
## Statement

Every homotopy equivalence $e:B\to B$ of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md)
determines a unique homeomorphism $h:P\to P$ with $h\circ p=p\circ e$.

## Proof

Let $g$ be a homotopy inverse of $e$. For $b\in B$ we have
$p(ge(b))=p(b)$ by [rigidity](rigid-parameter-open.md).
Choose $u$ homotopic to the identity
[moving $ge(b)$ to $s(p(b))$](rigid-parameter-move.md).
Applying rigidity to $eug$ at $e(b)$ gives
$$
p(e(s(p(b))))=p(e(b)).
$$
Thus $h=pes$ works, and interchanging $e$ and $g$ gives the
corresponding identity for $k=pgs$. Both $hk$ and $kh$ are the
identity after precomposition with $p$, by rigidity of $eg$ and
$ge$. Since $p$ is onto and $h,k$ are continuous, $h$ is a
homeomorphism, unique by surjectivity. $\blacksquare$
