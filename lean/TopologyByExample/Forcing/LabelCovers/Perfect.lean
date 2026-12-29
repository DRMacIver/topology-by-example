/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Avoid
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# Perfect normality from free sets for blocks

For a right-separated sequence, let an earlier index point to a
later one when its point belongs to the later neighbourhood.
An uncountable free set contradicts hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set TopologicalSpace

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [HereditarilySeparableSpace X]

private theorem lindelof (h : FreeBlocksIn ambient) : HereditarilyLindelofSpace X := by
  by_contra hn
  obtain ⟨x, U, ho, hx, hs⟩ :=
    OpenProblems.Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  choose F hf hcl hsub using fun i ↦ exists_mem_nhds_isClosed_subset ((ho i).mem_nhds (hx i))
  let V := fun i ↦ interior (F i)
  have hv (i) : x i ∈ V i := mem_interior_iff_mem_nhds.mpr (hf i)
  have hc (i) : closure (V i) ⊆ U i :=
    (closure_minimal interior_subset (hcl i)).trans (hsub i)
  let code := ords.pairs ords
  let R := code.subsetCode {p | x p.1 ∈ V p.2}
  have hr (i j) : ZFSet.pair (idx i) (idx j) ∈ R ↔ x i ∈ V j :=
    code.enc_mem (a := (i, j))
  have : CountablyTightSpace X := CompactHausdorff.hereditarilySeparable_countablyTight
  have hb : Blocks ambient R := blocks_of_right x U V ho hs hc fun i j ↦ (hr i j).mp
  obtain ⟨J, -, hJ, hcof, hm⟩ := h R (mem_univ _) (code.subsetCode_subset _) hb
  let S := ords.preim J
  have hle (i j) (hij : x j ∈ U i) : j ≤ i := le_of_not_gt fun h ↦ hs i j h hij
  have hi : Function.Injective x := by
    intro i j e
    exact le_antisymm (hle j i (e.symm ▸ hx j)) (hle i j (e ▸ hx i))
  obtain ⟨D, hd, hcnt, hp⟩ := HereditarilySeparableSpace.exists_countable_subset_closure (x '' S)
  apply unbounded hJ hcof
  refine (hcnt.preimage hi).mono fun i hsi ↦ ?_
  obtain ⟨y, hy, hyd⟩ := mem_closure_iff.mp (hp (mem_image_of_mem x hsi))
    (V i) isOpen_interior (hv i)
  obtain ⟨j, hsj, rfl⟩ := hd hyd
  rcases (hle i j (hsub i (interior_subset hy))).eq_or_lt with rfl | hj
  · exact hyd
  exact (hm (idx j) hsj (idx i) hsi (lt_iff.mpr hj) ((hr j i).mpr hy)).elim

/-- Free sets for the block relations give perfect normality of all hereditarily
separable compact Hausdorff spaces. -/
theorem FreeBlocksIn.perfect (h : FreeBlocksIn ambient) : PerfectlyNormalSpace X := by
  have : HereditarilyLindelofSpace X := lindelof h
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

end TopologyByExample.Forcing.LabelCovers
