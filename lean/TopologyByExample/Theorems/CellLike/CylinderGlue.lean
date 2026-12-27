/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cylinder
public import TopologyByExample.Theorems.CellLike.Attachment

/-!
# Pushout description of the mapping cylinder

The sole new cell is the prism on the domain, attached to
the codomain along the last endpoint.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cyl

variable {E B Z : SSet.{0}} (f : E ⟶ B)

/-- Attachment of the prism to the top. -/
def attach : Attachment (along (1 : Fin 2) E) (tip f) Unit where
  face _ := f
  cell _ := body f
  comm _ := (end_body f).symm
  cover := by
    rintro k (y | ⟨t, x⟩)
    · exact Or.inl ⟨y, rfl⟩
    · exact Or.inr ⟨(), (t.val, x), put_time f t x⟩
  meets := by
    rintro k _ ⟨t, x⟩ y h
    change put f t x = Sum.inl y at h
    by_cases ht : t = SSet.stdSimplex.const 1 1 k
    · subst t
      exact ⟨x, rfl⟩
    · rw [show put f t x = Sum.inr (⟨t, ht⟩, x) from put_time f ⟨t, ht⟩ x] at h
      contradiction
  single := by
    rintro k _ _ ⟨t, x⟩ ⟨t', x'⟩ ho h
    change put f t x = put f t' x' at h
    have ht : t ≠ SSet.stdSimplex.const 1 1 k := by
      rintro rfl
      exact ho ⟨x, rfl⟩
    rw [show put f t x = Sum.inr (⟨t, ht⟩, x) from put_time f ⟨t, ht⟩ x] at h
    by_cases ht' : t' = SSet.stdSimplex.const 1 1 k
    · subst t'
      rw [put_top] at h
      contradiction
    rw [show put f t' x' = Sum.inr (⟨t', ht'⟩, x') from put_time f ⟨t', ht'⟩ x'] at h
    obtain ⟨he, he'⟩ := Prod.mk.inj (Sum.inr.inj h)
    exact ⟨rfl, Prod.ext (congrArg Subtype.val he) he'⟩

theorem glue (v : B ⟶ Z) (t : Simplex 1 ⊗ E ⟶ Z) (h : along (1 : Fin 2) _ ≫ t = f ≫ v) :
    ∃ w : Cyl f ⟶ Z, tip f ≫ w = v ∧ body f ≫ w = t := by
  obtain ⟨w, hw, ht⟩ := (attach f).glue v (fun _ ↦ t) (fun _ ↦ h.symm)
  exact ⟨w, hw, ht ()⟩

theorem ext {v w : Cyl f ⟶ Z} (ht : tip f ≫ v = tip f ≫ w)
    (hb : body f ≫ v = body f ≫ w) : v = w :=
  (attach f).ext ht (fun _ ↦ hb)

/-- Collapse the prism to the top. -/
def proj : Cyl f ⟶ B := (glue f (𝟙 _) (snd _ _ ≫ f) rfl).choose

theorem tip_proj : tip f ≫ proj f = 𝟙 _ := (glue f (𝟙 _) (snd _ _ ≫ f) rfl).choose_spec.1

theorem body_proj : body f ≫ proj f = snd _ _ ≫ f :=
  (glue f (𝟙 _) (snd _ _ ≫ f) rfl).choose_spec.2

theorem base_proj : base f ≫ proj f = f := by
  rw [base, Category.assoc, body_proj]
  rfl

end Cyl

end TopologyByExample.CellLike
