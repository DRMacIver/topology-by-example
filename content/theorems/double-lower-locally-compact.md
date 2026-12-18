---
name: Local compactness of double lower Vietoris extensions
kind: transfer
operator: double-lower
clauses:
  - [~arg1.locally-compact, result.locally-compact]
status: lean
lean: TopologyByExample.DoubleLower.locallyCompact
lean_proof: 'fun h ↦ @TopologyByExample.DoubleLower.locallyCompact X _ h'
---
## Statement

The [double lower Vietoris extension](../operators/double-lower.md)
of a locally compact space is locally compact.

## Proof

Each sheet is locally compact by
[local compactness of the finite lower hyperspace](finite-lower-locally-compact.md)
and [preservation under private extension](private-extension-locally-compact.md).
Since the sheets are open this settles their points.

At a base point $x$, let the given open neighbourhood have traces
$U,V_0,V_1$. Choose a compact neighbourhood $A$ of $x$ in $U$. On
each sheet, $f[A]$ is a compact subset of $V_i$. Cover it by finitely
many interiors of compact neighbourhoods in $V_i$ and let $B_i$ be the
union of those compact neighbourhoods. The set with traces $A,B_0,B_1$
is compact as a finite union. It contains the open set obtained by
taking the interior of each trace, since $f[A]$ lies in both sheet
interiors. Thus it is a compact neighbourhood of $x$ inside the
given one. $\blacksquare$
