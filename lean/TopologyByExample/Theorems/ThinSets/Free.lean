/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeOrBounded.Separable
public import TopologyByExample.Theorems.ThinSets.Towers
import TopologyByExample.Theorems.ThinSets.Covers

/-!
# Free sets or finite bounds from the thin set principle

Use the earlier neighbours of each ordinal together with the ordinal itself as a row.
On a thin set, countably many colours suffice to separate adjacent points. In the other
case, put one extra point above a given finite set before finding a row covering it.
This ensures that the row index bounds the given set strictly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ThinSets

open Set Cardinal

/-- Assign each ordinal a colour avoiding all earlier points of `b` in its row.
An uncountable colour class in `b` is free. -/
private theorem free_part {R : OmegaOne → Set OmegaOne} {b : Set OmegaOne}
    (hb : ¬ b.Countable) (hthin : RowThin R b) :
    ∃ a : Set OmegaOne, ¬ a.Countable ∧ ∀ i ∈ a, ∀ j ∈ a, i < j → i ∉ R j := by
  have hpick (i) (f : Iio i → ℕ) : ∃ n, ∀ j : Iio i, j.val ∈ b ∩ R i → f j ≠ n := by
    have hf : (Subtype.val ⁻¹' (b ∩ R i) : Set (Iio i)).Finite :=
      (hthin i).preimage Subtype.val_injective.injOn
    obtain ⟨n, hn⟩ := (hf.image f).exists_notMem
    exact ⟨n, fun j hj he ↦ hn ⟨j, hj, he⟩⟩
  choose pick hp using hpick
  let col : OmegaOne → ℕ := WellFoundedLT.fix fun i f ↦ pick i (fun j ↦ f j j.property)
  have he (i) : col i = pick i (fun j ↦ col j.val) := WellFoundedLT.fix_eq _ i
  let A (n) := {i ∈ b | col i = n}
  obtain ⟨n, hn⟩ : ∃ n, ¬ (A n).Countable := by
    by_contra! ha
    apply hb
    apply (countable_iUnion ha).mono
    intro i hi
    exact mem_iUnion.mpr ⟨col i, hi, rfl⟩
  refine ⟨A n, hn, fun i hi j hj hij h ↦ ?_⟩
  exact hp j (fun k ↦ col k.val) ⟨i, hij⟩ ⟨hi.1, h⟩ (hi.2.trans (hj.2.symm.trans (he j)))

/-- Under the thin set principle, a tower number above `ℵ₁` gives the free-or-bounded
dichotomy for arbitrary relations on `ω₁`. -/
theorem freeOrBounded_of_lt_towerNumber (ht : ℵ₁ < towerNumber)
    (hti : ThinSetPrinciple) : OrdinalCombinatorics.FreeOrBounded := by
  intro r
  have htype : Ordinal.type (α := OmegaOne) (· < ·) =
      Ordinal.type (α := OrdinalCombinatorics.OmegaOne) (· < ·) := by
    change Ordinal.type (α := (Ordinal.omega 1).ToType) (· < ·) =
      Ordinal.type (α := (Ordinal.omega _).ToType) (· < ·)
    simp [Ordinal.type_toType]
  obtain ⟨e⟩ := (Ordinal.type_eq.mp htype).map OrderIso.ofRelIsoLT
  have hunc {a : Set OmegaOne} (ha : ¬ a.Countable) : ¬ (e '' a).Countable :=
    fun h ↦ ha ((h.preimage e.injective).mono (subset_preimage_image e a))
  let R (j : OmegaOne) := insert j {i | i < j ∧ r (e i) (e j)}
  by_cases hu : ∀ b : Set OmegaOne, ¬ b.Countable → ∃ c ⊆ b, c.Countable ∧ ¬ RowCovered R c
  · obtain ⟨b, hb, hb'⟩ :=
      exists_thin_of_lt_towerNumber ht hti (fun i ↦ mem_insert i _) hu
    obtain ⟨a, ha, he⟩ := free_part hb hb'
    refine ⟨e '' a, hunc ha, .inl ?_⟩
    rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hij h
    exact he i hi j hj (e.lt_iff_lt.mp hij) (.inr ⟨e.lt_iff_lt.mp hij, h⟩)
  push Not at hu
  obtain ⟨b, hb, hc⟩ := hu
  obtain ⟨a, -, ha, he⟩ := exists_single_row_covers hb hc
  refine ⟨e '' a, hunc ha, .inr fun c hc hca ↦ ?_⟩
  let s := e ⁻¹' c
  have hs : s.Finite := hc.preimage e.injective.injOn
  have hsa : s ⊆ a := (preimage_mono hca).trans (preimage_image_eq _ e.injective).subset
  obtain ⟨k, hk, hk'⟩ : ∃ k ∈ a, ∀ i ∈ s, i < k := by
    by_contra! h
    apply ha
    apply (hs.countable.biUnion fun i _ ↦ OmegaOne.countable_Iic i).mono
    intro j hj
    obtain ⟨i, hi, hji⟩ := h j hj
    exact mem_biUnion hi hji
  obtain ⟨j, hj⟩ := he (insert k s) (hs.insert k) (insert_subset hk hsa)
  have hkj : k ≤ j := by
    rcases hj (mem_insert k s) with he | h
    · exact le_of_eq he
    · exact h.1.le
  refine ⟨e j, fun x hx ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.surjective x
  have hij := (hk' i hx).trans_le hkj
  exact ⟨e.lt_iff_lt.mpr hij, ((hj (mem_insert_of_mem k hx)).resolve_left hij.ne).2⟩

end TopologyByExample.ThinSets
