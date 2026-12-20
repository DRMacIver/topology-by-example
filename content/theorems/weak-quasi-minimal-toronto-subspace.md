---
name: A full Toronto subspace in a weakly quasi-minimal space
kind: general
concerns:
  properties: [toronto]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.toronto_of_subset
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

Call $X$ *weakly quasi-minimal* if it embeds into every subspace of
cardinality $|X|$. If $X$ is weakly quasi-minimal and has a
[Toronto subspace](../properties/toronto.md) of cardinality $|X|$,
then $X$ is Toronto.

## Proof

By weak quasi-minimality, $X$ embeds into the given Toronto subspace.
Apply the [embedding criterion](toronto-full-embedding.md). $\blacksquare$
