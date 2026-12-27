/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Parametric
public import TopologyByExample.Theorems.CellLike.Point

/-!
# Composition, cancellation and retraction for extension problems

An extra parameter space can be left unrestricted by using
its empty subcomplex. This gives cancellation of a final
map with the parametric extension property.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y} {g : B ⟶ C}

namespace Good

theorem extend (h : Good Z e) (u : A ⊗ X ⟶ Z) : ∃ w : B ⊗ X ⟶ Z, e ▷ X ≫ w = u := by
  let k : (⊥ : X.Subcomplex).toSSet ⟶ Z := default
  obtain ⟨w, _, hw⟩ := h (⊥ : X.Subcomplex).ι (snd _ _ ≫ k) u (by
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    exact fun x ↦ (show False from x.2.property).elim)
  exact ⟨w, hw⟩

theorem plain (h : Good Z e) (u : A ⟶ Z) : ∃ w : B ⟶ Z, e ≫ w = u := by
  obtain ⟨w, hw⟩ := h.extend (fst A (Simplex 0) ≫ u)
  exact ⟨lift (𝟙 B) (toPoint B) ≫ w, congrArg (fun t ↦ lift (𝟙 A) (toPoint A) ≫ t) hw⟩

theorem comp (h : Good Z e) (k : Good Z g) : Good Z (e ≫ g) := by
  intro X Y d _ u v he
  obtain ⟨w, hw, hw'⟩ := h d (g ▷ X ≫ u) v he
  obtain ⟨t, ht, ht'⟩ := k d u w hw.symm
  exact ⟨t, ht, (congrArg (fun z ↦ e ▷ Y ≫ z) ht').trans hw'⟩

theorem cancel (h : Good Z (e ≫ g)) (k : Good Z g) : Good Z e := by
  intro X Y d _ u v he
  obtain ⟨w, hw⟩ := k.extend u
  obtain ⟨t, ht, ht'⟩ := h d w v (show e ▷ X ≫ g ▷ X ≫ w = _ by rw [hw, he])
  exact ⟨g ▷ Y ≫ t, (congrArg (fun z ↦ g ▷ X ≫ z) ht).trans hw, ht'⟩

theorem iso (e : A ⟶ B) [IsIso e] : Good Z e := by
  intro X Y d _ u v he
  refine ⟨inv e ▷ Y ≫ v, ?_, ?_⟩
  · change inv e ▷ X ≫ A ◁ d ≫ v = u
    rw [← he, ← Category.assoc, ← comp_whiskerRight, IsIso.inv_hom_id, id_whiskerRight,
      Category.id_comp]
  · rw [← Category.assoc, ← comp_whiskerRight, IsIso.hom_inv_id, id_whiskerRight, Category.id_comp]

theorem retract (h : Good Z (e ≫ g)) (r : C ⟶ B) (hr : g ≫ r = 𝟙 B) : Good Z e := by
  intro X Y d _ u v he
  have h₁ (W : SSet.{0}) : g ▷ W ≫ r ▷ W = 𝟙 _ := by
    rw [← comp_whiskerRight, hr, id_whiskerRight]
  obtain ⟨t, ht, ht'⟩ := h d (r ▷ X ≫ u) v (by
    change e ▷ X ≫ g ▷ X ≫ r ▷ X ≫ u = _
    rw [← Category.assoc (g ▷ X), h₁, Category.id_comp, he])
  refine ⟨g ▷ Y ≫ t, ?_, ht'⟩
  change g ▷ X ≫ C ◁ d ≫ t = u
  rw [ht, ← Category.assoc, h₁, Category.id_comp]

end Good

end TopologyByExample.CellLike
