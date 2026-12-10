/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.UnitarySOT
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Separation by finite evaluation tests

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- Transversality to the strong operator topology isolates the identity by a single
neighborhood intersected with finitely many vector tests. -/
theorem isolate (t' : TopologicalSpace (UnitarySOT H))
    (ht : (UnitarySOT.instTopologicalSpace H) ⊓ t' = ⊥) :
    ∃ (W : Set (UnitarySOT H)), W ∈ @nhds _ t' 1 ∧ ∃ (F : Finset H) (r : ℝ), 0 < r ∧
      ∀ g ∈ W, (∀ v ∈ F, dist (g v) v < r) → g = 1 := by
  classical
  have h : ({1} : Set (UnitarySOT H)) ∈ (@nhds _ (UnitarySOT.instTopologicalSpace H) 1) ⊓
      (@nhds _ t' 1) := by
    rw [← nhds_inf, ht]
    exact (@IsOpen.mem_nhds _ ⊥ 1 {1} trivial rfl)
  obtain ⟨B,hB,W,hW,hsub⟩ := Filter.mem_inf_iff_superset.mp h
  change B ∈ @nhds _ (TopologicalSpace.induced (fun g : UnitarySOT H => (g : H → H)) _) 1 at hB
  obtain ⟨J,hJ,hJB⟩ := (mem_nhds_induced _ _ _).mp hB
  rw [nhds_pi] at hJ
  obtain ⟨F,S,hS,hs⟩ := Filter.mem_pi'.mp hJ
  choose ρ hρ hball using fun v => Metric.mem_nhds_iff.mp (hS v)
  let r := (insert (1 : ℝ) (F.image ρ)).inf' (Finset.insert_nonempty ..) id
  refine ⟨W,hW,F,r,?_,?_⟩
  · apply (Finset.lt_inf'_iff _).mpr
    intro b hb
    rcases Finset.mem_insert.mp hb with rfl|hb
    · exact zero_lt_one
    · obtain ⟨v,_,rfl⟩ := Finset.mem_image.mp hb
      exact hρ v
  · intro g hg hgv
    apply hsub ⟨hJB (hs ?_),hg⟩
    intro v hv
    apply hball v
    exact (hgv v hv).trans_le (Finset.inf'_le _ (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ hv)))

/-- A group neighborhood covered by finitely many closed subgroups makes one of them open. -/
theorem open_of_finite_cover {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {ι : Type*} [Finite ι] (K : ι → Subgroup G) (hK : ∀ i, IsClosed (K i : Set G))
    (hn : (⋃ i, (K i : Set G)) ∈ 𝓝 1) : ∃ i, IsOpen (K i : Set G) := by
  classical
  by_contra! hno
  have hE (i : ι) : interior (K i : Set G) = ∅ := by
    apply Set.not_nonempty_iff_eq_empty.mp
    rintro ⟨z,hz⟩
    exact hno i ((K i).isOpen_of_mem_nhds (mem_interior_iff_mem_nhds.mp hz))
  have hd (i : ι) : Dense (K i : Set G)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, hE, compl_empty]
  have hI : Dense (⋂ i, (K i : Set G)ᶜ) := by
    rw [← sInter_range]
    apply (Set.finite_range _).dense_sInter
    · rintro _ ⟨i,rfl⟩; exact (hK i).isOpen_compl
    · rintro _ ⟨i,rfl⟩; exact hd i
  obtain ⟨x,hx,he⟩ := hI.inter_open_nonempty _ isOpen_interior
    ⟨1, mem_interior_iff_mem_nhds.mpr hn⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (interior_subset hx)
  exact mem_iInter.mp he i hi

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
