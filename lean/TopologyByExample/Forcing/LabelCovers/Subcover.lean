/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Ordinals

/-!
# Recovering a finite subcover in the ambient universe

Transfer the cover test on cofinal sets to a strictly increasing
sequence of indices, keeping the order of the covering terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set

/-- An earlier finite family covers one of the labels of every such list. -/
def Subcover (B H : ZFSet.{0}) : Prop :=
  ∀ d : OmegaOne → OmegaOne, StrictMono d →
    ∀ f : OmegaOne → ZFSet.{0}, (∀ i, f i ∈ B) → (∀ i, f i ⊆ apply H (idx (d i))) →
      ∃ i, ∃ S : Set OmegaOne, S.Finite ∧ S ⊆ Iio i ∧ ∀ x ∈ f i, ∃ j ∈ S, x ∈ f j

theorem LabelsIn.subcover (h : LabelsIn ambient) :
    ∃ X B H, Algebra ambient X B H ∧ Subcover B H := by
  obtain ⟨X, -, B, -, H, -, ha, hc⟩ := h
  refine ⟨X, B, H, ha, fun d hd f hB hH ↦ ?_⟩
  let J := ords.subsetCode (range d)
  let g := Function.invFun (idx ∘ d)
  have hleft : Function.LeftInverse g (idx ∘ d) :=
    Function.leftInverse_invFun (ords.inj.comp hd.injective)
  have hinv {i} (hi : i ∈ J) : idx (d (g i)) = i := by
    obtain ⟨_, ⟨j, rfl⟩, rfl⟩ := ords.mem_subsetCode.mp hi
    exact congrArg (idx ∘ d) (hleft j)
  let z : J → ZFSet.{0} := fun i ↦ f (g i.val)
  have hu : IsCofinalAleph1In ambient J := cofinal fun h ↦ not_countable_univ
    (α := OmegaOne) (by simpa using h.preimage hd.injective)
  have hs (i) (hi : i ∈ J) : apply (funGraph J z) i ⊆ apply H i := by
    rw [apply_funGraph _ hi]
    have hh := hH (g i)
    rw [hinv hi] at hh
    exact hh
  obtain ⟨i, hi, F, hF, hf, hcov⟩ := hc J (mem_univ _) (ords.subsetCode_subset _) hu
    _ (mem_univ _) (isFunc_funGraph (f := z) fun _ ↦ hB _) hs
  refine ⟨g i, g '' {j | j ∈ F}, ((mem_finSubsetsIn (mem_univ W)).mp hF).2.2.finite.image _,
    ?_, fun x hx ↦ ?_⟩
  · rintro _ ⟨j, hj, rfl⟩
    obtain ⟨hj', hji⟩ := ZFSet.mem_inter.mp (hf hj)
    refine hd.lt_iff_lt.mp (lt_iff.mp ?_)
    rwa [hinv hj', hinv hi]
  · have hm : x ∈ apply (funGraph J z) i := by rw [apply_funGraph _ hi]; exact hx
    obtain ⟨j, hj, h⟩ := hcov x hm
    rw [apply_funGraph _ (ZFSet.mem_inter.mp (hf hj)).1] at h
    exact ⟨g j, mem_image_of_mem _ hj, h⟩

end TopologyByExample.Forcing.LabelCovers
