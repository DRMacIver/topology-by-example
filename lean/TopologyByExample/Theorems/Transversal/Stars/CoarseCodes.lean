/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.Coarse
public import TopologyByExample.Theorems.Transversal.Stars.Codes
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaOpenCodes
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Simultaneous Fσ codes for open sets and converging sets

The antichains with distinct parents form a compact family. In a
bijective enumeration a code represents an open set if the apex
is absent or the complement is covered by finitely many tests.
Reindexing gives the same complexity on every countable support.
The positive codes are unchanged from the finer topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.TransversalStars.Coarse

/-- Antichains avoiding the root, with no repeated parent, form a compact family. -/
theorem isCompact_tests : IsCompact {v : Point → Bool | Test {x | v x = true}} :=
  (closed_pairs fun x y ↦ x ≠ root ∧
    (x ≠ y → ¬(x <:+ y ∨ y <:+ x) ∧ List.tail x ≠ List.tail y)).isCompact

private def negate (z : ℕ → Bool) (i : ℕ) : Bool := !(z i)

private theorem continuous_negate : Continuous negate :=
  continuous_pi fun i ↦ (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)

private theorem decode_negate (z : ℕ → Bool) : decode (negate z) = (decode z)ᶜ := by
  ext i
  change (!(z i)) = true ↔ z i ≠ true
  cases z i <;> decide

private theorem open_equiv (e : ℕ ≃ Loose) (z : ℕ → Bool) :
    z ∈ openCodes e ↔ z (e.symm apex) ≠ true ∨ FinitelyCovered Test (e '' decode (negate z)) := by
  have hr : apex ∈ e '' decode z ↔ z (e.symm apex) = true := by
    constructor
    · rintro ⟨i, hi, he⟩
      rwa [← he, Equiv.symm_apply_apply]
    exact fun h ↦ ⟨_, h, e.apply_symm_apply apex⟩
  have hc : e '' decode (negate z) = (e '' decode z)ᶜ := by
    rw [decode_negate, image_compl_eq e.bijective]
  constructor
  · rintro ⟨U, hu, he⟩
    have ho : IsOpen (e '' decode z) := by rwa [he, image_preimage_eq _ e.surjective]
    by_cases hz : z (e.symm apex) = true
    · exact .inr ((ho (hr.mpr hz)).mono hc.subset)
    exact .inl hz
  intro h
  exact ⟨e '' decode z, fun hx ↦ (h.resolve_left (not_not.mpr (hr.mp hx))).mono hc.symm.subset,
    (preimage_image_eq _ e.injective).symm⟩

private theorem open_bijective (e : ℕ ≃ Loose) : IsSigmaCompact (openCodes e) := by
  obtain ⟨K, hk, he⟩ := finiteCover_codes_eq_iUnion_closed isCompact_tests (shift.symm ∘ e)
  let U := {z : ℕ → Bool | z (e.symm apex) = true}ᶜ
  have hu : IsClosed U := ((isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous (fun z : ℕ → Bool ↦ z (e.symm apex)) from continuous_apply _)).isClosed_compl
  refine ⟨fun n ↦ U ∪ negate ⁻¹' K n, fun n ↦
    (hu.union ((hk n).preimage continuous_negate)).isCompact, ?_⟩
  ext z
  rw [open_equiv]
  constructor
  · intro h
    obtain ⟨n, hn | hn⟩ := mem_iUnion.mp h
    · exact .inl hn
    exact .inr (he.symm.subset (mem_iUnion.mpr ⟨n, hn⟩))
  rintro (h | h)
  · exact mem_iUnion.mpr ⟨0, .inl h⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.subset h)
  exact mem_iUnion.mpr ⟨n, .inr hn⟩

/-- The topology has σ-compact codes, even after taking arbitrary traces. -/
theorem sigmaCompact_openCodes (f : ℕ → Loose) : IsSigmaCompact (openCodes f) := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Loose) := nonempty_equiv_of_countable
  exact sigmaCompact_openCodes_of_subset (open_bijective e) fun y _ ↦ e.surjective y

/-- An Fσ presentation of the open codes along every sequence. -/
theorem openCodes_eq_iUnion_closed (f : ℕ → Loose) :
    ∃ K : ℕ → Set (ℕ → Bool), (∀ m, IsClosed (K m)) ∧ openCodes f = ⋃ m, K m := by
  obtain ⟨K, hk, he⟩ := sigmaCompact_openCodes f
  exact ⟨K, fun i ↦ (hk i).isClosed, he.symm⟩

/-- Changing the topology leaves the entire positive family unchanged. -/
theorem convergingFamily_eq (f : ℕ → Loose) :
    convergingFamily apex f = convergingFamily root (shift.symm ∘ f) := by
  ext I
  exact converges_iff (f '' I)

/-- An Fσ presentation of the convergence codes along every sequence. -/
theorem codes_eq_iUnion_closed (f : ℕ → Loose) :
    ∃ K : ℕ → Set (ℕ → Bool), (∀ m, IsClosed (K m)) ∧
      TallIdeal.codes (convergingFamily apex f) = ⋃ m, K m := by
  rw [convergingFamily_eq]
  exact TransversalStars.codes_eq_iUnion_closed _

/-- The codes for convergence at the apex are σ-compact. -/
theorem sigmaCompact_codes (f : ℕ → Loose) :
    IsSigmaCompact (TallIdeal.codes (convergingFamily apex f)) := by
  rw [convergingFamily_eq]
  exact TransversalStars.sigmaCompact_codes _

/-- The positive family remains analytic along every sequence. -/
theorem analytic_codes (f : ℕ → Loose) :
    MeasureTheory.AnalyticSet (TallIdeal.codes (convergingFamily apex f)) := by
  rw [convergingFamily_eq]
  exact TransversalStars.analytic_codes _

/-- Every point of the antichain topology has σ-compact convergence codes. -/
theorem sigmaCompact_codes_at (y : Loose) (f : ℕ → Loose) :
    IsSigmaCompact (TallIdeal.codes (convergingFamily y f)) := by
  rcases eq_or_ne y apex with rfl | hy
  · exact sigmaCompact_codes f
  exact sigmaCompact_codes_of_isolated (isolated y hy) f

end TopologyByExample.Alpha.TransversalStars.Coarse
