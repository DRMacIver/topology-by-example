---
name: A two-pole extension is Noetherian iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.TwoPoleExtension.noetherianSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[Noetherian](../properties/noetherian.md) if and only if $X$ is Noetherian.

## Proof

A space is Noetherian if and only if every subset is compact.

*If $X$ is Noetherian.* Every subset $A \subseteq S(X)$ is the union of $A \cap X$ and
the finite set $A \cap \{p, q\}$. Since $A \cap X$ is compact in $X$, its image in $S(X)$
is compact, and adding finitely many points preserves compactness.

*If $S(X)$ is Noetherian.* Every subset of $X$ is compact in $S(X)$, hence compact in the
[subspace $X$](two-pole-extension-open-embedding.md). $\blacksquare$
