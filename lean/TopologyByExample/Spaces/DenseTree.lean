/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OpenDense
public import TopologyByExample.Spaces.RigidBranch
public import TopologyByExample.Theorems.LargeSubtrees
public import TopologyByExample.Theorems.CountableClosed

/-!
# A rigid irreducible T₁ space

Keep only the dense open sets and the empty set in the topology of the tree.
A set smaller than the alphabet is nowhere dense in the tree, so its closure
does not grow under this change. Thus the minimum sizes of accumulating sets
still distinguish all the points. The whole space is now irreducible and has
no generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal

namespace TopologyByExample.Spaces.DenseTree

open BranchCard OpenDense

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

local notation "B" => Branch.X k

/-- The dense open topology on the labelled tree. -/
abbrev Y := OpenDense.X B

private theorem preimageSmall (S : Set Y) : #(f ⁻¹' S) ≤ #S := by
  exact mk_le_of_injective (f := fun a : f ⁻¹' S ↦ (⟨f a.val, a.property⟩ : S))
    (fun _ _ he ↦ Subtype.ext (bijective.1 (congrArg Subtype.val he)))

private theorem lower (x : B) {S : Set Y} (hx : f x ∉ S) (hc : f x ∈ closure S) :
    k (Branch.val k x) ≤ #S := by
  by_contra! h
  have hs := (preimageSmall S).trans_lt (h.trans_le (bound _))
  have ht : IsClosed (f '' closure (f ⁻¹' S)) :=
    closed_image _ isClosed_closure (small _ hs)
  have hsub : S ⊆ f '' closure (f ⁻¹' S) := by
    intro y hy
    obtain ⟨z, rfl⟩ := bijective.2 y
    exact ⟨z, subset_closure hy, rfl⟩
  obtain ⟨z, hz, he⟩ := closure_minimal hsub ht hc
  have eq : z = x := bijective.1 he
  subst z
  exact (Branch.lower k x (A := f ⁻¹' S) hx hz).not_gt ((preimageSmall S).trans_lt h)

private theorem transfer (e : Y ≃ₜ Y) (x y : B) (he : e (f x) = f y) :
    k (Branch.val k y) ≤ k (Branch.val k x) := by
  obtain ⟨A, hx, hc, ha⟩ := Branch.witness k bound x
  have hn : f y ∉ (e ∘ f) '' A := by
    rintro ⟨z, hz, hz'⟩
    exact hx ((bijective.1 (e.injective (hz'.trans he.symm))) ▸ hz)
  have hcl : f y ∈ closure ((e ∘ f) '' A) := by
    rw [← he]
    exact image_closure_subset_closure_image (e.continuous.comp continuous_f)
      (mem_image_of_mem _ hc)
  exact (lower y hn hcl).trans (mk_image_le.trans ha)

instance : RigidSpace Y where
  out e := by
    apply Homeomorph.ext
    intro z
    obtain ⟨x, rfl⟩ := bijective.2 z
    obtain ⟨y, hy⟩ := bijective.2 (e (f x))
    have eq : y = x := BranchCard.inj (le_antisymm (transfer e x y hy.symm)
      (transfer e.symm y x (e.symm_apply_eq.mpr hy)))
    exact hy.symm.trans (congrArg f eq)

/-- Every countable set stays closed. -/
theorem closed (S : Set Y) (hs : S.Countable) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro z hz
  obtain ⟨x, rfl⟩ := bijective.2 z
  by_contra hx
  exact (large _).not_ge ((lower x hx hz).trans (mk_le_aleph0_iff.mpr hs.to_subtype))

instance : T1Space Y := ⟨fun x ↦ closed _ (countable_singleton x)⟩

instance : Uncountable Y := by
  have hi : Function.Injective (fun i ↦ f (Branch.pt k [i])) :=
    fun _ _ he ↦ (List.cons.inj (bijective.1 he)).1
  exact aleph0_lt_mk_iff.mp ((aleph0_lt_continuum.trans
    ((Cardinal.cantor _).trans huge)).trans_le (mk_le_of_injective hi))

theorem crowded (z : Y) : ¬IsOpen ({z} : Set Y) := by
  obtain ⟨x, rfl⟩ := bijective.2 z
  intro ho
  have ht := ho.preimage continuous_f
  have he : f ⁻¹' {f x} = {x} := Set.ext fun _ ↦ bijective.1.eq_iff
  rw [he] at ht
  exact Branch.crowded k bound x ht

end TopologyByExample.Spaces.DenseTree
