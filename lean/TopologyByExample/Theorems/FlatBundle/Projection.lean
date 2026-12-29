/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Cover

/-!
# Projection and sections of a flat bundle

The projection is induced by the first coordinate. Every point of
the fibre fixed by the action gives a section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FlatBundle

open Topology

variable {Γ U X Y F : Type*} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [TopologicalSpace Y] [TopologicalSpace F] [MulAction Γ U]
  {p : U → X} (hp : IsQuotientCoveringMap p Γ)

include hp in
private theorem factors (f : C(U, Y)) (hf : ∀ (g : Γ) x, f (g • x) = f x) :
    Function.FactorsThrough f p := by
  intro x y h
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp h
  exact hf g y

/-- Descend an invariant map along a quotient covering. -/
def descend (f : C(U, Y)) (hf : ∀ (g : Γ) x, f (g • x) = f x) : C(X, Y) :=
  let P : C(U, X) := ⟨p, hp.continuous⟩
  have hP : IsQuotientMap P := hp.toIsQuotientMap
  hP.lift f (factors hp f hf)

theorem descend_apply (f : C(U, Y)) (hf : ∀ (g : Γ) x, f (g • x) = f x) (x : U) :
    descend hp f hf (p x) = f x := by
  let P : C(U, X) := ⟨p, hp.continuous⟩
  have hP : IsQuotientMap P := hp.toIsQuotientMap
  exact DFunLike.congr_fun (hP.lift_comp f (factors hp f hf)) x

variable [MulAction Γ F] [ContinuousConstSMul Γ F]

/-- The projection to the base of the bundle. -/
def projection : C(Total Γ U F, X) :=
  descend (cover hp) ⟨p ∘ Prod.fst, hp.continuous.comp continuous_fst⟩
    (fun g _ ↦ hp.map_smul g)

theorem projection_apply (x : U × F) : projection hp (mk Γ x) = p x.1 :=
  descend_apply _ _ _ x

/-- The section induced by a point fixed by every deck transformation. -/
def constantSection (c : F) (hc : ∀ g : Γ, g • c = c) : C(X, Total Γ U F) :=
  descend hp ⟨fun x ↦ mk Γ (x, c), (cover hp).continuous.comp
    (continuous_id.prodMk continuous_const)⟩ fun g x ↦ by
      change mk Γ (g • x, c) = mk Γ (x, c)
      exact mk_eq.mpr ⟨g, Prod.ext rfl (hc g)⟩

theorem constantSection_apply (c : F) (hc : ∀ g : Γ, g • c = c) (x : U) :
    constantSection hp c hc (p x) = mk Γ (x, c) := descend_apply _ _ _ x

theorem projection_constantSection (c : F) (hc : ∀ g : Γ, g • c = c) (x : X) :
    projection hp (constantSection hp c hc x) = x := by
  obtain ⟨u, rfl⟩ := hp.surjective x
  rw [constantSection_apply, projection_apply]

end TopologyByExample.FlatBundle
