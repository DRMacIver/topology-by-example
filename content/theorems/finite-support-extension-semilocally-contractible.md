---
name: Semilocal contractibility of finite support extensions
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.zero-dimensional, ~arg1.t1, ~arg1.locally-compact, ~result.semilocally-contractible, arg1.discrete]
status: lean
lean: TopologyByExample.FiniteSupportExtension.discrete_of_semiContractible
lean_proof: >-
  fun hz ht hl ↦ by let := hz; let := ht; let := hl; exact TopologyByExample.FiniteSupportExtension.discrete_of_semiContractible
---
## Statement

Suppose that $X$ is [locally compact](../properties/locally-compact.md),
[zero-dimensional](../properties/zero-dimensional.md) and [$T_1$](../properties/t1.md).
If its [finite support extension](../operators/finite-support-extension.md)
is [semilocally contractible](../properties/semilocally-contractible.md),
then $X$ is [discrete](../properties/discrete.md).

## Proof

Suppose that the inclusion of a neighbourhood of $x\in X$ into $F(X)$
is homotopic to a constant. Take a compact neighbourhood $K$ of $x$ in
the trace of this neighbourhood on $X$. The homotopy restricted to
$K\times[0,1]$ has compact image, so lies in a subspace consisting of
$X$ and the vertices supported by a fixed finite set $A$.

For each $y\in K\setminus A$ the path traced out by $y$ is constant.
Indeed, a clopen neighbourhood of $y$ in $X$ missing $A$ and the support
of any given other point separates the two within this subspace. Thus
$K\setminus A$ contains at most one point, the common endpoint of the
homotopy. The finite neighbourhood $K$ makes $x$ isolated. $\blacksquare$
