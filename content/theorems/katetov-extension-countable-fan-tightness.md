---
name: Countable fan tightness in the Katětov extension forces feeble compactness
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.countable-fan-tightness, arg1.has-isolated-point, arg1.feebly-compact]
status: lean
lean: TopologyByExample.KatetovExtension.feeblyCompact_of_fanTightness
lean_proof: fun ht h ↦ or_iff_not_imp_left.mpr fun hi ↦ @TopologyByExample.KatetovExtension.feeblyCompact_of_fanTightness _ _ ht hi h
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space without
[isolated points](../properties/has-isolated-point.md).
If its [Katětov extension](../operators/katetov-extension.md)
$\kappa(X)$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [feebly compact](../properties/feebly-compact.md).

## Proof

Suppose a sequence $(U_n)$ of nonempty open sets is locally finite in
$X$. The sets are [open in the extension](katetov-extension-embedding.md),
which is [quasi-H-closed](katetov-extension-quasi-h-closed.md) and
therefore [feebly compact](quasi-h-closed-implies-feebly-compact.md).
There is a point $p$ of the extension every neighbourhood of which
meets infinitely many terms. Local finiteness in $X$ forces $p$ to
be an added point.

The closure of each $T_n=\bigcup_{k\ge n}U_k$ contains $p$. By
countable fan tightness choose finite $B_n\subseteq T_n$ such that
$p\in\overline{\bigcup_n B_n}$. Each point of $X$ has a neighbourhood
missing all sufficiently late $T_n$, so $\bigcup_n B_n$ is locally
finite in $X$. It is therefore
[closed in the extension](katetov-extension-countably-pracompact.md)
and cannot have $p$ in its closure. $\blacksquare$
