---
name: 'Existence of compact sets of countable character in private co-countable extensions'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.has-compact-set-of-countable-character, arg2.has-compact-set-of-countable-character]
  - [~arg2.has-compact-set-of-countable-character, result.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.witness_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.witness_iff.mp,
  TopologyByExample.PrivateCocountableExtension.witness_iff.mpr⟩
---
## Statement

For nonempty spaces $X$ and $N$, the [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if $N$ does.

## Proof

Such a set in one copy retains its countable character in the extension, since the copy is
open. Conversely, let $K$ be such a set in the extension. It
[misses $X$](private-cocountable-extension-compact-character-base.md), so choose a copy
$C$ meeting it. Since $C$ is closed, $K\cap C$ is compact. Trace a countable open
neighbourhood base of $K$ on $C$. These traces form a neighbourhood base of $K\cap C$
in $C$, since any relative open neighbourhood of $K\cap C$ becomes an open neighbourhood
of $K$ upon adjoining the complement of $C$. $\blacksquare$
