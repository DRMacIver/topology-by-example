/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.Representatives

/-!
# Substituting on all monomials of labels

In a list of representatives replace each represented label by its
input label. Leave a monomial outside the list unchanged. Comparing
each representative with a constant name shows that this substitution
eventually fixes every old monomial and separates any two monomials.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh.Representatives

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T z : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {A : GermMap f S T} {x : P.Generics} {v : Q.Generics → ℕ ↪ ZFSet.{u}}
  {σ : Q.Generics → ℕ → ℕ} {u : ℕ ↪ ZFSet.{u}} (h : Representatives A x v σ u)

/-- The substitution induced on the full set of labels. -/
def substitute (_h : Representatives A x v σ u) (y : Q.Generics) :
    Finset ZFSet.{u} → Finset ZFSet.{u} :=
  Function.extend (Finset.map u) (fun a ↦ (imageVar σ y a).map (v y)) id

theorem substitute_map (y : Q.Generics) (a : Finset ℕ) :
    h.substitute y (a.map u) = (imageVar σ y a).map (v y) :=
  (Finset.map_injective u).extend_apply _ _ a

theorem substitute_other (y : Q.Generics) {b : Finset ZFSet.{u}}
    (hb : b ∉ Set.range (Finset.map u)) : h.substitute y b = b :=
  Function.extend_apply' _ _ _ hb

include h in
theorem compare_constant (hs : S ∈ M.carrier) (hz : z ∈ S) (i : ℕ) :
    ∀ᶠ y in germFilter f x, v y (σ y i) = z ↔ u i = z := by
  filter_upwards [h.read i, A.compare (h.var i) (ElementName.const Q hs hz) x] with y hr he
  rwa [hr, ElementName.eval_const, h.label, A.label_const] at he

/-- If the monomial has only old labels, each represented one is eventually fixed. -/
theorem substitute_fixed (hs : S ∈ M.carrier) {b : Finset ZFSet.{u}} (hb : ∀ z ∈ b, z ∈ S) :
    ∀ᶠ y in germFilter f x, h.substitute y b = b := by
  by_cases e : b ∈ Set.range (Finset.map u)
  · obtain ⟨a, rfl⟩ := e
    have hh := a.finite_toSet.eventually_all.mpr fun i hi ↦
      h.compare_constant hs (hb _ (Finset.mem_map.mpr ⟨i, hi, rfl⟩)) i
    filter_upwards [hh] with y hy
    classical
    rw [h.substitute_map, Finset.map_eq_image, Finset.map_eq_image, imageVar, Finset.image_image]
    exact Finset.image_congr fun i hi ↦ (hy _ hi).mpr rfl
  exact .of_forall fun y ↦ h.substitute_other y e

include h in
/-- A represented monomial eventually misses any other fixed monomial. -/
theorem avoids (hs : S ∈ M.carrier) {a : Finset ℕ} {b : Finset ZFSet.{u}}
    (hne : a.map u ≠ b) :
    ∀ᶠ y in germFilter f x, (imageVar σ y a).map (v y) ≠ b := by
  have hh := a.finite_toSet.eventually_all.mpr fun i _ ↦
    b.finite_toSet.eventually_all.mpr fun z _ ↦
      show ∀ᶠ y in germFilter f x, v y (σ y i) = z → u i = z from by
        by_cases hz : z ∈ S
        · exact (h.compare_constant hs hz i).mono fun _ he ↦ he.mp
        filter_upwards [h.read i] with y hr
        intro he
        exact (hz ((hr.trans he) ▸ (h.var i).mem y)).elim
  filter_upwards [hh] with y hy
  intro he
  apply hne
  rw [← he]
  classical
  rw [Finset.map_eq_image, Finset.map_eq_image, imageVar, Finset.image_image]
  refine Finset.image_congr fun i hi ↦ hy i hi _ ?_ rfl
  rw [← he]
  exact Finset.mem_map.mpr ⟨_, Finset.mem_image_of_mem _ hi, rfl⟩

/-- Full substitution preserves degrees and separates any two monomials. -/
theorem separates (hs : S ∈ M.carrier) : Separates (germFilter f x) h.substitute := by
  refine ⟨fun a ↦ ?_, fun a b hn ↦ ?_⟩
  · by_cases ha : a ∈ Set.range (Finset.map u)
    · obtain ⟨a, rfl⟩ := ha
      filter_upwards [h.distinct.separates.card a] with y hy
      rwa [h.substitute_map, Finset.card_map, Finset.card_map]
    exact .of_forall fun y ↦ by rw [h.substitute_other y ha]
  by_cases ha : a ∈ Set.range (Finset.map u)
  · obtain ⟨a, rfl⟩ := ha
    by_cases hb : b ∈ Set.range (Finset.map u)
    · obtain ⟨b, rfl⟩ := hb
      filter_upwards [h.distinct.separates.ne a b (fun e ↦ hn (e ▸ rfl))] with y hy
      rw [h.substitute_map, h.substitute_map]
      exact fun e ↦ hy (Finset.map_injective _ e)
    exact (h.avoids hs hn).mono fun y hy ↦ by rwa [h.substitute_map, h.substitute_other y hb]
  by_cases hb : b ∈ Set.range (Finset.map u)
  · obtain ⟨b, rfl⟩ := hb
    filter_upwards [h.avoids hs hn.symm] with y hy
    rw [h.substitute_other y ha, h.substitute_map]
    exact hy.symm
  exact .of_forall fun y ↦ by rwa [h.substitute_other y ha, h.substitute_other y hb]

end TopologyByExample.Forcing.CaptureSmall.Walsh.Representatives
