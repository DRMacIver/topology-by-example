---
name: Pseudocompactness of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.pseudocompact, arg1.countably-compact]
  - [~arg1.countably-compact, result.pseudocompact]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.pseudocompactSpace_iff
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.pseudocompactSpace_iff.mp, TopologyByExample.AlexandroffDuplicate.pseudocompactSpace_iff.mpr⟩"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[pseudocompact](../properties/pseudocompact.md) if and only if $X$ is
[countably compact](../properties/countably-compact.md).

## Proof

If $X$ is countably compact, then so is
[its duplicate](alexandroff-duplicate-countably-compact.md), which is therefore
pseudocompact.

Otherwise choose a sequence in $X$ with no cluster point. Its range $A$ is infinite
and every $x$ has an open neighbourhood $U$ meeting $A$ in a finite set $F$. Then
$B(U,F)$ misses $E=o[A]$. This makes $E$ a closed set of isolated points in $D(X)$.

Choose distinct points $e_n$ of $E$. Give $e_n$ the value $n$ and all other points the
value zero. This unbounded function is continuous since it is locally constant on $E$
and on its open complement.

For example, the cocountable topology on an uncountable set is pseudocompact since any
two nonempty open sets meet, forcing every continuous real function to be constant.
Yet a sequence of distinct points has no cluster point, since deleting all terms
except a given point leaves an open neighbourhood of that point. Thus the duplicate
fails to be pseudocompact. $\blacksquare$
