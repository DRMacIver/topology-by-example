/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Homogeneous
import Mathlib.Logic.Equiv.Nat

/-!
# Simultaneous failure of two timing conditions

Take the direct sum of two ideals. For a reduction to an ideal
homogeneous on positive restrictions, the preimage of at least one
summand is positive. Restricting the reduction to this summand gives
a reduction of that summand to the same target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

variable {I J K L : Set (Set ℕ)}

private theorem concentrated {l f : ℕ → ℕ} (hh : Homogeneous K) (hk : Law K)
    (hl : ∀ S ∈ I, l '' S ∈ L) (hf : ∀ S ∈ L, f ⁻¹' S ∈ K)
    (he : f ⁻¹' range l ∉ K) : Below I K := by
  obtain ⟨u, hu, ht⟩ := hh _ he
  choose g hg using fun i ↦ show f (u i) ∈ range l from hu i
  refine ⟨g, fun S hs ↦ hk.lower ?_ (ht _ (hf _ (hl _ hs)))⟩
  exact fun i hi ↦ ⟨g i, hi, hg i⟩

/-- A common lower bound preserving nonreduction to every homogeneous
target. No homogeneity is required of the two original ideals. -/
theorem meet_ideals (hi : Law I) (hj : Law J) :
    ∃ L, Law L ∧ Below L I ∧ Below L J ∧
      ∀ K, Law K → Homogeneous K → (Below L K ↔ Below I K ∨ Below J K) := by
  let e := Equiv.natSumNatEquivNat
  let l (i : ℕ) := e (.inl i)
  let r (i : ℕ) := e (.inr i)
  let L := {A | l ⁻¹' A ∈ I ∧ r ⁻¹' A ∈ J}
  have hl : Injective l := e.injective.comp Sum.inl_injective
  have hr : Injective r := e.injective.comp Sum.inr_injective
  have dis (i j) : l i ≠ r j := fun h ↦ Sum.inl_ne_inr (e.injective h)
  have left : Below L I := ⟨l, fun _ h ↦ h.1⟩
  have right : Below L J := ⟨r, fun _ h ↦ h.2⟩
  have law : Law L := by
    refine ⟨fun h ↦ hi.proper h.1, fun h ht ↦
      ⟨hi.lower (preimage_mono h) ht.1, hj.lower (preimage_mono h) ht.2⟩,
      fun h h' ↦ ⟨hi.union h.1 h'.1, hj.union h.2 h'.2⟩, fun h ↦
      ⟨hi.finite (h.preimage hl.injOn), hj.finite (h.preimage hr.injOn)⟩⟩
  refine ⟨L, law, left, right, fun K hk hh ↦ ⟨?_, fun h ↦ h.elim left.trans right.trans⟩⟩
  rintro ⟨f, hf⟩
  by_cases h : f ⁻¹' range l ∈ K
  · right
    apply concentrated (I := J) (l := r) hh hk _ hf
    · intro hr'
      refine hk.proper (hk.lower ?_ (hk.union h hr'))
      intro i _
      obtain ⟨a, ha⟩ := e.surjective (f i)
      cases a with
      | inl j => exact .inl ⟨j, ha⟩
      | inr j => exact .inr ⟨j, ha⟩
    intro S hs
    refine ⟨hi.finite (finite_empty.subset ?_), (hr.preimage_image S).symm ▸ hs⟩
    rintro i ⟨j, -, hj⟩
    exact (dis i j hj.symm).elim
  left
  refine concentrated hh hk ?_ hf h
  intro S hs
  refine ⟨(hl.preimage_image S).symm ▸ hs, hj.finite (finite_empty.subset ?_)⟩
  rintro i ⟨j, -, hj⟩
  exact (dis j i hj).elim

end TopologyByExample.Alpha.Timing
