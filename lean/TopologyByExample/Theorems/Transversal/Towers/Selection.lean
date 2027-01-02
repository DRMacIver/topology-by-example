/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Gaps
public import TopologyByExample.Theorems.GammaSelection

/-!
# Diagonal γ-selection for generalized towers with finite supports

A single family of intervals serves all rows. It suffices to require
eventual coverage on each fixed tower label only for sufficiently late
rows. This allows an increasing sequence of countable sets of labels to
be treated separately when starting from an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.GeneralizedTower

open ScaleSets SelectionPrinciples CardinalCharacteristics

variable {X : Set (ℕ → ℕ)} {U : ℕ → ℕ → Set (ℕ → Bool)}

/-- Diagonal selection with eventual row coverage. The finite supports
must be covered eventually in every row. -/
theorem diagonal (h : GeneralizedTower X) (ho : ∀ n i, IsOpen (U n i))
    (hf : ∀ x ∈ ScaleSets.finiteSupport, ∀ n, ∀ᶠ i in atTop, x ∈ U n i)
    (he : ∀ x ∈ rangeCode '' X, ∀ᶠ n in atTop, ∀ᶠ i in atTop, x ∈ U n i) :
    ∃ p : ℕ → ℕ, ∀ x ∈ ScaleSets.finiteSupport ∪ rangeCode '' X,
      ∀ᶠ n in atTop, x ∈ U n (p n) := by
  choose P hp L _ hL using fun n k ↦ exists_capture (ho n) (fun x hx ↦ hf x hx n) k k
  let g (k : ℕ) := (Finset.range (k + 1)).sup fun n ↦ L n k
  obtain ⟨K, hk, E, hc, hs, hgap⟩ := h.common_gaps g
  have threshold (x : E) (n : ℕ) : ∃ b : ℕ, (∀ᶠ i in atTop, x.val ∈ U n i) →
      ∀ i ≥ b, x.val ∈ U n i := by
    by_cases ht : ∀ᶠ i in atTop, x.val ∈ U n i
    · obtain ⟨b, hb⟩ := eventually_atTop.mp ht
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨0, fun h' ↦ (ht h').elim⟩
  choose b hb using threshold
  have : Countable E := hc.to_subtype
  obtain ⟨d, hd⟩ := isEventuallyBounded_of_countable (countable_range b)
  choose k hK hkn using fun n ↦ hk.exists_gt (max n (d n))
  have hnk (n) : n ≤ k n := (le_max_left _ _).trans (hkn n).le
  have ht : Tendsto k atTop atTop := tendsto_atTop_mono hnk tendsto_id
  refine ⟨fun n ↦ P n (k n), fun x hx ↦ ?_⟩
  by_cases hE : x ∈ E
  · let y : E := ⟨x, hE⟩
    filter_upwards [he x (hs hE), hd _ (mem_range_self y)] with n hn hm
    exact hb y n hn _ (hm.trans (((le_max_right _ _).trans (hkn n).le).trans (hp n _)))
  filter_upwards [ht.eventually (hgap x hx hE)] with n hn
  apply hL
  have hl : L n (k n) ≤ g (k n) :=
    Finset.le_sup (f := fun i ↦ L i (k n)) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hnk n)))
  exact fun i hi hki hil ↦ hn (hK n) i hi hki (hil.trans_le hl)

/-- The tower codes together with the finite supports satisfy indexed
single selection from sequences of open γ-covers. -/
theorem eventual_selection (h : GeneralizedTower X) :
    IsEventualSelectionSet (ScaleSets.finiteSupport ∪ rangeCode '' X) :=
  fun _ ho he ↦ h.diagonal ho (fun x hx ↦ he x (.inl hx))
    (fun x hx ↦ Eventually.of_forall (he x (.inr hx)))

end TopologyByExample.Alpha.GeneralizedTower
