---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, countably tight finite-dimensional pseudoradial spaces with unique sequential limits are $k_2$-Hausdorff'
kind: implication
hypotheses: [countable-tightness, unique-sequential-limits, pseudoradial, finite-dimensional]
conclusion: k2-hausdorff
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.OrdinalCopies.kTwo_finite
lean_proof: "TopologyByExample.OrdinalCopies.kTwo_finite (TopologyByExample.SetTheory.PFAFor.base a1) a2"
references:
- source: bella-dow-hernandez-gutierrez-2019
  locator: 'Section “Forcing copies of $\omega_1$”'
  note: The ordinal selection argument adapts this forcing to distinguish continuous images.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [finite-dimensional](../properties/finite-dimensional.md)
[pseudoradial](../properties/pseudoradial.md) space of
[countable tightness](../properties/countable-tightness.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The proof of the [countable-dimensional case](pfa-countable-dimensional-us-k2-hausdorff.md)
uses the dimension assumption only to find a nonempty closed piece of
a compact Hausdorff domain on which a given map is constant, cut out
by at most $\aleph_1$ open sets. The
[finite-dimensional neighbourhood test argument](pfa-finite-dimensional-us-k2-sequential.md)
gives such a piece for any continuous map into the present space.
Apply it to the first map, then to the second on the resulting piece.
The combined tests and ordinal selection give the same contradiction.
$\blacksquare$
