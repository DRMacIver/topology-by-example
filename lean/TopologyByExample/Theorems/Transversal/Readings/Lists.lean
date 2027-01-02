/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Calibrate
public import TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Listing the requirements for the grid

A clopen name is determined by its values on eventually zero
sequences. Thus there are only continuum many names even when the
arithmetic family contains all reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open Cardinal hiding univ
open CardinalCharacteristics

variable {D : Set (Set ℕ)} {ι : Type} [Primcodable ι]

/-- Eventual domination by old functions. -/
def Dominates (D : Set (Set ℕ)) : Prop :=
  ∀ g : ℕ → ℕ, ∃ f : ℕ → ℕ, Ar D (Graph f) ∧ ∀ᶠ n in atTop, g n ≤ f n

/-- Deal with a finite initial segment by adding a constant. -/
theorem Dominates.pointwise (hd : Dominates D) (hD : ArithClosed D) (g : ℕ → ℕ) :
    ∃ f : ℕ → ℕ, Ar D (Graph f) ∧ ∀ n, g n ≤ f n := by
  obtain ⟨f, hf, h⟩ := hd g
  obtain ⟨N, hn⟩ := eventually_atTop.mp h
  obtain ⟨K, hk⟩ := ((finite_Iio N).image g).bddAbove
  refine ⟨fun n ↦ f n + K, ?_, fun n ↦ ?_⟩
  · have ha : Ar D fun p : ℕ × ℕ ↦ ∃ l, Graph f (p.1, l) ∧ l + K = p.2 := by
      arith hD [hf]
    exact ha.of_iff fun p ↦ by simp [Graph]
  rcases lt_or_ge n N with h | h
  · exact (hk (mem_image_of_mem _ h)).trans (Nat.le_add_left _ _)
  exact (hn n h).trans (Nat.le_add_right _ _)

theorem coded_list (hD : ArithClosed D) (hc : boundingNumber = 𝔠)
    (P : (ι → Set Stream) → Prop) (hp : P (fun _ ↦ ∅)) :
    ∃ U : BoundingIndex → ι → Set Stream, (∀ a, Coded D (U a) ∧ P (U a)) ∧
      ∀ V, Coded D V → P V → ∃ a, U a = V := by
  let S := {V : ι → Set Stream // Coded D V ∧ P V}
  have he : Coded D (fun _ : ι ↦ (∅ : Set Stream)) := by
    refine ⟨?_, fun _ ↦ ⟨0, fun _ _ _ ↦ Iff.rfl⟩⟩
    have ha : Ar D fun _ : ι × Str ↦ 0 = (1 : ℕ) := by arith hD
    exact ha.of_iff fun _ ↦ by simp
  let _ : Nonempty S := ⟨⟨_, he, hp⟩⟩
  let A (V : S) := {p : ι × Str | fill p.2 ∈ V.val p.1}
  have hi : Injective A := by
    intro V W h
    refine Subtype.ext (funext fun i ↦ Set.ext fun y ↦ ?_)
    obtain ⟨l, hl⟩ := V.property.1.level i
    obtain ⟨m, hm⟩ := W.property.1.level i
    let s := seg y (max l m)
    have hs : seg y (max l m) = seg (fill s) (max l m) := by
      simpa only [s, length_seg] using (seg_fill s).symm
    rw [hl _ _ (shorter (le_max_left _ _) hs), hm _ _ (shorter (le_max_right _ _) hs)]
    exact Set.ext_iff.mp h (i, s)
  have hle : #S ≤ #BoundingIndex := by
    rw [cardinal_boundingIndex, hc, ← mk_set_nat]
    exact (mk_le_of_injective hi).trans
      (mk_le_of_injective (image_injective.mpr Encodable.encode_injective))
  let e := invFun hle.some
  refine ⟨fun a ↦ (e a).val, fun a ↦ (e a).property, fun V hv h ↦ ?_⟩
  obtain ⟨a, ha⟩ := invFun_surjective hle.some.injective ⟨V, hv, h⟩
  exact ⟨a, congrArg Subtype.val ha⟩

end TopologyByExample.Alpha.Transversal.Readings
