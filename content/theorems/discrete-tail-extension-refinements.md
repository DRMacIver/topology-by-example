---
name: Open cover refinements of discrete tail extensions
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.submetacompact, arg1.submetacompact]
  - [~arg1.submetacompact, result.submetacompact]
  - [~result.subparacompact, arg1.subparacompact]
  - [~arg1.subparacompact, result.subparacompact]
status: lean
lean: TopologyByExample.DiscreteTailExtension.submetacompact_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.submetacompact_iff.mp,
   TopologyByExample.DiscreteTailExtension.submetacompact_iff.mpr,
   TopologyByExample.DiscreteTailExtension.subparacompact_iff.mp,
   TopologyByExample.DiscreteTailExtension.subparacompact_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
is [submetacompact](../properties/submetacompact.md) if and only if $X$ is.
The same holds for [subparacompactness](../properties/subparacompact.md).

## Proof

The extension is the countable union of the closed copy of $X$ and
the closed discrete rows of leaves. Each row has both properties by
taking the singleton cover. Apply the closed union theorems for
[submetacompactness](submetacompact-closed-unions.md) and
[subparacompactness](subparacompact-closed-unions.md).

Conversely, lift an open cover of the roots to open sets in the
extension and add the complement of the roots. Restrict the resulting
sequence of refining covers to the roots. Restriction preserves
coverage and cannot increase the multiplicity at any root.
$\blacksquare$
