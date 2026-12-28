/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPPoint
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# A partition witnessing failure of the P-point property

The first requirement failed by an integer determines its row. Capping
the row by the integer makes the definition total. Each tail of rows
belongs to the ultrafilter but no member is finite in every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter

/-- Positions on or above a specified row. -/
def tail (r : ℕ → ℕ) (n : ℕ) : Set ℕ := {k | n ≤ r k}

/-- Partition witnessing failure of the P-point condition. -/
structure BadRows (p : Ultrafilter ℕ) (r : ℕ → ℕ) : Prop where
  high : ∀ n, tail r n ∈ p
  large : ∀ x : Space p, ∃ i, {k ∈ ones x.val | r k = i}.Infinite

variable {p : Ultrafilter ℕ}

/-- Failure of the P-point condition gives a partition with no member
of the ultrafilter meeting each row only finitely. -/
theorem bad_rows (hp : p.toFilter ≤ cofinite) (h : ¬ PPoint p) :
    ∃ r : ℕ → ℕ, BadRows p r := by
  classical
  unfold PPoint at h
  push Not at h
  obtain ⟨A, ha, hb⟩ := h
  have hex (k : ℕ) : ∃ i, i = k ∨ k ∉ A i := ⟨k, Or.inl rfl⟩
  let r (k) := Nat.find (hex k)
  refine ⟨r, fun n ↦ ?_, fun x ↦ ?_⟩
  · have h₁ : Ici n ∈ p.toFilter := hp (Nat.cofinite_eq_atTop ▸ Ici_mem_atTop n)
    have h₂ : (⋂ i ∈ Iio n, A i) ∈ p.toFilter :=
      (biInter_mem (finite_Iio n)).mpr fun i _ ↦ ha i
    apply mem_of_superset (inter_mem h₁ h₂)
    rintro k ⟨hk, he⟩
    change n ≤ r k
    by_contra! hl
    rcases Nat.find_spec (hex k) with hm | hm
    · exact hl.not_ge ((show n ≤ k from hk).trans_eq hm.symm)
    · exact hm (mem_iInter₂.mp he (r k) hl)
  · by_contra! hf
    obtain ⟨i, hi⟩ := hb (ones x.val) x.property
    apply hi
    refine ((finite_Iic i).biUnion fun n _ ↦ hf n).subset ?_
    rintro k ⟨hk, hk'⟩
    exact mem_iUnion₂.mpr ⟨r k, Nat.find_min' (hex k) (Or.inr hk'), hk, rfl⟩

end TopologyByExample.Canjar
