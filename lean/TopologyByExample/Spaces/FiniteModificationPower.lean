/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous Urysohn space that is not functionally Hausdorff

Let `Y` be a regular `T₁` space with two points `a ≠ b` at which every continuous real function
agrees; the Tychonoff corkscrew is such a space. Index coordinates by `I = Y × ℕ` and let
`p : I → Y` be the first projection. The witness is the subspace of the power `Y ^ I` of all
`x` that differ from `p` at only finitely many coordinates. It is regular and `T₁`, hence
Urysohn. Changing one coordinate embeds `Y`, so the images of `a` and `b` are not separated by a
continuous real function.

For `x` in the witness and `v ∈ Y`, the coordinates where `x` takes the value `v` form a countably
infinite set. Hence for two points `x`, `y` of the witness there is a permutation `σ` of `I` with
`y = x ∘ σ`. Precomposition with `σ` is a homeomorphism of the power that changes any two points
at corresponding finite sets of coordinates, so it preserves the witness and carries `x` to `y`.

The declarations are in the namespace `TopologyByExample.FiniteModificationPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal

namespace TopologyByExample.FiniteModificationPower

attribute [local instance] Classical.propDecidable

variable (Y : Type)

/-- The points of `Y ^ (Y × ℕ)` that differ from the first projection at finitely many
coordinates. -/
def FinMod : Set (Y × ℕ → Y) := {x | {i | x i ≠ i.1}.Finite}

variable {Y}

/-- Changing finitely many coordinates of a point of `FinMod Y` stays in `FinMod Y`. -/
theorem mem_finMod_of_finite {x z : Y × ℕ → Y} (hx : x ∈ FinMod Y) (h : {i | z i ≠ x i}.Finite) :
    z ∈ FinMod Y := by
  refine (hx.union h).subset fun i hi ↦ ?_
  by_contra hne
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hne hi
  exact hi (hne.2.trans hne.1)

/-- Every value is taken at countably infinitely many coordinates. -/
theorem mk_fiber {x : Y × ℕ → Y} (hx : x ∈ FinMod Y) (v : Y) : #{i // x i = v} = ℵ₀ := by
  have hinf : ({i | x i = v} : Set (Y × ℕ)).Infinite := by
    intro hfin
    have : ((fun n : ℕ ↦ (v, n)) ⁻¹' ({i | x i = v} ∪ {i | x i ≠ i.1})).Finite :=
      (hfin.union hx).preimage (fun _ _ _ _ h ↦ by simpa using h)
    refine infinite_univ (α := ℕ) (this.subset fun n _ ↦ ?_)
    by_cases h : x (v, n) = v
    · exact Or.inl h
    · exact Or.inr h
  have hcount : ({i | x i = v} : Set (Y × ℕ)).Countable := by
    refine ((countable_range fun n : ℕ ↦ (v, n)).union hx.countable).mono fun i hi ↦ ?_
    by_cases h : x i = i.1
    · exact Or.inl ⟨i.2, by simp only [mem_ofPred_eq] at hi; rw [← hi, h]⟩
    · exact Or.inr h
  have : Countable {i // x i = v} := hcount.to_subtype
  have : Infinite {i // x i = v} := hinf.to_subtype
  exact mk_eq_aleph0 _

variable [TopologicalSpace Y]

/-- Precomposition with a permutation of the coordinates, as a homeomorphism of the witness,
provided it maps one point of the witness into the witness. -/
noncomputable def perm (σ : Y × ℕ ≃ Y × ℕ) {x : Y × ℕ → Y} (hx : x ∈ FinMod Y)
    (hxσ : x ∘ σ ∈ FinMod Y) : FinMod Y ≃ₜ FinMod Y where
  toFun z := ⟨z.val ∘ σ, mem_finMod_of_finite hxσ <| by
    refine ((z.property.union hx).preimage σ.injective.injOn).subset fun i hi ↦ ?_
    by_contra hne
    simp only [mem_union, mem_ofPred_eq, not_or, not_not, mem_preimage, comp_apply] at hne hi
    exact hi (hne.1.trans hne.2.symm)⟩
  invFun z := ⟨z.val ∘ σ.symm, mem_finMod_of_finite hx <| by
    refine ((z.property.union hxσ).preimage σ.symm.injective.injOn).subset fun i hi ↦ ?_
    by_contra hne
    simp only [mem_union, mem_ofPred_eq, not_or, not_not, mem_preimage, comp_apply,
      Equiv.apply_symm_apply] at hne hi
    exact hi (hne.1.trans hne.2.symm)⟩
  left_inv z := Subtype.ext (funext fun i ↦ by simp)
  right_inv z := Subtype.ext (funext fun i ↦ by simp)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦ (continuous_apply (σ i)).comp continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦ (continuous_apply (σ.symm i)).comp continuous_subtypeVal

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace (FinMod Y) := by
  refine ⟨fun x y ↦ ?_⟩
  have e : ∀ v, {i // y.val i = v} ≃ {i // x.val i = v} := fun v ↦
    (Cardinal.eq.1 ((mk_fiber y.property v).trans (mk_fiber x.property v).symm)).some
  let σ := Equiv.ofFiberEquiv e
  have hσ : x.val ∘ σ = y.val := funext fun i ↦ Equiv.ofFiberEquiv_map e i
  refine ⟨perm σ x.property (hσ ▸ y.property), Subtype.ext ?_⟩
  change x.val ∘ σ = y.val
  exact hσ

/-- Changing the coordinate `(a, 0)` embeds `Y` in the witness. -/
noncomputable def inj (a : Y) (y : Y) : FinMod Y :=
  ⟨update (fun i : Y × ℕ ↦ i.1) (a, 0) y, ((finite_singleton (a, 0)).subset fun i hi ↦ by
    by_contra h
    exact hi (update_of_ne h _ _))⟩

/-- The embedding of `Y` is continuous. -/
theorem continuous_inj (a : Y) : Continuous (inj a) := by
  unfold inj
  apply Continuous.subtype_mk
  exact continuous_const.update (a, 0) continuous_id

/-- If every continuous real function on `Y` agrees at `a ≠ b`, the witness is not functionally
Hausdorff. -/
theorem not_functionallyHausdorffSpace {a b : Y} (hab : a ≠ b)
    (h : ∀ f : Y → unitInterval, Continuous f → f a = f b) :
    ¬ FunctionallyHausdorffSpace (FinMod Y) := by
  intro hfh
  have hne : inj a a ≠ inj a b := fun h' ↦ hab (by
    simpa [inj] using congrFun (congrArg Subtype.val h') (a, 0))
  obtain ⟨f, hf0, hf1⟩ := hfh.exists_continuousMap _ _ hne
  have := h _ (f.continuous.comp (continuous_inj a))
  simp only [comp_apply, hf0, hf1] at this
  exact zero_ne_one this

end TopologyByExample.FiniteModificationPower
