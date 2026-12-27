/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Plane

/-!
# Local motions on a surface

We identify motions within a chart with their extensions to the surface
and state the control properties required of identity neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Extending a motion through an open chart

A motion supported in the bounded canvas extends by the identity
across the complement of any plane chart in a Hausdorff space.
-/

section

variable {X : Type*} [TopologicalSpace X]

/-- A plane chart parametrized by the whole plane. -/
structure Chart (X : Type*) [TopologicalSpace X] where
  /-- Parametrization. -/
  toFun : Plane → X
  /-- Open embedding into the space. -/
  embedding : IsOpenEmbedding toFun

instance : CoeFun (Chart X) fun _ ↦ Plane → X := ⟨Chart.toFun⟩

/-- A surface with plane charts and no boundary. -/
def Surface (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ U ∈ 𝓝 x, ∃ j : Chart X, j 0 = x ∧ range j ⊆ U

/-- The global motion agrees with the plane motion in the chart and
is the identity elsewhere. -/
structure Extends (j : Chart X) (f : Motion) (g : X ≃ₜ X) : Prop where
  /-- No motion outside the chart. -/
  support : Supported g (range j)
  /-- Agreement on chart points. -/
  apply : ∀ p, g (j p) = j (f p)

namespace Extends

variable {j : Chart X} {f F : Motion} {g G : X ≃ₜ X}

theorem supported (he : Extends j f g) {U : Set Plane} (hf : Supported f U) :
    Supported g (j '' U) := by
  intro x hx
  by_cases h : x ∈ range j
  · obtain ⟨p, rfl⟩ := h
    rw [he.apply, hf _ (fun hp ↦ hx (mem_image_of_mem _ hp))]
  exact he.support _ h

theorem mul (h : Extends j f g) (k : Extends j F G) : Extends j (f * F) (g * G) := by
  refine ⟨h.support.mul k.support, fun p ↦ ?_⟩
  rw [Homeomorph.mul_apply, k.apply, h.apply, Homeomorph.mul_apply]

theorem inv (h : Extends j f g) : Extends j f⁻¹ g⁻¹ := by
  refine ⟨h.support.inv, fun p ↦ ?_⟩
  apply g.injective
  rw [Homeomorph.inv_apply, g.apply_symm_apply, h.apply, Homeomorph.inv_apply, f.apply_symm_apply]

end Extends

namespace Chart

variable (j : Chart X) {f : Motion}

private def paste (f : Motion) : X → X := Function.extend j (j ∘ f) id

private theorem paste_in (f : Motion) (p : Plane) : j.paste f (j p) = j (f p) :=
  j.embedding.injective.extend_apply _ _ _

private theorem paste_out (f : Motion) {x : X} (h : x ∉ range j) : j.paste f x = x :=
  Function.extend_apply' _ _ _ h

private theorem paste_left (f : Motion) : Function.LeftInverse (j.paste f.symm) (j.paste f) := by
  intro x
  by_cases h : x ∈ range j
  · obtain ⟨p, rfl⟩ := h
    rw [paste_in, paste_in, f.symm_apply_apply]
  rw [j.paste_out _ h, j.paste_out _ h]

private theorem paste_cont [T2Space X] (hf : Supported f canvas) : Continuous (j.paste f) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases h : x ∈ range j
  · obtain ⟨p, rfl⟩ := h
    apply j.embedding.continuousAt_iff.mp
    rw [show j.paste f ∘ j = j ∘ f from funext (j.paste_in f)]
    exact (j.embedding.continuous.comp f.continuous).continuousAt
  let K := Icc (-4 : ℝ) 4 ×ˢ Icc (-4 : ℝ) 4
  have hK : IsCompact K := isCompact_Icc.prod isCompact_Icc
  have h' : x ∉ j '' K := fun e ↦ h (image_subset_range _ _ e)
  apply continuousAt_id.congr
  filter_upwards [(hK.image j.embedding.continuous).isClosed.isOpen_compl.mem_nhds h'] with y hy
  by_cases he : y ∈ range j
  · obtain ⟨p, rfl⟩ := he
    have hp : p ∉ canvas := fun hp ↦ hy (mem_image_of_mem _ ⟨Ioo_subset_Icc_self hp.1,
      Ioo_subset_Icc_self hp.2⟩)
    rw [paste_in, hf _ hp]
    rfl
  exact (j.paste_out _ he).symm

theorem extend [T2Space X] (hf : Supported f canvas) :
    ∃ g : X ≃ₜ X, Extends j f g :=
  ⟨{ toFun := j.paste f
     invFun := j.paste f.symm
     left_inv := j.paste_left f
     right_inv := j.paste_left f.symm
     continuous_toFun := j.paste_cont hf
     continuous_invFun := j.paste_cont hf.symm },
    fun _ hx ↦ j.paste_out _ hx, j.paste_in _⟩

end Chart

end

/-!
## Controlling plane motions in a group topology

Only a few properties of identity neighbourhoods will be needed.
The sets at this stage are families of plane motions. Later they will
be obtained by extending those motions to a surface.
-/

section

/-- A neighbourhood controls a set and some open neighbourhood of it. -/
def Calm (V : Set Motion) (K : Set Plane) : Prop :=
  ∃ O : Set Plane, IsOpen O ∧ K ⊆ O ∧ Controls V O

/-- Inversion preserves the smaller set and triple products land in
the larger one. -/
structure Third (U V : Set Motion) : Prop where
  /-- Membership is preserved by inversion. -/
  inv : ∀ {f}, f ∈ U → f⁻¹ ∈ U
  /-- Products of three factors. -/
  mul : ∀ {f g h}, f ∈ U → g ∈ U → h ∈ U → f * g * h ∈ V

/-- A product of exactly n motions in U. -/
inductive Steps (U : Set Motion) : ℕ → Motion → Prop
  | nil : Steps U 0 1
  | cons {n : ℕ} {f g : Motion} (hf : f ∈ U) (hg : Steps U n g) : Steps U (n + 1) (f * g)

/-- The needed properties of an identity neighbourhood basis. -/
structure Scale (B : Set (Set Motion)) : Prop where
  /-- Shrinking controls multiplication and inversion. -/
  shrink : ∀ {V}, V ∈ B → ∃ U ∈ B, Third U V
  /-- Conjugation by a fixed canvas motion. -/
  conjugate : ∀ {V}, V ∈ B → ∀ f, Supported f canvas →
    ∃ U ∈ B, ∀ g ∈ U, f * g * f⁻¹ ∈ V
  /-- Uniformly small motions within the canvas. -/
  tiny : ∀ {V}, V ∈ B → ∃ ε : ℝ, 0 < ε ∧
    ∀ f, Supported f canvas → Short f ε → f ∈ V

variable {V U : Set Motion} {B : Set (Set Motion)}

theorem Third.conj (h : Third U V) {f g : Motion} (hf : f ∈ U) (hg : g ∈ U) :
    f * g * f⁻¹ ∈ V := h.mul hf hg (h.inv hf)

theorem Third.undo (h : Third U V) {f g : Motion} (hf : f ∈ U) (hg : f * g * f⁻¹ ∈ U) :
    g ∈ V := by
  simpa [mul_assoc] using h.mul (h.inv hf) hg hf

theorem Third.translate (h : Third U V) {f : Motion} {K : Set Plane} (hf : f ∈ U)
    (hK : Controls U K) : Controls V (f '' K) := by
  intro g hg
  have ht := hg.conj_inv f
  rw [Set.preimage_image_eq _ f.injective] at ht
  have he := h.conj hf (hK _ ht)
  simpa [mul_assoc] using he

theorem Scale.one (h : Scale B) (hV : V ∈ B) : 1 ∈ V := by
  obtain ⟨_, he, hh⟩ := h.tiny hV
  exact hh _ (supported_one _) (short_one he)

theorem Third.two (h : Third U V) (h1 : 1 ∈ U) {f g : Motion} (hf : f ∈ U) (hg : g ∈ U) :
    f * g ∈ V := by simpa using h.mul hf hg h1

theorem Scale.steps (h : Scale B) (hV : V ∈ B) (n : ℕ) :
    ∃ U ∈ B, U ⊆ V ∧ ∀ g, Steps U n g → g ∈ V := by
  induction n generalizing V with
  | zero =>
    refine ⟨V, hV, Subset.rfl, ?_⟩
    rintro _ ⟨⟩
    exact h.one hV
  | succ n ih =>
    obtain ⟨W, hW, hw⟩ := h.shrink hV
    obtain ⟨U, hU, he, hu⟩ := ih hW
    have h₁ := h.one hW
    refine ⟨U, hU, fun _ hf ↦ ?_, ?_⟩
    · simpa using hw.mul (he hf) h₁ h₁
    intro g hg
    cases hg with
    | cons hf ht => exact hw.two h₁ (he hf) (hu _ ht)

/-- Every required degree of control is available on an open set
containing a horizontal crossing in an arbitrarily thin band. -/
def Through (B : Set (Set Motion)) : Prop :=
  ∀ V ∈ B, ∀ η : ℝ, 0 < η → ∃ O : Set Plane, IsOpen O ∧ Controls V O ∧
    ∃ a b : ℝ, a ≤ b ∧ ∃ γ : ℝ → Plane, ContinuousOn γ (Icc a b) ∧
      (γ a).1 ≤ 1 / 4 ∧ 3 / 4 ≤ (γ b).1 ∧
      (∀ z ∈ Icc a b, (γ z).2 ∈ Ioo (-η) η) ∧ MapsTo γ (Icc a b) O

end

end
end TopologyByExample.SurfaceMinimal
