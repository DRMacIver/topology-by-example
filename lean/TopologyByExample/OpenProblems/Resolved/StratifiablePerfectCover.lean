/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension

/-!
# The zero-dimensional domain in perfect representations of stratifiable spaces

Stratifiability gives separating covers of disjoint closed sets and makes every open set
a countable union of closed sets. Thus every open set is a cozero set. A finite clopen
refinement of such a cover can be made disjoint by assigning each point the first index
whose member contains it. Conversely, a disjoint open cover consists of clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.StratifiablePerfectCover

open Set

variable {X : Type} [TopologicalSpace X]

private theorem perfectNormal (hs : IsStratifiableSpace X) : PerfectlyNormalSpace X := by
  obtain ⟨-, G, hg, he, -⟩ := hs
  have sep : ∀ s t : Set X, IsClosed t → Disjoint s t → HasSeparatingCover s t := by
    intro s t ht hd
    refine ⟨fun n ↦ G n tᶜ, ?_, fun n ↦ ⟨(hg n _ ht.isOpen_compl).1, ?_⟩⟩
    · rw [he _ ht.isOpen_compl]
      exact disjoint_left.mp hd
    · exact disjoint_left.mpr (fun _ hx ↦ (hg n _ ht.isOpen_compl).2 hx)
  refine { normal := fun s t h k d ↦ hasSeparatingCovers_iff_separatedNhds.mp
             ⟨sep s t k d, sep t s h d.symm⟩
           closed_gdelta := ?_ }
  intro F hF
  have hu : ⋃ n, closure (G n Fᶜ) = Fᶜ := by
    refine Subset.antisymm (iUnion_subset fun n ↦ (hg n _ hF.isOpen_compl).2) ?_
    exact (he _ hF.isOpen_compl).ge.trans (iUnion_mono fun _ ↦ subset_closure)
  rw [← compl_compl F, ← hu, compl_iUnion]
  exact IsGδ.iInter fun n ↦ isClosed_closure.isOpen_compl.isGδ

private theorem dim_iff (hs : IsStratifiableSpace X) :
    CoveringDimLe 0 X ↔ StronglyZeroDimensional X := by
  constructor
  · intro h k f hf
    obtain ⟨m, V, hv, hc, ho⟩ := h k (fun i ↦ {x | f i x ≠ 0})
      (fun i ↦ (isClosed_eq (f i).continuous continuous_const).isOpen_compl) hf
    refine ⟨m, V, fun j ↦ ⟨⟨?_, (hv j).1⟩, (hv j).2⟩, hc⟩
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ x))
    refine ⟨V i, ?_, (hv i).1, hi⟩
    intro y hy hy'
    have hij := (ncard_le_one_iff_subsingleton.mp (ho y)) (x := i) (y := j) hy hy'
    exact hx (hij ▸ hi)
  · intro h k U hu hc
    choose f hf _ using fun i ↦
      perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp (perfectNormal hs)
        (U i)ᶜ (hu i).isClosed_compl
    have he : (fun i ↦ {x | f i x ≠ 0}) = U := by
      funext i
      exact (congrArg compl (hf i)).symm.trans (compl_compl _)
    obtain ⟨m, D, hd, hcov⟩ := h k f (by rw [he, hc])
    obtain ⟨g, hg, hmem⟩ := Dimension.exists_continuous_fin_of_clopen_cover D
      (fun j ↦ (hd j).1) hcov
    refine ⟨m, fun j ↦ g ⁻¹' {j}, fun j ↦ ⟨(isOpen_discrete _).preimage hg, ?_⟩,
      eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨g x, rfl⟩), ?_⟩
    · obtain ⟨i, hi⟩ := (hd j).2
      refine ⟨i, ?_⟩
      rw [← he]
      exact fun x hx ↦ hi ((show g x = j from hx) ▸ hmem x)
    · intro x
      exact ncard_le_one_iff_subsingleton.mpr fun i hi j hj ↦
        (show g x = i from hi).symm.trans hj

/-- TBE-OP-0805 and TBE-OP-0368 ask for the same perfect representation. -/
theorem perfect_iff : Opit2Ch01To17.GruenhageStratifiableIsEM3 ↔
    PearlTopologyProceedings1.PearlClassic4EveryStratifiableIsEm3 := by
  constructor
  · intro h X _ hx
    obtain ⟨Y, t, f, hy, hd, hp⟩ := h X hx
    exact ⟨Y, t, f, hy, (dim_iff hy).mpr hd, hp⟩
  · intro h X _ hx
    obtain ⟨Y, t, f, hy, hd, hp⟩ := h X hx
    exact ⟨Y, t, f, hy, (dim_iff hy).mp hd, hp⟩

end TopologyByExample.OpenProblems.Resolved.StratifiablePerfectCover
