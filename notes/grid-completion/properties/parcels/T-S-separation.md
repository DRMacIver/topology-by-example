# Parcel T-S: functionally Hausdorff, semiregular

Brief for one agent. Size: **small**. Depends on: F0 (which provides the regular-open API). Parallel with
the other T parcels.

Read: research note §1.4, §1.5, §2.2 table "T-S", §2.5 (rows FH, SR). Name trap: the book's "Urysohn"
is functionally Hausdorff; our `urysohn` (Mathlib `T25Space`) is T₂½.

## Lean file

`lean/TopologyByExample/Wip/GridSeparation.lean` (final: append to `Theorems/Separation.lean` or a new
`Theorems/SeparationRefinements.lean`; the integration parcel decides).

## To prove

- completely regular ∧ T₀ ⇒ functionally Hausdorff (through R₀ ∧ T₀ ⇒ T₁);
- totally separated ⇒ functionally Hausdorff;
- functionally Hausdorff ⇒ T₂½ (`T25Space`);
- regular ⇒ semiregular;
- hyperconnected ∧ semiregular ⇒ indiscrete;
- extremally disconnected ∧ semiregular ⇒ zero-dimensional (`ZeroDimensionalSpace` via a clopen base:
  `zeroDimensionalSpace_iff_isTopologicalBasis_isClopen`).

Optional, cheap: semiregular and functionally Hausdorff are invariant under the Kolmogorov quotient
(`Theorems/SeparationQuotient.lean` has the pattern).

Transfers: functionally Hausdorff over sum (iff), product (iff, nonempty), countable power (iff);
semiregular: sum (iff), product and countable power (⇐).

## Not yours

The regular-open API and invariance (F0).

## Done when

As T-D.
