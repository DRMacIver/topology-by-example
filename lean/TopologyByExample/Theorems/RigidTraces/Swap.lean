/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Overlap
import TopologyByExample.Theorems.TinyBundle043

/-!
# Disjoint clopen copies and the exact rigidity test for a sum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

/-- In a rigid space two copies of the same nonempty clopen space
must overlap. -/
theorem no_swap {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hr : RigidSpace X) {e g : Y → X}
    (he : IsOpenEmbedding e) (hg : IsOpenEmbedding g)
    (hc : IsClosed (range e)) (hd : IsClosed (range g)) :
    ¬ Disjoint (range e) (range g) := by
  have inv {f : Y → X} (hf : IsOpenEmbedding f) :
      ContinuousOn (invFun f) (range f) := by
    apply hf.isInducing.continuousOn_iff.mpr
    refine continuousOn_id.congr ?_
    rintro _ ⟨y, rfl⟩
    exact congrArg f (leftInverse_invFun hf.injective y)
  intro h
  obtain ⟨σ, hs⟩ := HomeoGroups.exists_homeomorph_swap ⟨hc, he.isOpen_range⟩
    ⟨hd, hg.isOpen_range⟩ h (hg.continuous.comp_continuousOn (inv he))
    (he.continuous.comp_continuousOn (inv hg))
    (fun _ _ ↦ mem_range_self _) (fun _ _ ↦ mem_range_self _)
    (by
      rintro _ ⟨y, rfl⟩
      simp only [comp_apply, leftInverse_invFun he.injective _, leftInverse_invFun hg.injective _])
    (by
      rintro _ ⟨y, rfl⟩
      simp only [comp_apply, leftInverse_invFun he.injective _, leftInverse_invFun hg.injective _])
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hh := hs _ (mem_range_self y)
  rw [hr.out σ] at hh
  exact disjoint_left.mp h (mem_range_self y) ⟨_, hh.symm⟩

variable {I : Type*} {S : I → Set Branch}

/-- Distinct summands can never exchange a point when every symmetric
difference is dense. -/
theorem stays (hs : ∀ i, Dense (S i)) (hd : Pairwise fun i j ↦ Dense (difference (S i) (S j)))
    (f : (Σ i, Lift (S i)) ≃ₜ (Σ i, Lift (S i))) (x : Σ i, Lift (S i)) :
    (f x).1 = x.1 := by
  let U := (f ⁻¹' range (Sigma.mk (f x).1)) ∩ range (Sigma.mk x.1)
  have ho : IsOpen U := (IsOpenEmbedding.sigmaMk.isOpen_range.preimage f.continuous).inter
    IsOpenEmbedding.sigmaMk.isOpen_range
  let z : U := ⟨x, ⟨(f x).2, rfl⟩, ⟨x.2, rfl⟩⟩
  obtain ⟨a, ha, _⟩ := local_lift f.isOpenEmbedding ho (i := (f x).1) inter_subset_left
  obtain ⟨b, hb, _⟩ := local_lift (.id (X := Σ i, Lift (S i))) ho (i := x.1) inter_subset_right
  exact by_contra fun h ↦ overlap (hs _) (hs _) ha hb z (hd h)

private theorem same_point {x y : Σ i, Lift (S i)} (h : x.1 = y.1)
    (he : BooleanLuzin.project x.2 = BooleanLuzin.project y.2) : x = y := by
  obtain ⟨i, x⟩ := x
  obtain ⟨j, y⟩ := y
  change i = j at h
  subst j
  exact congrArg (Sigma.mk i) (BooleanLuzin.project_injective he)

/-- A sum of dense lifts is rigid precisely when different summands
disagree on a dense set of ordinary branches. -/
theorem sum_criterion (hs : ∀ i, Dense (S i)) :
    RigidSpace (Σ i, Lift (S i)) ↔ Pairwise fun i j ↦ Dense (difference (S i) (S j)) := by
  constructor
  · intro hr i j hij
    by_contra h
    obtain ⟨D, hn, ⟨e, he, hc⟩, ⟨g, hg, hd⟩⟩ := common (hs i) h
    let a : Lift (S i) → Σ i, Lift (S i) := @Sigma.mk I (fun k ↦ Lift (S k)) i
    let b : Lift (S j) → Σ i, Lift (S i) := @Sigma.mk I (fun k ↦ Lift (S k)) j
    apply no_swap hr ((show IsOpenEmbedding a from .sigmaMk).comp he)
      ((show IsOpenEmbedding b from .sigmaMk).comp hg)
    · rw [range_comp]
      exact isClosedMap_sigmaMk _ hc
    · rw [range_comp]
      exact isClosedMap_sigmaMk _ hd
    exact disjoint_left.mpr fun _ ⟨y, hy⟩ ⟨z, hz⟩ ↦ hij (congrArg Sigma.fst (hy.trans hz.symm))
  intro hd
  refine ⟨fun f ↦ ?_⟩
  ext1 x
  exact same_point (stays hs hd f x) (sum_agree hs hs f.isOpenEmbedding .id x)

end TopologyByExample.RigidTraces
