/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Columns
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Incidence
public import TopologyByExample.Spaces.OmegaOne

/-!
# Column thinning in the ambient universe

Use the order isomorphism with the first uncountable ordinal to read
an incidence matrix as a relation in the universe. For the second
alternative only infinite ranges of ordinary sequences are needed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open Set Cardinal Function

/-- Ambient universe used by the certificate. -/
abbrev world := (Set.univ : Set ZFSet.{0})

/-- The first uncountable ordinal in that universe. -/
abbrev first := aleph1In world

/-- The ordinal coding a row or a column. -/
def idx (a : OmegaOne) : ZFSet.{0} := (aleph1InUnivOrderIso a).val

/-- The code is in the index set. -/
theorem idx_mem (a : OmegaOne) : idx a ∈ first := (aleph1InUnivOrderIso a).property

/-- Order is reflected by membership. -/
theorem idx_lt {a b : OmegaOne} : idx a ∈ idx b ↔ a < b :=
  aleph1InUnivOrderIso_mem_iff

/-- Distinct indices have distinct codes. -/
theorem idx_inj : Injective idx :=
  fun _ _ h ↦ aleph1InUnivOrderIso.injective (Subtype.ext h)

/-- Every possible index is attained. -/
theorem of_idx {x : ZFSet.{0}} (hx : x ∈ first) : ∃ a, idx a = x :=
  ⟨aleph1InUnivOrderIso.symm ⟨x, hx⟩, congrArg Subtype.val
    (aleph1InUnivOrderIso.apply_symm_apply ⟨x, hx⟩)⟩

/-- Countable subsets of the index set are bounded. -/
theorem bound {s : Set OmegaOne} (hs : s.Countable) : ∃ b, ∀ a ∈ s, a < b := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable hs
  obtain ⟨b, hb⟩ := exists_gt c
  exact ⟨b, fun _ h ↦ (hc h).trans_lt hb⟩

/-- In the universe the two notions of countability agree. -/
theorem countable_iff {x : ZFSet.{0}} : IsCountableIn world x ↔ Set.Countable {y | y ∈ x} := by
  rw [isCountableIn_univ_iff, ← countable_coe_iff, ← mk_le_aleph0_iff]
  change _ ↔ #x ≤ ℵ₀
  rw [ZFSet.cardinalMk_coe_sort, ← lift_aleph0.{1, 0}, lift_le]

private theorem unbounded {B : ZFSet.{0}} (h : Columns.Large first B) :
    ¬Set.Countable {a | idx a ∈ B} := by
  intro hc
  obtain ⟨b, hb⟩ := bound hc
  obtain ⟨x, hx, hbx⟩ := h.2 _ (idx_mem b)
  obtain ⟨a, rfl⟩ := of_idx (h.1 hx)
  exact (idx_lt.mp hbx).not_ge (hb a hx).le

/-- Encode a countable subset of the ordinal. -/
def codes (s : Set OmegaOne) := ZFSet.range fun i : s ↦ idx i

/-- The elements of the code are exactly the images. -/
theorem mem_codes (s : Set OmegaOne) : {x | x ∈ codes s} = idx '' s := by
  ext x
  rw [mem_ofPred, codes, ZFSet.mem_range]
  exact ⟨fun ⟨i, h⟩ ↦ ⟨i, i.property, h⟩, fun ⟨i, hi, h⟩ ↦ ⟨⟨i, hi⟩, h⟩⟩

/-- On an uncountable set, either every column is finite or every countably
infinite subset meets a column infinitely. -/
theorem thin (h : Columns.Dichotomy world) (r : OmegaOne → Set OmegaOne)
    (hr : ∀ i, (r i).Countable) : ∃ S : Set OmegaOne, ¬ S.Countable ∧
      ((∀ i, (S ∩ r i).Finite) ∨
        ∀ C ⊆ S, C.Countable → C.Infinite → ∃ i, (C ∩ r i).Infinite) := by
  classical
  let T := ZFSet.pairSep (fun x y ↦ ∃ i a, x = idx i ∧ y = idx a ∧ a ∈ r i) first first
  have ht : T ⊆ ZFSet.prod first first := by
    intro z hz
    obtain ⟨x, hx, y, hy, he, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.mem_prod.mpr ⟨x, hx, y, hy, he⟩
  have he (i a) : ZFSet.pair (idx i) (idx a) ∈ T ↔ a ∈ r i := by
    refine ⟨fun hz ↦ ?_, fun ha ↦ ZFSet.mem_pairSep.mpr
      ⟨_, idx_mem i, _, idx_mem a, rfl, i, a, rfl, rfl, ha⟩⟩
    obtain ⟨_, _, _, _, hh, j, b, rfl, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨hi, ha⟩ := ZFSet.pair_inj.mp hh
    rwa [idx_inj hi, idx_inj ha]
  have hb : Columns.Bounded first T := by
    intro x hx
    obtain ⟨i, rfl⟩ := of_idx hx
    obtain ⟨b, hu⟩ := bound (hr i)
    refine ⟨_, idx_mem b, fun y hy hh ↦ ?_⟩
    obtain ⟨a, rfl⟩ := of_idx hy
    exact idx_lt.mpr (hu a ((he i a).mp hh))
  by_cases ht' : Columns.Tall world first T
  · obtain ⟨B, _, hu, hf⟩ := h _ (mem_univ T) ht hb ht'
    refine ⟨_, unbounded hu, .inl fun i ↦ Set.Finite.of_finite_image
      (f := idx) ?_ idx_inj.injOn⟩
    refine (hf _ (idx_mem i)).subset ?_
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨ha.1, (he i a).mpr ha.2⟩
  unfold Columns.Tall at ht'
  push Not at ht'
  obtain ⟨B, _, hu, hn⟩ := ht'
  refine ⟨_, unbounded hu, .inr fun C hs hc hi ↦ ?_⟩
  by_contra! hall
  have hm : codes C ⊆ B := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := (Set.ext_iff.mp (mem_codes C) _).mp hx
    exact hs ha
  apply hn (codes C) (mem_univ _) hm
    (countable_iff.mpr (by rw [mem_codes]; exact hc.image idx))
    (by rw [mem_codes]; exact hi.image idx_inj.injOn)
  intro x hx
  obtain ⟨i, rfl⟩ := of_idx hx
  refine ((hall i).image idx).subset ?_
  rintro y ⟨hy, ht⟩
  obtain ⟨a, ha, rfl⟩ := (Set.ext_iff.mp (mem_codes C) _).mp hy
  exact ⟨a, ⟨ha, (he i a).mp ht⟩, rfl⟩

end TopologyByExample.Forcing.IncidenceTable
