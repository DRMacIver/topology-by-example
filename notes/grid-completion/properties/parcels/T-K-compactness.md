# Parcel T-K: limit point compact, pseudocompact, locally relatively compact, σ-locally compact

Brief for one agent. Size: **small**. Depends on: F0. Parallel with the other T parcels.

Read: research note §1.1, §1.6–1.8, §2.2 table "T-K", §2.4 (the false book statement about pseudocompact
normal spaces), §2.5 (rows LPC, PsC, LRC, σLC).

## Lean file

`lean/TopologyByExample/Wip/GridCompactness.lean` (final: `Theorems/CompactnessVariants.lean`).

## To prove

- countably compact ⇒ pseudocompact;
- T₁ ∧ limit point compact ⇒ countably compact (only the converse is in `Theorems/Compactness.lean`);
- normal ∧ pseudocompact ⇒ limit point compact (**real**: an infinite set without accumulation points
  contains a countably infinite closed discrete set; Tietze, `ContinuousMap.exists_extension'`, needs only
  `[NormalSpace X]`). Do not state it with "countably compact": that is false without T₁ (§2.4);
- compact ⇒ locally relatively compact; locally relatively compact ⇒ weakly locally compact; regular ∧
  WLC ⇒ locally relatively compact (R₁ and `IsCompact.closure`);
- σ-locally compact ⇒ σ-compact; ⇒ WLC; σ-compact ∧ WLC ⇒ σ-locally compact (definitional);
- hyperconnected ∧ locally relatively compact ⇒ compact;
- secondary `locally-compact` (Mathlib `LocallyCompactSpace`): wrappers for ⇒ WLC and regular ∧ WLC ⇒ it.

General theorem (grid cells of the rational sequence topology and Mysior's space): *a T₁ space with an
infinite closed discrete set of isolated points is not pseudocompact* (∑ n·1_{xₙ} is a locally finite sum
of continuous functions).

Transfers: LPC over sum (iff); pseudocompact over sum (iff, **needed**), product (⇒ factors, nonempty,
**needed**), countable power (⇒ factor); LRC over sum (iff), product (iff, nonempty).

## Not yours

strongly connected ⇒ pseudocompact and ultraconnected ⇒ limit point compact (T-B); indiscrete ⇒ compact
(F0).

## Done when

As T-D.
