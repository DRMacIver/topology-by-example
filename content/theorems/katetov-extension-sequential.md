---
name: Sequential Katětov extensions of spaces without isolated points
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.sequential, arg1.has-isolated-point, arg1.quasi-h-closed]
status: lean
lean: TopologyByExample.KatetovExtension.quasiHClosed_of_sequential
lean_proof: fun ht h ↦ or_iff_not_imp_left.mpr fun hi ↦ @TopologyByExample.KatetovExtension.quasiHClosed_of_sequential _ _ ht hi h
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space without
[isolated points](../properties/has-isolated-point.md).
If its [Katětov extension](../operators/katetov-extension.md)
$\kappa(X)$ is [sequential](../properties/sequential.md),
then $X$ is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Suppose a sequence from $X$ converges to an added point $p$. It has
a cluster point in $\kappa(X)$, hence also a cluster point $x$ in
$X$ by the [closed range argument](katetov-extension-countably-pracompact.md).
Choose an open neighbourhood $U$ of $x$ missing from the trace $p$.
Then $X\setminus\overline U$ belongs to $p$, giving a neighbourhood of
$p$ disjoint from $U$. This contradicts convergence to $p$.

Thus $X$ is sequentially closed in $\kappa(X)$. By sequentiality it is
closed, and by [density](katetov-extension-dense.md) it is all of
$\kappa(X)$. The extension is
[quasi-H-closed](katetov-extension-quasi-h-closed.md). $\blacksquare$
