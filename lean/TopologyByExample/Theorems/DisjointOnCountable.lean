/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma

/-!
# Disjoint open shrinkings over a countable subset

Choose levels of Urysohn functions that avoid the specified countable set.
The first function below its level determines an open refinement there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CountableTip

/-- In a normal space every finite open cover admits pairwise disjoint
open shrinkings covering any prescribed countable subset. -/
theorem disjoint_on_countable {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {m : ℕ} (U : Fin m → Set X) (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ)
    (F : Set X) (hF : F.Countable) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (F ⊆ ⋃ i, V i) ∧ Pairwise fun i j ↦ Disjoint (V i) (V j) := by
  obtain ⟨K, hk, hcl, hsub⟩ := exists_iUnion_eq_closed_subset ho (fun _ ↦ toFinite _) hc
  choose f hK hU _ using fun i ↦ exists_continuous_zero_one_of_isClosed (hcl i)
    (ho i).isClosed_compl (disjoint_compl_right_iff_subset.mpr (hsub i))
  have cut (i : Fin m) : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ f i '' F :=
    Set.not_subset.mp fun h ↦ zero_lt_one.not_ge
      (Cardinal.Real.Ioo_countable_iff.mp ((hF.image (f i)).mono h))
  choose t ht havoid using cut
  let V (i : Fin m) := {x | f i x < t i} ∩ ⋂ j ∈ Iio i, {x | t j < f j x}
  refine ⟨V, fun i ↦ ?_, fun i x hx ↦ ?_, fun x hx ↦ ?_, ?_⟩
  · exact (isOpen_lt (f i).continuous continuous_const).inter
      ((toFinite (Iio i)).isOpen_biInter fun j _ ↦ isOpen_lt continuous_const (f j).continuous)
  · by_contra hn
    have he : f i x = 1 := hU i hn
    exact (ht i).2.not_ge (he ▸ hx.1.le)
  · let S := {i | f i x < t i}
    have hs : S.Nonempty := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, K i by rw [hk]; trivial)
      have he : f i x = 0 := hK i hi
      exact ⟨i, he.trans_lt (ht i).1⟩
    obtain ⟨i, hi, hmin⟩ := S.exists_min_image id (toFinite S) hs
    refine mem_iUnion.mpr ⟨i, hi, mem_iInter₂.mpr fun j hji ↦ ?_⟩
    have hle : t j ≤ f j x := le_of_not_gt fun h ↦ not_le.mpr hji (hmin j h)
    exact hle.lt_of_ne fun he ↦ havoid j ⟨x, hx, he.symm⟩
  · intro i j hij
    refine disjoint_left.mpr fun x hi hj ↦ ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact (show f i x < t i from hi.1).asymm (mem_iInter₂.mp hj.2 i h)
    · exact (show f j x < t j from hj.1).asymm (mem_iInter₂.mp hi.2 j h)

end TopologyByExample.CountableTip
