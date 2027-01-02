/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Model
public import TopologyByExample.Theorems.AlphaProductsRecursion
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Realizing a timing requirement by a matrix

For fewer than 𝔭 earlier tests, one common thinning keeps almost all of
every row and avoids each of those tests modulo finite. It therefore
suffices to solve the timing problem on arbitrary cofinite tails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha.Timing

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

/-- Select subject to a common restriction on the available points,
losing at most finitely many points in each row. -/
def Feasible (p : Plan) (extra : (ℕ → Set D) → Set D → Prop) : Prop :=
  ∀ s, (∀ n : ℕ, (s n : Set D).Infinite) → ∀ U ⊆ ⋃ n, s n, (∀ n, (s n \ U).Finite) →
    ∃ A ⊆ U, A.Infinite ∧ p.small A ∧ Captures s A .four ∧ extra s A

/-- When the union lies in the bounding ideal, almost all of every row
can be kept simultaneously. -/
def Amalgamates (m : Data) : Prop :=
  ∀ s, Rows (corner m) s → m.plan.small (⋃ n, s n) →
    ∃ A, Converges (corner m) A ∧ ∀ n, (s n \ A).Finite

private def policy (p : Plan) (hp : p.yes = .four) (extra : (ℕ → Set D) → Set D → Prop)
    (he : Feasible p extra) : Policy p where
  accepts := Eligible p.yes
  eligible _ := id
  extra s A := (∃ B ⊆ A, extra s B) ∧ (p.small (⋃ n, s n) → ∀ n, (s n \ A).Finite)
  permit {I} hi F {s} hs hf := by
    obtain ⟨U, hu, ht, ho⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
      (fun i ↦ (F i)ᶜ) (fun i n ↦ by simpa only [sdiff_compl] using hf n i)
      (hi.trans_le pseudoIntersectionNumber_le_boundingNumber)
    obtain ⟨A, ha, hi, hb, hc, hx⟩ := he s hs.1 U hu ht
    have hh (i) : (U ∩ F i).Finite := by simpa only [sdiff_compl] using ho i
    by_cases h : p.small (⋃ n, s n)
    · refine ⟨U, hu, hi.mono ha, p.mono hu h, ?_, ⟨⟨A, ha, hx⟩, fun _ ↦ ht⟩, hh⟩
      rw [hp]
      exact hc.mono fun _ he ↦ Set.Nonempty.mono (inter_subset_inter Subset.rfl ha) he
    exact ⟨A, ha.trans hu, hi, hb, hp.symm ▸ hc, ⟨⟨A, Subset.rfl, hx⟩, fun h' ↦ (h h').elim⟩,
      fun i ↦ (hh i).subset (inter_subset_inter ha Subset.rfl)⟩

/-- Under 𝔭 = 𝔠 a feasible extra requirement holds for every converging
array in one matrix model with the given bounding ideal. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) (p : Plan) (hp : p.yes = .four)
    (extra : (ℕ → Set D) → Set D → Prop) (he : Feasible p extra) :
    ∃ m : Data, m.plan = p ∧ Amalgamates m ∧ ∀ s, Rows (corner m) s →
      ∃ A, Converges (corner m) A ∧ extra s A := by
  obtain ⟨m, hm, select⟩ := exists_data_for p (policy p hp extra he) h
  have run (s) (hs : Rows (corner m) s) := select s
    (show Eligible p.yes s from ⟨fun n ↦ (hs n).2.1, by simp [hp]⟩)
    fun n ↦ (converges_iff _ _).mp (hs n).2.2
  refine ⟨m, hm, fun s hs h ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨A, -, -, ha, -, -, hx⟩ := run s hs
    rw [hm] at h
    exact ⟨A, (converges_iff _ _).mpr ha, hx h⟩
  obtain ⟨A, -, -, ha, -, ⟨B, hb, hx⟩, -⟩ := run s hs
  have hc : Converges (corner m) A := (converges_iff _ _).mpr ha
  exact ⟨B, hc.subset hb, hx⟩

end TopologyByExample.Alpha.Timing
