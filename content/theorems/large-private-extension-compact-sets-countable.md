---
name: Compact sets in large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: compact-sets-countable
status: lean
lean: TopologyByExample.LargePrivateExtension.compactSetsCountable_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ has [only countable compact subsets](../properties/compact-sets-countable.md)
if and only if $X$ does.

## Proof

The property passes to $X$ by the embedding $i$. Conversely,
let $K$ be compact in the extension. It contains only finitely many
leaves, since any countably infinite set of leaves in $K$ would
be a closed discrete subspace of $K$, hence compact. The remaining
points lie in $i(\pi(K))$, which is countable if every compact subset
of $X$ is countable. $\blacksquare$
