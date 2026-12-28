---
name: Sequential Katětov extensions of $T_1$ spaces
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.sequential, arg1.quasi-h-closed]
status: lean
lean: TopologyByExample.KatetovExtension.quasiHClosed_of_sequential_t1
lean_proof: fun ht h ↦ @TopologyByExample.KatetovExtension.quasiHClosed_of_sequential_t1 _ _ ht h
---
## Statement

If $X$ is [$T_1$](../properties/t1.md), then $X$ is sequentially
closed in its [Katětov extension](../operators/katetov-extension.md)
$\kappa(X)$. In particular, if the extension is
[sequential](../properties/sequential.md), then $X$ is
[quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Suppose a sequence from $X$ converges to an added point $p$.
At each $x\in X$ take an open neighbourhood $U$ absent from the
trace $p$. The exterior of $U$ belongs to $p$, so the sequence
eventually misses $U$.

Thus each term occurs only finitely often, and we can pass to
an injective subsequence. The set $E$ of its even terms is
closed in $X$. Indeed, each $x\notin E$ has an open neighbourhood
meeting $E$ in only finitely many points, which we may delete by
the $T_1$ property. If $X\setminus E$ belongs to $p$, the even
terms cannot converge to $p$. Otherwise the exterior of $X\setminus E$
belongs to $p$, excluding all odd terms. This proves sequential
closedness.

If $\kappa(X)$ is sequential, then $X$ is closed and
[dense](katetov-extension-dense.md) in it. Thus it coincides with
the extension, which is [quasi-H-closed](katetov-extension-quasi-h-closed.md).
$\blacksquare$
