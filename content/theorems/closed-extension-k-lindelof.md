---
name: A closed extension is k-Lindelöf iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: k-lindelof
status: lean
lean: TopologyByExample.ClosedExtension.kLindelof_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[$k$-Lindelöf](../properties/k-lindelof.md) if and only if $X$ is.

## Proof

Write $p$ for the new point. Adjoining $p$ gives a bijection from
the proper open subsets of $X$ to the nonempty proper open subsets
of $X^+$. Its inverse takes the trace on $X$.

This bijection takes $k$-covers to $k$-covers in both directions.
Indeed, each compact subset of $X^+$ meets the
[closed subspace $X$](closed-extension-closed-subspace.md) in a
compact subset of $X$. Conversely, for a compact $K\subseteq X$
the set $K\cup\{p\}$ is compact in $X^+$. Thus any $k$-cover of
$X^+$ contains a nonempty member covering $K\cup\{p\}$.

Since the empty set may be discarded from a $k$-cover of $X^+$,
the existence of countable $k$-subcovers transfers both ways.
$\blacksquare$
