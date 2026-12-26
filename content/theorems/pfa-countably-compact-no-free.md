---
name: 'Under $\mathsf{PFA}$, regular countably compact spaces without uncountable free sequences are compact'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.compact_tight_of_pfa_no_free
concerns:
  properties: [regular, countably-compact, compact, countable-tightness]
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), a
[regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md) space with no
[free $\omega_1$-sequence](countably-compact-no-free-implies-countable-tightness.md)
is [compact](../properties/compact.md) and has
[countable tightness](../properties/countable-tightness.md).

## Proof

The absence of a free $\omega_1$-sequence
[gives countable tightness](countably-compact-no-free-implies-countable-tightness.md).
If the space were noncompact, applying the
[free sequence theorem](pfa-free-sequence-from-countably-compact-subspace.md)
to the whole space as a subset of itself would give such a sequence.
$\blacksquare$
