---
name: Finite Cantor–Bendixson rank and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.OpenExtension.rank_transfer
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) if and only if $X$ has finite Cantor–Bendixson rank.

## Proof

Taking a Cantor–Bendixson derivative removes the isolated points of the current subspace. A nonisolated point remains nonisolated on enlarging that subspace. Thus every derivative of $X$ is contained in the corresponding derivative of the extension, giving one implication.

Conversely $X$ is open in the extension, so isolation of any old point in any subspace can be tested in its intersection with $X$. By induction, each derivative of the extension intersects $X$ in the corresponding derivative of $X$. Once this intersection is empty at most the added point remains, and one further derivative is empty. $\blacksquare$
