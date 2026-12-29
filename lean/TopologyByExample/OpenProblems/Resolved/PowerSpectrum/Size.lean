/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Rows
public import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Cardinal bounds for the construction

The span of fewer than an infinite cardinal many vectors is still smaller
than that cardinal. Countably supported vectors form a submodule closed
under all ultrafilter limits and small enough for scheduling.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Submodule

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

open scoped Cardinal

variable {B V : Type}

/-- Finite linear combinations over a finite field preserve a strict infinite bound. -/
theorem span_lt [AddCommGroup V] [Module Bit V] {S : Set V} {a : Cardinal}
    (ha : ℵ₀ ≤ a) (hS : #S < a) : #(span Bit S) < a := by
  rcases finite_or_infinite S with h | h
  · have : Finite (span Bit S) := (finite_span (finite_coe_iff.mp h)).to_subtype
    exact mk_lt_aleph0.trans_le ha
  have hm : #(span Bit S) ≤ #(S →₀ Bit) := by
    refine mk_le_of_surjective (f := fun c : S →₀ Bit ↦
      (⟨Finsupp.linearCombination Bit Subtype.val c,
        (Finsupp.mem_span_iff_linearCombination _ _ _).mpr ⟨c, rfl⟩⟩ : span Bit S)) ?_
    rintro ⟨v, hv⟩
    obtain ⟨c, hc⟩ := (Finsupp.mem_span_iff_linearCombination _ _ _).mp hv
    exact ⟨c, Subtype.ext hc⟩
  rw [mk_finsupp_of_infinite] at hm
  exact hm.trans_lt (max_lt hS (mk_lt_aleph0.trans_le ha))

/-- Functions depending on only countably many base points. -/
def supported (B : Type) : Submodule Bit (Cube B) where
  carrier := {x | ∃ S : Set B, S.Countable ∧ ∀ a b, EqOn a b S → x a = x b}
  zero_mem' := ⟨∅, countable_empty, fun _ _ _ ↦ rfl⟩
  add_mem' := by
    rintro x y ⟨S, hS, hx⟩ ⟨T, hT, hy⟩
    refine ⟨S ∪ T, hS.union hT, fun a b h ↦ ?_⟩
    exact congrArg₂ (· + ·) (hx a b (h.mono subset_union_left)) (hy a b (h.mono subset_union_right))
  smul_mem' := by
    rintro c x ⟨S, hS, hx⟩
    exact ⟨S, hS, fun a b h ↦ congrArg (c • ·) (hx a b h)⟩

theorem base_supported : base B ≤ supported B := by
  refine span_le.mpr ?_
  rintro _ ⟨b, rfl⟩
  exact ⟨{b}, countable_singleton _, fun _ _ h ↦ h (mem_singleton b)⟩

theorem ulim_supported (p : Ultrafilter ℕ) {s : ℕ → Cube B}
    (hs : ∀ n, s n ∈ supported B) : ulim p s ∈ supported B := by
  choose S hS h using (show ∀ n, ∃ S : Set B, S.Countable ∧
    ∀ a b, EqOn a b S → s n a = s n b from hs)
  refine ⟨⋃ n, S n, countable_iUnion hS, fun a b hab ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := ((ulim_coord p s a).and (ulim_coord p s b)).exists
  exact hn.symm.trans ((h n a b (hab.mono (subset_iUnion S n))).trans hn')

/-- The number of labels needed for all stages. -/
abbrev total : Cardinal.{0} := 2 ^ 𝔠

theorem aleph0_le_total : ℵ₀ ≤ total := aleph0_le_continuum.trans (cantor _).le

theorem power_le_total {a b : Cardinal} (ha : a ≤ total) (hb : b ≤ 𝔠) : a ^ b ≤ total := by
  refine (power_le_power_right ha).trans ((power_le_power_left
    (aleph0_pos.trans_le aleph0_le_total).ne' hb).trans ?_)
  rw [total, ← power_mul, continuum_mul_self]

theorem mk_supported (hB : #B ≤ total) : #(supported B) ≤ total := by
  classical
  let F := {S : Set B // #S ≤ ℵ₀}
  have hF : #F ≤ total := (mk_bounded_set_le B ℵ₀).trans
    (power_le_total (max_le hB aleph0_le_total) aleph0_le_continuum)
  let C (s : F) := (s.val → Bit) → Bit
  have hc (s : F) : #(C s) ≤ total := by
    have hb : #Bit = 2 := by rw [mk_fintype, ZMod.card]; simp
    simp only [C, mk_arrow, lift_id, hb]
    exact power_le_power_left two_ne_zero (power_le_power_left two_ne_zero s.property)
  let decode (z : Σ s, C s) : Cube B := fun a ↦ z.2 (a ∘ Subtype.val)
  have hsub : (supported B : Set (Cube B)) ⊆ range decode := by
    rintro x ⟨S, hS, hx⟩
    let s : F := ⟨S, le_aleph0_iff_set_countable.mpr hS⟩
    let c : C s := fun a ↦ x (fun b ↦ if h : b ∈ S then a ⟨b, h⟩ else 0)
    refine ⟨⟨s, c⟩, funext fun a ↦ hx _ _ ?_⟩
    intro b hb
    simp [hb]
  refine (mk_le_mk_of_subset hsub).trans ((mk_range_le).trans ?_)
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    (mul_le_of_le aleph0_le_total hF (ciSup_le' hc))

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
