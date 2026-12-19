---
name: Periodic homeomorphisms and compact open sets
kind: implication
hypotheses: [compact-open-basis, torsion-homeomorphism-group]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.compactOpen_of_prespectral_torsion
---
## Statement

If $X$ has a [basis of compact open sets](../properties/compact-open-basis.md)
and [every homeomorphism has finite order](../properties/torsion-homeomorphism-group.md),
then its homeomorphism group is a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

Write $[K,U]$ for the set of homeomorphisms taking $K$ into $U$.
Suppose $g(f(K))\subseteq U$ with $K$ compact and $U$ open. A finite
union $V$ of compact open sets covers $f(K)$ and lies in $g^{-1}(U)$.
Then $[K,V]\times[V,U]$ witnesses continuity of composition.

If $f^{-1}(K)\subseteq U$, choose a compact open $V$ with
$K\subseteq V\subseteq f(U)$ in the same way. For every $g$ in the
neighbourhood $[f^{-1}(V),V]$ of $f$, the homeomorphism $g\circ f^{-1}$
maps $V$ into itself. Its inverse is a nonnegative power of it, so
$f\circ g^{-1}$ also maps $V$ into itself. Thus
$g^{-1}(K)\subseteq f^{-1}(V)\subseteq U$, proving continuity of inversion. $\blacksquare$
