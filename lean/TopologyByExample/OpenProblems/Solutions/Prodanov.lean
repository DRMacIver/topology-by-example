/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.GroupCompletion
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import TopologyByExample.OpenProblems.Solutions.Prodanov.Family
import TopologyByExample.OpenProblems.Solutions.Prodanov.Character

/-!
# The Prodanov–Stoyanov theorem

Every minimal abelian group is precompact. Minimality passes to a Hausdorff
group containing the original group as a dense subgroup. We apply this to the
completion and use the coarser topology construction on complete noncompact
abelian groups.

The completion argument adapts Lucas Wiman's code for TBE-OP-0898.
This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

/-- A Hausdorff topological group containing a dense minimal subgroup is minimal. -/
public theorem minimal_of_dense {G K : Type} [Group G] [Group K]
    [t : TopologicalSpace G] [s : TopologicalSpace K]
    [IsTopologicalGroup K] [T2Space K] (hm : IsMinimalGroup G)
    (f : G →* K) (hf : IsEmbedding f) (hd : DenseRange f) :
    IsMinimalGroup K := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  have hi := hf.injective
  intro s' hs hg ht
  have htg : @IsTopologicalGroup G (TopologicalSpace.induced f s') _ := by
    let _ := s'
    exact isTopologicalGroup_induced f
  have ht2 : @T2Space G (TopologicalSpace.induced f s') := by
    let _ := s'
    let _ : TopologicalSpace G := TopologicalSpace.induced f s'
    exact (IsEmbedding.mk (IsInducing.induced f) hi).t2Space
  let _ : TopologicalSpace K := s
  have hle : t ≤ TopologicalSpace.induced f s' :=
    hf.eq_induced.le.trans (induced_mono hs)
  have heq := hm.2.2 _ hle htg ht2
  have he : 𝓝 (1 : G) = comap f (@nhds K s' 1) := by
    let _ : TopologicalSpace K := s'
    rw [← heq, nhds_induced, map_one]
  have hl : @nhds K s' 1 ≤ 𝓝 (1 : K) := by
    intro U hU
    obtain ⟨V, hV, hv, hvu⟩ := exists_mem_nhds_isClosed_subset hU
    have hp : f ⁻¹' V ∈ 𝓝 (1 : G) := hf.continuous.continuousAt.preimage_mem_nhds
      (by rw [map_one]; exact hV)
    rw [he] at hp
    obtain ⟨W, hW, hw⟩ := mem_comap.mp hp
    obtain ⟨A, ha, ha', ha1⟩ := (@mem_nhds_iff K s' 1 W).mp hW
    have hao : IsOpen[s] A := hs _ ha'
    refine (@mem_nhds_iff K s' 1 U).mpr ⟨A, ?_, ha', ha1⟩
    intro a haA
    apply hvu
    by_contra hn
    obtain ⟨_, ⟨hx, hy⟩, ⟨g, rfl⟩⟩ := mem_closure_iff_nhds.mp (hd a) _
      (inter_mem (hao.mem_nhds haA) (hv.isOpen_compl.mem_nhds hn))
    exact hy (hw (show f g ∈ W from ha hx))
  refine le_antisymm ((le_iff_nhds _ _).mpr fun x => ?_) hs
  rw [← @map_mul_left_nhds_one K s _ _ x, ← @map_mul_left_nhds_one K s' _ _ x]
  exact Filter.map_mono hl


private theorem compact_of_complete (X : Type) [AddCommGroup X] [UniformSpace X]
    [IsUniformAddGroup X] [CompleteSpace X] [T2Space X]
    (hm : IsMinimalGroup (Multiplicative X)) : CompactSpace X := by
  by_contra hn
  obtain ⟨s, hle, hg, ht, hne⟩ := coarser_of_noncompact hn (character X)
  have hg' : @IsTopologicalGroup (Multiplicative X) s _ := by
    let _ := s
    exact inferInstanceAs (IsTopologicalGroup (Multiplicative X))
  have ht' : @T2Space (Multiplicative X) s := ht
  exact hne (hm.2.2 _ hle hg' ht')

/-- **Prodanov–Stoyanov.** Every minimal abelian topological group embeds as
a dense subgroup of a compact Hausdorff abelian group. -/
public theorem exists_compact_completion (G : Type) [CommGroup G] [TopologicalSpace G]
    (hm : IsMinimalGroup G) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  have := hm.1
  have := hm.2.1
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  have he : IsEmbedding ι :=
    (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  have hd : DenseRange ι := UniformSpace.Completion.denseRange_coe
  have _ : CompactSpace C := compact_of_complete C (minimal_of_dense hm ι he hd)
  exact ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, he, hd⟩

end
end TopologyByExample.OpenProblems.Solutions.Prodanov
