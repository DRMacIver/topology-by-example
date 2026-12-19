---
name: Topology of a double cofinite-point extension
kind: transfer
operator: double-cofinite-point
clauses:
  - [result.compact]
  - [~arg1.t1, result.t1]
  - [~result.t2, arg1.finite]
  - [~arg1.connected, arg1.finite, result.connected]
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
  - [~arg1.noetherian, result.noetherian]
  - [~result.finite, arg1.finite]
  - [~arg1.finite, result.finite]
status: lean
lean: TopologyByExample.CofinitePoint.Double.basic
---
## Statement

The [double cofinite-point extension](../operators/double-cofinite-point.md)
$E_2(X)$ is [compact](../properties/compact.md). It is [T₁](../properties/t1.md)
if $X$ is, and can be [Hausdorff](../properties/t2.md) only if $X$ is
finite. It is [connected](../properties/connected.md) whenever $X$ is
infinite and connected. It is [separable](../properties/separable.md)
exactly when $X$ is, and [finite](../properties/finite.md) exactly when
$X$ is. If $X$ is [Noetherian](../properties/noetherian.md), then so is
$E_2(X)$.

## Proof

The extension is [compact](cofinite-point-compact.md), as any open cover
contains a member missing only finitely many points. For $X$ T₁ the
complement of every singleton is open. If the extension were Hausdorff,
the two added points would have disjoint cofinite neighbourhoods, forcing
$X$ to be finite. For infinite $X$ every nonempty open set meets $X$,
so connectedness passes by density. A countable dense set in $X$ remains
dense after adjoining the two points to it, and the trace on the open
subspace $X$ of a countable dense set is dense there. Finiteness is
unchanged by adding two points. Finally, if every subset of $X$ is
compact, every subset of $E_2(X)$ is a union of a compact subset of $X$
and a finite set, hence compact. $\blacksquare$
