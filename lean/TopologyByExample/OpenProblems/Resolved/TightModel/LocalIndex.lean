/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexRun

/-!
# Countable choices of indices below a Souslin level

For a dense family of cones carrying a refinement, every node at
a suitable elementary submodel height already carries a refinement
from the submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead

namespace Indices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y L U W T R I f g a b x y z k m n p q r s t α β δ θ K : ZFSet.{u}}

open PPointLimit PartitionTight ENS

/-- Countable models may be chosen with arbitrary specified parameters. -/
theorem model_for (l : List ZFSet.{u}) (h : ∀ x ∈ l, x ∈ V) :
    ∃ θ K, Model V θ K ∧ ∀ x ∈ l, x ∈ K := by
  have hs : IsStationaryIn V (aleph1In V) := by
    refine ⟨fun _ h ↦ h, fun C _ hc ↦ ?_⟩
    obtain ⟨x, hx, -⟩ := hc.2.1 _ omega_mem_aleph1In
    exact ⟨_, hc.1 hx, hx⟩
  obtain ⟨θ, K, hm, -, hk⟩ := stationary_model hs l h
  exact ⟨θ, K, hm, hk⟩

/-- Success means that a further thinning already works on this cone. -/
def Works (R U A s : ZFSet.{u}) :=
  ∃ B ∈ U, B ⊆ A ∧ ZFSet.pair s B ∈ R

/-- Every node at the height of the model has a submodel refinement. -/
theorem local_choice (H : Model V θ K) (ht : IsBinarySouslinTreeIn V T)
    (hT : T ∈ K) (hr : R ∈ K) (hu : U ∈ K) (ha : A ∈ K)
    (hm : ∀ t ∈ T, ∀ s ∈ T, t ⊆ s → ∀ B ∈ U, ZFSet.pair t B ∈ R → ZFSet.pair s B ∈ R)
    (hd : ∀ t ∈ T, ∃ y ∈ T, t ⊆ y ∧ Works R U A y)
    (hs : s ∈ level T (Model.height V K)) : Works R (K ∩ U) A s := by
  have hv := H.trans hT
  have hv' := H.trans hr
  have hu' := H.trans hu
  have ha' := H.trans ha
  have hd' : Definable1 V (Works R U A) := by unfold Works; zfdef
  have hm' (x) (hx : x ∈ T) (y) (hy : y ∈ T) (hle : x ⊆ y) :
      Works R U A x → Works R U A y := by
    rintro ⟨B, hb, hba, he⟩
    exact ⟨B, hb, hba, hm x hx y hy hle B hb he⟩
  let P (α : ZFSet.{u}) := ∀ t ∈ T, α ⊆ dom t → Works R U A t
  have hn : ∃ x, x ∈ K := ⟨T, hT⟩
  have hb : BDef K (fun ρ ↦ P (ρ 0)) := by
    unfold P Works
    simp only [dom_test]
    change BDef K (fun ρ ↦ ∀ d ∈ T,
      (∀ i ∈ ρ 0, ∃ p ∈ d, ∃ a ∈ p, ∃ y ∈ a, ZFSet.pair i y ∈ d) →
        ∃ B ∈ U, (∀ i ∈ B, i ∈ A) ∧ ZFSet.pair d B ∈ R)
    bdef hn
  obtain ⟨α, hk, hα, h⟩ := pick_bounded H (H.aleph1 hT) (R := P) hb
    (ht.exists_level hv hd' hm' hd)
  obtain ⟨hs, he⟩ := ZFSet.mem_sep.mp hs
  have he' : α ⊆ dom s := he.symm ▸ (isOrdinal_aleph1In.mem H.height_mem).subset_of_mem
    (ZFSet.mem_inter.mpr ⟨hk, hα⟩)
  obtain ⟨t, ht', het, hts⟩ := TreePoset.exists_restrict ht hs hα he'
  have htk := TreePoset.level_subset H (TreePoset.mem_trees.mpr ⟨hv, ht⟩) hT ht'
    (show dom t ∈ K from het.symm ▸ hk)
  have hf : BDef K (fun ρ ↦ (∀ i ∈ ρ 0, i ∈ A) ∧ ZFSet.pair t (ρ 0) ∈ R) := by bdef hn
  obtain ⟨B, hbk, hb, hba, hbr⟩ := pick_bounded H hu
    (R := fun B ↦ B ⊆ A ∧ ZFSet.pair t B ∈ R) hf (h t ht' (by rw [het]))
  exact ⟨B, ZFSet.mem_inter.mpr ⟨hbk, hb⟩, hba, hm t ht' s hs hts B hb hbr⟩

end Indices

end TopologyByExample.Forcing.LevelSelection
