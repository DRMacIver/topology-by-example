/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Projections
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Subspaces closed under finite changes

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

open scoped Classical in
/-- One can change any one coordinate while staying in the subspace. -/
def Changes (S : Set (∀ i, Y i)) : Prop :=
  ∀ x ∈ S, ∀ (i : I) (a : Y i), update x i a ∈ S

/-- Changing finitely many coordinates of one point gives a dense subset. -/
theorem Changes.dense {S : Set (∀ i, Y i)} (h : Changes S) (hn : S.Nonempty) : Dense S := by
  classical
  intro x
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨F, hf⟩ := cylinder hu
  suffices ∃ z ∈ S, ∀ i ∈ F, z i = x i by
    obtain ⟨z, hz, he⟩ := this
    exact ⟨z, hf z he, hz⟩
  clear hf
  induction F using Finset.induction_on with
  | empty =>
    obtain ⟨z, hz⟩ := hn
    exact ⟨z, hz, by simp⟩
  | @insert i F hi ih =>
    obtain ⟨z, hz, he⟩ := ih
    refine ⟨_, h z hz i (x i), fun j hj ↦ ?_⟩
    by_cases hji : j = i
    · subst j
      exact update_self _ _ _
    exact (update_of_ne hji _ _).trans (he j ((Finset.mem_insert.mp hj).resolve_left hji))

/-- If all continuous maps from each factor to a fixed T₁ space are
constant, the same holds for subspaces closed under finite changes.
For example the target can be the real line. -/
theorem Changes.constant {S : Set (∀ i, Y i)} (h : Changes S)
    {T : Type*} [TopologicalSpace T] [T1Space T]
    (hc : ∀ i, ∀ g : Y i → T, Continuous g → ∀ x y, g x = g y)
    (f : S → T) (hf : Continuous f) (x y : S) : f x = f y := by
  classical
  let D := {z | ∃ hz : z ∈ S, f ⟨z, hz⟩ = f x}
  have hd : Changes D := by
    rintro z ⟨hz, he⟩ i a
    let L : Y i → S := fun b ↦ ⟨_, h _ hz i b⟩
    have hl : Continuous L :=
      ((continuous_const : Continuous (fun _ : Y i ↦ z)).update i continuous_id).subtype_mk _
    have h₀ : L (z i) = ⟨z, hz⟩ := Subtype.ext (update_eq_self _ _)
    have h₁ : f (L a) = f (L (z i)) := hc i _ (hf.comp hl) a (z i)
    rw [h₀] at h₁
    exact ⟨h z hz i a, h₁.trans he⟩
  have hcl : IsClosed (f ⁻¹' {f x}) := isClosed_singleton.preimage hf
  obtain ⟨C, ho, he⟩ := isClosed_induced_iff.mp hcl
  have hsub : D ⊆ C := by
    rintro z ⟨hz, hm⟩
    exact show (⟨z, hz⟩ : S) ∈ Subtype.val ⁻¹' C from he.symm ▸ hm
  have hmem : y ∈ Subtype.val ⁻¹' C := closure_minimal hsub ho
    (hd.dense ⟨x.val, x.property, rfl⟩ y.val)
  rw [he] at hmem
  exact (show f y = f x from hmem).symm

/-- Strong connectedness passes to subspaces closed under finite changes. -/
theorem Changes.strong {S : Set (∀ i, Y i)} (h : Changes S)
    (hc : ∀ i, StronglyConnectedSpace (Y i)) : StronglyConnectedSpace S :=
  ⟨fun f ↦ h.constant (fun i g hg ↦ (hc i).apply_eq_apply ⟨g, hg⟩) f f.continuous⟩

/-- Every subspace of a product of punctiform spaces is punctiform. -/
theorem punctiform (S : Set (∀ i, Y i)) (h : ∀ i, PunctiformSpace (Y i)) : PunctiformSpace S := by
  refine ⟨fun K hk hp x hx y hy ↦ Subtype.ext (funext fun i ↦ ?_)⟩
  have hi : Continuous (fun z : S ↦ z.val i) := (continuous_apply i).comp continuous_subtypeVal
  exact (h i).out _ (hk.image hi) (hp.image _ hi.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

end TopologyByExample.OrderedCantorPairs
