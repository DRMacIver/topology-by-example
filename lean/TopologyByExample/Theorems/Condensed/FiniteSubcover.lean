/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Presentable.Finite
public import TopologyByExample.Theorems.Condensed.Quasicompact
import Mathlib.CategoryTheory.Sites.LeftExact

/-!
# Categorical compactness implies quasicompactness

For a family of arrows into a finitely presentable object `X`, glue two copies of
`X` along each finite subfamily. The two inclusions agree in the filtered colimit
if the family is jointly epimorphic. They then agree at a finite stage, whose
arrows must therefore already be jointly epimorphic.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open CategoryTheory Limits

universe u v

namespace TopologyByExample.CondensedTopology.Ordinary

section

variable {C : Type v} [Category.{u} C] [HasColimits C]
  {X : C} {ι : Type u} {Y : ι → C} (f : ∀ i, Y i ⟶ X)

private noncomputable abbrev subfamily (s : Finset ι) : (∐ fun i : s ↦ Y i.val) ⟶ X :=
  Sigma.desc (fun i : s ↦ f i.val)

private lemma subfamily_comp_eq {s : Finset ι} {Z : C} (a b : X ⟶ Z)
    (h : ∀ i : s, f i.val ≫ a = f i.val ≫ b) :
    subfamily f s ≫ a = subfamily f s ≫ b := by
  apply Sigma.hom_ext
  intro i
  simpa only [subfamily, Sigma.ι_comp_desc_assoc] using h i

private lemma subfamily_condition {s : Finset ι} {i : ι} (hi : i ∈ s) :
    f i ≫ pushout.inl (subfamily f s) (subfamily f s) =
    f i ≫ pushout.inr (subfamily f s) (subfamily f s) := by
  have h := congrArg (Sigma.ι (fun j : s ↦ Y j.val) ⟨i, hi⟩ ≫ ·)
    (pushout.condition (f := subfamily f s) (g := subfamily f s))
  simpa only [subfamily, Sigma.ι_comp_desc_assoc] using h

private noncomputable def doubles : Finset ι ⥤ C where
  obj s := pushout (subfamily f s) (subfamily f s)
  map {s t} h := pushout.desc (pushout.inl _ _) (pushout.inr _ _)
    (subfamily_comp_eq f _ _ fun i ↦ subfamily_condition f (h.le i.property))
  map_id _ := by apply pushout.hom_ext <;> simp
  map_comp _ _ := by apply pushout.hom_ext <;> simp

private theorem finite_subfamily [IsFinitelyPresentable.{u} X]
    (hf : ∀ ⦃Z : C⦄ (a b : X ⟶ Z), (∀ i, f i ≫ a = f i ≫ b) → a = b) :
    ∃ s : Finset ι, ∀ ⦃Z : C⦄ (a b : X ⟶ Z), (∀ i : s, f i.val ≫ a = f i.val ≫ b) → a = b := by
  classical
  let F := doubles f
  let l : X ⟶ F.obj ∅ := pushout.inl (subfamily f ∅) (subfamily f ∅)
  let r : X ⟶ F.obj ∅ := pushout.inr (subfamily f ∅) (subfamily f ∅)
  have h : l ≫ colimit.ι F ∅ = r ≫ colimit.ι F ∅ := by
    apply hf
    intro i
    let e : (∅ : Finset ι) ⟶ {i} := homOfLE (Finset.empty_subset _)
    rw [← colimit.w F e, ← Category.assoc l, ← Category.assoc r]
    simp only [l, r, F, doubles, pushout.inl_desc, pushout.inr_desc]
    rw [← Category.assoc, ← Category.assoc, subfamily_condition f (Finset.mem_singleton_self i)]
  obtain ⟨s, p, q, hpq⟩ := IsFinitelyPresentable.exists_eq_of_isColimit
    (colimit.isColimit F) (i := ∅) (j := ∅) l r h
  simp only [l, r, F, doubles, pushout.inl_desc, pushout.inr_desc] at hpq
  refine ⟨s, ?_⟩
  intro Z a b hab
  obtain ⟨d, hl, hr⟩ := pushout.exists_desc _ _ a b (subfamily_comp_eq f a b hab)
  exact hl.symm.trans ((congrArg (· ≫ d) hpq).trans hr)

end

/-- A categorically compact condensed set is quasicompact. -/
public theorem quasicompact_of_isFinitelyPresentable {X : CondensedSet.{u}}
    [IsFinitelyPresentable.{u + 1} X] : Quasicompact X := by
  intro ι Y f hf
  exact finite_subfamily f hf

end TopologyByExample.CondensedTopology.Ordinary
