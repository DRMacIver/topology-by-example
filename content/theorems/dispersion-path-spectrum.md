---
name: "Cardinal spectrum under path connectedness and uniqueness of sequential limits"
kind: general
concerns:
  properties: [path-connected, unique-sequential-limits, totally-disconnected, nondegenerate]
status: lean
lean: TopologyByExample.ArcSize.path_spectrum
---
## Statement

Call a set with totally disconnected complement a dispersion set.
Fix an infinite cardinal $\lambda$. Among nondegenerate path-connected
spaces with [unique sequential limits](../properties/unique-sequential-limits.md)
and a dispersion set of size at most $\lambda$, the possible cardinalities
are exactly
$$
\mathfrak c\le\kappa\le\lambda^{\aleph_0}.
$$

## Proof

The lower bound follows because
[smaller spaces with unique sequential limits have only constant paths](unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected.md).
The [bound for nondegenerate path components](path-dispersion-sequence-bound.md)
applies to the whole space. All sizes between these bounds have
[Hausdorff arc-connected witnesses](arc-dispersion-hausdorff-witness.md).
These have unique sequential limits since disjoint neighbourhoods
rule out two limits for one sequence. $\blacksquare$
