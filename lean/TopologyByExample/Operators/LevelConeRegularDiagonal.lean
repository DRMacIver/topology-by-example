/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LevelConeTransfers
public import TopologyByExample.Theorems.RegularDiagonalProducts
public import TopologyByExample.Theorems.SmallDiagonalProducts
import TopologyByExample.Theorems.RegularDiagonalCriteria
import TopologyByExample.Theorems.DiagonalPowers
import TopologyByExample.Theorems.RegularGDeltaSequences

/-!
# Diagonal properties of level cones

A cone projects to the cone over one point. This projection separates
the apex from every other point, so the remaining pairs can be treated
in the open product. For the small diagonal condition the only extra
constraint comes from the size of the space of levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Extend regular Gδ tests in an open subspace across a regular Gδ exceptional
set. A second regular Gδ set excludes any remaining boundary points. -/
private theorem regularGDelta_glue {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) {S A E : Set Y}
    (ha : IsRegularGDelta A) (he : IsRegularGDelta E)
    (has : A ⊆ S) (hse : S ⊆ E) (hc : E ⊆ range f ∪ A)
    (hs : IsRegularGDelta (f ⁻¹' S)) : IsRegularGDelta S := by
  obtain ⟨U, hu, heu⟩ := hs.sequence
  obtain ⟨V, hv, hev⟩ := ha.sequence
  obtain ⟨W, hw, hew⟩ := he.sequence
  let T (p : ℕ × ℕ) := W p.1 ∩ (f '' U p.1 ∪ V p.2)
  have ht (p : ℕ × ℕ) : IsOpen (T p) ∧ S ⊆ T p := by
    refine ⟨(hw _).1.inter ((hf.isOpenMap _ (hu _).1).union (hv _).1),
      fun y hy ↦ ⟨(hw _).2 (hse hy), ?_⟩⟩
    rcases hc (hse hy) with ⟨x, rfl⟩ | h
    · exact .inl ⟨x, (hu _).2 hy, rfl⟩
    exact .inr ((hv _).2 h)
  refine ⟨range T, countable_range _, forall_mem_range.mpr ht, Subset.antisymm ?_ ?_⟩
  · intro y hy
    have hm (i j : ℕ) : y ∈ closure (T (i, j)) := mem_iInter₂.mp hy _ (mem_range_self _)
    have hye : y ∈ E :=
      hew.subset (mem_iInter.mpr fun i ↦ closure_mono inter_subset_left (hm i 0))
    by_cases hya : y ∈ A
    · exact has hya
    obtain ⟨j, hj⟩ := not_forall.mp (show ¬ ∀ j, y ∈ closure (V j) from
      fun h ↦ hya (hev.subset (mem_iInter.mpr h)))
    obtain ⟨x, rfl⟩ := (hc hye).resolve_right hya
    refine heu.subset (mem_iInter.mpr fun i ↦ ?_)
    rw [hf.isEmbedding.closure_eq_preimage_closure_image]
    have h : f x ∈ closure (f '' U i ∪ V j) := closure_mono inter_subset_right (hm i j)
    rw [closure_union] at h
    exact h.resolve_right hj
  intro y hy
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨p, rfl⟩
  exact subset_closure ((ht p).2 hy)

namespace LevelCone

open LevelledSpace

variable {L X : Type*} [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X]
    [T25Space L] [SecondCountableTopology L]

private theorem levelsDiagonal {Y : Type*} [TopologicalSpace Y] [T25Space Y]
    [SecondCountableTopology Y] : RegularGDeltaDiagonal Y :=
  RegularGDeltaDiagonal.of_deleted (HereditarilyLindelofSpace.isLindelof _)

private theorem rayDiagonal : RegularGDeltaDiagonal (LevelCone L Unit) := by
  have : T25Space (LevelCone L Unit) := t25Space
  have : SecondCountableTopology (LevelCone L Unit) := secondCountableTopology_iff.mpr inferInstance
  exact levelsDiagonal

private theorem apex_regular : IsRegularGDelta ({apex} : Set (LevelCone L X)) := by
  have he : (proj : LevelCone L X → LevelCone L Unit) ⁻¹' {apex} = {apex} := by
    ext z
    cases z <;> simp
  exact he ▸ (rayDiagonal.closedPoints apex).preimage continuous_proj

/-- Regular Gδ diagonals pass both ways between a level cone and its base. -/
theorem regularGDeltaDiagonal_iff :
    RegularGDeltaDiagonal (LevelCone L X) ↔ RegularGDeltaDiagonal X := by
  have hi := isClosedEmbedding_slice (X := X) (Classical.arbitrary L)
  refine ⟨fun h ↦ h.of_injective hi.continuous hi.injective, fun h ↦ ?_⟩
  let g := Prod.map (of : X × L → LevelCone L X) (of : X × L → LevelCone L X)
  let f := Prod.map (proj : LevelCone L X → LevelCone L Unit) (proj (L := L) (X := X))
  have ht : IsRegularGDelta ({(apex, apex)} : Set (LevelCone L X × LevelCone L X)) := by
    rw [← singleton_prod_singleton]
    exact (apex_regular.preimage continuous_fst).inter (apex_regular.preimage continuous_snd)
  have he : IsRegularGDelta (f ⁻¹' diagonal (LevelCone L Unit)) :=
    IsRegularGDelta.preimage rayDiagonal (continuous_proj.prodMap continuous_proj)
  refine regularGDelta_glue (f := g) (isOpenEmbedding_of.prodMap isOpenEmbedding_of)
    ht he (singleton_subset_iff.mpr rfl) (fun _ e ↦ congrArg proj e) ?_ ?_
  · rintro ⟨x, y⟩ (hxy : proj x = proj y)
    cases x with
    | apex =>
      cases y with
      | apex => exact Or.inr rfl
      | of q => exact (of_ne_apex _ hxy.symm).elim
    | of p =>
      cases y with
      | apex => exact (of_ne_apex _ hxy).elim
      | of q => exact Or.inl ⟨(p, q), rfl⟩
  have eq : g ⁻¹' diagonal (LevelCone L X) = diagonal (X × L) :=
    Set.ext fun _ ↦ of_injective.eq_iff
  rw [eq]
  exact h.prod levelsDiagonal

end LevelCone

end TopologyByExample
