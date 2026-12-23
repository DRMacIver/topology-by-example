---
name: Bernstein extensions that are not k-Lindelöf
kind: transfer
operator: bernstein-extension
clauses:
  - [~arg1.sigma-compact, arg1.countable, ~arg2.t1, arg2.countably-compact, ~result.k-lindelof]
  - [~arg1.t1, arg1.totally-path-disconnected, ~arg2.t1, arg2.countably-compact, ~result.k-lindelof]
status: lean
lean: TopologyByExample.BernsteinExtension.not_kLindelof_of_sigmaCompact
lean_proof: >-
  ⟨fun s t h ↦ or_iff_not_imp_left.mpr fun c ↦ by_contra fun n ↦
  let _ := s; let _ := t; TopologyByExample.BernsteinExtension.not_kLindelof_of_sigmaCompact c n h,
  fun s t h ↦ or_iff_not_imp_left.mpr fun c ↦ by_contra fun n ↦
  let _ := s; let _ := t; TopologyByExample.BernsteinExtension.not_kLindelof_of_path c n h⟩
---
## Statement

Let $N$ be a [$T_1$](../properties/t1.md) space that is not [countably compact](../properties/countably-compact.md). Suppose that $X$
is uncountable and [σ-compact](../properties/sigma-compact.md), or that $X$ is $T_1$ and not
[totally path disconnected](../properties/totally-path-disconnected.md). Then the
[Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is not [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

It suffices to find [an uncountable compact subset](bernstein-extension-uncountable-compact.md) of $X$. If $X$ is the union of countably
many compact sets and is uncountable, then one of these sets is uncountable. If $X$ is $T_1$ and there is a path in $X$ between two
different points, then its range is compact. If the range were countable, it would be a countable $T_1$ space, and hence
[totally path disconnected](countable-t1-implies-totally-path-disconnected.md). But the path joins two different points of it.
$\blacksquare$
