/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
public import TopologyByExample.Theorems.AlphaDisjoint
public import TopologyByExample.Theorems.AlphaPsiFrechet
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The fourth α-property and countable almost disjoint extensions

Extend the family by countably infinitely many new members. In
any set supporting an infinite trace of each new member there
must be an infinite subset orthogonal to the extended family.
This criterion is exact already for the union of the new members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

/-- Thinning the members of an almost disjoint extension in order
gives rows on which a fourth-property selection yields a transversal
orthogonal to the entire extension. -/
theorem transversal_of_four (ha : IsAlmostDisjointFamily B)
    (h : @Space .four ℕ (topology A)) (hs : A ⊆ B)
    {d : ℕ → Set ℕ} (hi : Injective d) (hd : ∀ n, d n ∈ B \ A)
    (hu : B ⊆ A ∪ range d) (ht : ∀ n, (d n ∩ T).Infinite) :
    ∃ Y ⊆ T, Y.Infinite ∧ Avoids B Y := by
  let := topology A
  let s (n) := (d n ∩ T) \ ⋃ i ∈ Iio n, d i
  have hr (n) : (s n).Infinite := by
    have hf := (finite_Iio n).biUnion (t := fun i ↦ d n ∩ d i) fun i hi' ↦
      ha.finite_inter (hd n).1 (hd i).1 (hi.ne (ne_of_gt hi'))
    apply ((ht n).sdiff hf).mono
    intro z hz
    refine ⟨hz.1, ?_⟩
    intro h'
    obtain ⟨i, hin, hzi⟩ := mem_iUnion₂.mp h'
    exact hz.2 (mem_iUnion₂.mpr ⟨i, hin, hz.1.1, hzi⟩)
  have hm {z i j} (hz : z ∈ s i) (hj : z ∈ d j) : i ≤ j :=
    le_of_not_gt fun h' ↦ hz.2 (mem_iUnion₂.mpr ⟨j, h', hj⟩)
  have hx (n) : Converges (0 : ℕ) (s n) :=
    (converges_iff _ _).mpr fun a h' ↦
      (ha.finite_inter (hd n).1 (hs h') (fun he ↦ (hd n).2 (he ▸ h'))).subset
        fun _ hz ↦ ⟨hz.1.1.1, hz.2⟩
  obtain ⟨Z, -, -, -, hz, hc⟩ :=
    h.out 0 s (fun n ↦ ⟨to_countable _, hr n, hx n⟩) (by nofun)
  change {i | (s i ∩ Z).Nonempty}.Infinite at hc
  let r := hc.natEmbedding _
  let e (n) := (r n).val
  have he : Injective e := Subtype.val_injective.comp r.injective
  choose w hw using fun n ↦ (show (s (e n) ∩ Z).Nonempty from (r n).property)
  have hi' : Injective w := by
    intro i j hij
    exact he (le_antisymm (hm (hw i).1 (hij.symm ▸ (hw j).1.1.1))
      (hm (hw j).1 (hij ▸ (hw i).1.1.1)))
  refine ⟨range w, range_subset_iff.mpr fun n ↦ (hw n).1.1.2,
    infinite_range_of_injective hi', fun b hb ↦ ?_⟩
  rcases hu hb with hb' | ⟨j, rfl⟩
  · exact ((converges_iff _ _).mp hz b hb').subset
      (inter_subset_inter (range_subset_iff.mpr fun n ↦ (hw n).2) Subset.rfl)
  refine (((finite_Iic j).preimage he.injOn).image w).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi''⟩
  exact ⟨i, hm (hw i).1 hi'', rfl⟩

end Orthogonal

end TopologyByExample.Alpha
