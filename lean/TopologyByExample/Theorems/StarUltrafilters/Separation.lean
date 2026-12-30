/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Evaluation
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.StarUltrafilters.Finite

/-!
# Separating countably many good ultrafilters by a single column

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {t : Scale}

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] (M : Matrix t K)

/-- One Boolean column separates a point from a countable set. -/
theorem separate {T : Set (Space M)} (ht : T.Countable) {x : Space M} (hx : x ∉ T) :
    ∃ j, (eval M x).2 j = true ∧ ∀ y ∈ T, (eval M y).2 j ≠ true := by
  let f (z : Space M) := (forget M z).val
  have hf : Injective f := fun _ _ h ↦ (forget M).injective (Point.ext h)
  obtain ⟨B, hb, hB⟩ := avoid (forget M x).good (ht.image f)
    (show f x ∉ f '' T from fun ⟨_, h, he⟩ ↦ hx (hf he ▸ h))
  let R := insert x T
  have hr : #R ≤ t.κ := (le_aleph0_iff_set_countable.mpr
    (ht.insert x)).trans t.unc.le
  choose S hs hm using fun z : R ↦ (forget M z.val).carried
  let U := ⋃ z, S z
  have hu : #U ≤ t.κ := small_union t.unc.le hr hs
  have mem (z) (hz : z ∈ R) : U ∈ f z :=
    mem_of_superset (f := (f z : Filter t.Atom)) (hm ⟨z, hz⟩) (subset_iUnion S ⟨z, hz⟩)
  have hv : B ∩ U ∈ f x :=
    inter_mem (f := (f x : Filter t.Atom)) hb (mem x (mem_insert _ _))
  obtain ⟨j, hj⟩ := M.read U (B ∩ U) hu
    ((mk_le_mk_of_subset inter_subset_right).trans hu)
    (Filter.nonempty_of_mem (f := (f x : Filter t.Atom)) hv)
  refine ⟨j, (bit_iff M x j).mpr ?_, fun y hy he ↦ ?_⟩
  · exact mem_of_superset (f := (f x : Filter t.Atom)) hv fun a ha ↦ (hj a ha.2).mpr ha
  apply hB _ (mem_image_of_mem _ hy)
  exact mem_of_superset (f := (f y : Filter t.Atom))
    (inter_mem ((bit_iff M y j).mp he) (mem y (mem_insert_of_mem _ hy)))
    fun a ha ↦ ((hj a ha.2).mp ha.1).1

theorem closed_countable : CountableSetsClosed (Space M) := by
  refine ⟨fun T ht ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)⟩
  obtain ⟨j, hj, he⟩ := separate M ht hx
  have hc : Continuous (fun x ↦ (eval M x).2 j) :=
    (continuous_apply j).comp (eval_continuous M).snd
  exact mem_of_superset ((isOpen_discrete ({true} : Set Bool)).preimage hc |>.mem_nhds hj)
    fun y hy h ↦ he y h hy

theorem embedding : IsEmbedding (eval M) := by
  refine ⟨inducing M, fun x y h ↦ by_contra fun hn ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := separate M (countable_singleton y) (show x ∉ {y} from hn)
  exact he y rfl (h ▸ hj)

theorem tychonoff : CompletelyRegularSpace (Space M) ∧ T2Space (Space M) :=
  ⟨(inducing M).completelyRegularSpace, (embedding M).t2Space⟩

end

end TopologyByExample.StarUltrafilters
