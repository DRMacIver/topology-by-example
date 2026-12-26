/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Patterns

/-!
# The dense extension property of the branch forcing

Given the pattern at the submodel height, read it arbitrarily late
below the height. The row at the earlier reading differs by only
finitely many losses, which are all in the elementary submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

variable {θ K L h : ZFSet.{u}}

/-- The first submodel contains the target set of a pattern read at
a node below its height. -/
theorem targets_internal (H : Model V θ K) (hp : B.poset.P ∈ K)
    (hu : u ∈ b3FinSubsetsIn V B.T) (hd : d ∈ B.T)
    (hdk : dom d ∈ Model.height V K) (h : Fits u d) : B.targets u d ∈ K := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff
    (level_mem B.tree (B.souslin.isOrdinal_dom hd))).mp (B.finite_targets hu hd h)
  apply H.finite_mem hp hf
  intro x hx
  obtain ⟨ht, he⟩ := ZFSet.mem_sep.mp (hs hx)
  exact B.node_mem H hp ht (he.symm ▸ hdk)

/-- Read the requested simultaneous restriction from a node below the
height, with the row and the forbidden set in the model. -/
theorem read_below (H : Model V θ K) (hp : B.poset.P ∈ K)
    (hu : u ∈ b3FinSubsetsIn V B.T)
    (ht : t ∈ level B.T (Model.height V K)) (hβ : β ∈ Model.height V K)
    (huβ : ∀ v ∈ u, dom v = β) (he : e ∈ b3FinSubsetsIn V (Model.height V K))
    (hα : α ∈ Model.height V K) :
    ∃ d ∈ B.T, d ∈ K ∧ d ⊆ t ∧ α ⊆ dom d ∧ ∃ y ∈ powersetIn V B.X, y ∈ K ∧
      ZFSet.pair u (ZFSet.pair d y) ∈ B.rules ∧
        ∀ x ∈ K, x ∈ B.mask (B.targets u t) e → x ∈ y := by
  have hδ := H.height_mem
  have ho := isOrdinal_aleph1In.mem hδ
  have hγ := union_mem_of_isOrdinal ho hα hβ
  obtain ⟨ht, hdt⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨d, hd, hdγ, hdt'⟩ := TreePoset.exists_restrict B.souslin ht
    (ZFSet.mem_inter.mp hγ).2 (hdt.symm ▸ ho.isTransitive _ hγ)
  have hdk : dom d ∈ Model.height V K := hdγ.symm ▸ hγ
  have hf : Fits u d := by
    intro v hv
    rw [huβ v hv, hdγ]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hδv := trans aleph1In_mem hδ
  have hδo := isOrdinal_aleph1In.isTransitive _ hδ
  obtain ⟨f, hfe, hcov⟩ := B.refine_mask hδ hu hd ht hdt' hf
    (fin_mono hδv aleph1In_mem hδo he)
  obtain ⟨hy, hr⟩ := B.row hu hd hf (fin_mono hδv aleph1In_mem hδo hfe)
  have hfk := fin_height H hp hfe
  have hyk := B.mask_internal H hp (B.targets_internal H hp hu hd hdk hf) hfk
  refine ⟨d, hd, B.node_mem H hp hd hdk, hdt', ?_, _, hy, hyk, hr, ?_⟩
  · rw [hdγ]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  intro x hx hm
  obtain ⟨s, -, i, hi, rfl⟩ := ZFSet.mem_prod.mp (B.sub (B.mask_sub hm))
  exact hcov s i (ZFSet.mem_inter.mpr ⟨(H.unpair hx).2, hi⟩) hm

/-- The dense-extension calculation, for all isomorphic pairs and for
all nodes of the height of the first submodel. -/
theorem reads (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K))) :
    B.table.Reads θ K L h (B.masks (Model.height V K)) := by
  have H := C.iso.model₁
  refine ⟨C, B.souslin, (B.parameters H C.left).1, ?_, fun _ hp _ ↦ B.same C hp, ?_⟩
  · intro z hz
    obtain ⟨_, -, _, -, rfl⟩ := B.of_masks hz
    exact B.mask_sub
  intro z hz t ht
  obtain ⟨w, hw, e, he, rfl⟩ := B.of_masks hz
  obtain ⟨u, hu, huk, β, hβ, hud, rfl⟩ := B.pattern H C.left hw ht
  exact ⟨u, hu, huk, fun _ hα ↦ B.read_below H C.left hu ht hβ hud he hα⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
