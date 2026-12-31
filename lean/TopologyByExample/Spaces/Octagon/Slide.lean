/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Boundary

/-!
# Sliding along the annuli of the surface

An end-preserving change of height and an angular translation through
a real lift vanishing at the endpoints produce a map homotopic to the
identity, with both theta graphs fixed during the homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

theorem Bridge.continuous_family {A X Y Z S : Type} [TopologicalSpace A]
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace S]
    [LocallyCompactSpace S] {f : C(A, X)} {g : C(A, Y)} {h : S × Bridge f g → Z}
    (hl : Continuous fun z : S × X ↦ h (z.1, left z.2))
    (hr : Continuous fun z : S × Y ↦ h (z.1, right z.2))
    (ht : Continuous fun z : (S × I) × A ↦ h (z.1.1, line f g z.1.2 z.2)) :
    Continuous h := by
  apply (quotient f g).continuous_lift_prod_right
  apply Homeomorph.prodSumDistrib.symm.isQuotientMap.continuous_iff.mpr
  apply continuous_sum_dom.mpr
  refine ⟨hl, ?_⟩
  apply Homeomorph.prodSumDistrib.symm.isQuotientMap.continuous_iff.mpr
  exact continuous_sum_dom.mpr ⟨hr, ht.comp (Homeomorph.prodAssoc _ _ _).symm.continuous⟩

namespace Surface

/-- Parametrize one annulus in the surface. -/
def ringMap (i : Fin 3) : C(I × Turn, Surface) :=
  (tube attach attach).comp ((ContinuousMap.id I).prodMap (summand (fun _ ↦ Turn) i))

theorem ringMap_apply (i : Fin 3) (t : I) (x : Turn) :
    ringMap i (t, x) = line attach attach t ⟨i, x⟩ := rfl

variable (v : C(I, I)) (a : Fin 3 → C(I, ℝ))

/-- Interpolate between the identity and the changes of height and angle. -/
def translation (s : I) (i : Fin 3) : C(I × Turn, Surface) :=
  ⟨fun z ↦ ringMap i (Icc.convexComb z.1 (v z.1) s, z.2 + wrap (s.val * a i z.1)),
    by unfold Icc.convexComb; fun_prop⟩

variable (v₀ : v 0 = 0) (v₁ : v 1 = 1) (a₀ : ∀ i, a i 0 = 0) (a₁ : ∀ i, a i 1 = 0)

include v₀ v₁ a₀ a₁ in
theorem slide {h : C(Surface, Surface)}
    (hl : ∀ x, h (left x) = left x) (hr : ∀ x, h (right x) = right x)
    (ht : ∀ i t x, h (line attach attach t ⟨i, x⟩) =
      line attach attach (v t) ⟨i, x + wrap (a i t)⟩) :
    (ContinuousMap.id Surface).Homotopic h := by
  have ml (s : I) (i : Fin 3) (x : Turn) :
      translation v a s i (0, x) = first attach attach (gamma i x) := by
    simp [translation, ringMap_apply, v₀, a₀]
    rfl
  have mr (s : I) (i : Fin 3) (x : Turn) :
      translation v a s i (1, x) = last attach attach (gamma i x) := by
    simp [translation, ringMap_apply, v₁, a₁]
    rfl
  let H (s : I) := assemble (first attach attach) (last attach attach)
    (translation v a s) (ml s) (mr s)
  have he (s t : I) (i : Fin 3) (x : Turn) :
      H s (line attach attach t ⟨i, x⟩) =
        ringMap i (Icc.convexComb t (v t) s, x + wrap (s.val * a i t)) :=
    assemble_line _ _ _
  refine ⟨⟨⟨fun z ↦ H z.1 z.2, ?_⟩, ?_, ?_⟩⟩
  · apply Bridge.continuous_family
    · exact (first attach attach).continuous.comp continuous_snd
    · exact (last attach attach).continuous.comp continuous_snd
    apply continuous_prod_sigma
    intro i
    simp only [he]
    unfold Icc.convexComb
    fun_prop
  · rintro (x | x | ⟨t, i, x⟩)
    · rfl
    · rfl
    change H 0 (mid t ⟨i, x⟩) = mid t ⟨i, x⟩
    rw [← line_mid, he]
    simp [ringMap_apply]
  rintro (x | x | ⟨t, i, x⟩)
  · exact (hl x).symm
  · exact (hr x).symm
  change H 1 (mid t ⟨i, x⟩) = h (mid t ⟨i, x⟩)
  rw [← line_mid, he, ht]
  simp [ringMap_apply]

end Surface

end TopologyByExample.CWOctagon
