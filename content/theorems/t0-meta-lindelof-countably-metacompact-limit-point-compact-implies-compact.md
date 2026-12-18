---
name: Limit point compact T₀ meta-Lindelöf countably metacompact spaces are compact
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, limit-point-compact]
conclusion: compact
status: lean
lean: TopologyByExample.compact_of_limitPointCompact_t0_meta_countablyMetacompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[T₀](../properties/t0.md) [meta-Lindelöf](../properties/meta-lindelof.md)
[countably metacompact](../properties/countably-metacompact.md) space is
[compact](../properties/compact.md).

## Proof

Each point [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
so every nonempty closed subset contains a closed point.

If a countable open cover $(U_i)$ has no finite subcover, choose closed points
$y_n$ outside $\bigcup_{i<n}U_i$. Every cover member contains only finitely many
terms. Hence the range is infinite and has no accumulation point, since at
any point $x$ we can take a cover member containing $x$ and remove the
finitely many closed range points in it other than $x$. This contradicts
limit point compactness.

The space is therefore countably compact, and
[a countably compact meta-Lindelöf space is compact](countably-compact-meta-lindelof-implies-compact.md).
$\blacksquare$
