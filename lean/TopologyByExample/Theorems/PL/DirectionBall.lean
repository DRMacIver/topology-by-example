/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.ConeExtension
public import TopologyByExample.Theorems.PL.DirectionMaps

/-!
# A disk in barycentric coordinates

The truncated cone on an order complex is conical on its unit section.
Whenever a second complex is conical on this same subcomplex, it can
therefore be straightened to the truncated cone relative to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.PL.Directions

open scoped unitInterval

variable {P : Type*} [PartialOrder P] [Fintype P] {s t : Set P}

/-- The part of a cone of mass at most one. -/
def ball (s : Set P) : Set (Directions s) := {x | x.mass ≤ 1}

/-- The unit section inside the truncated cone. -/
def rim (s : Set P) : Set (ball s) := {x | x.val.mass = 1}

/-- Identify the unit section with the corresponding subspace of the ball. -/
def rimHomeomorph (s : Set P) : level s ≃ₜ rim s where
  toFun x := ⟨⟨x.val, (level_mass x).le⟩, x.property⟩
  invFun y := ⟨y.val.val, y.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _

theorem isCone_rim (s : Set P) : IsCone (rim s) := by
  let c : ball s := ⟨0, show (0 : Directions s).mass ≤ 1 by simp⟩
  let v (p : I × rim s) := p.2.val.val.scale p.1.val p.1.property.1
  have hm (p : I × rim s) : (v p).mass = p.1.val := by
    dsimp only [v]
    rw [mass_scale, show p.2.val.val.mass = 1 from p.2.property, mul_one]
  let h (p : I × rim s) : ball s := ⟨v p, (hm p).trans_le p.1.property.2⟩
  have hc : Continuous h := by
    refine Continuous.subtype_mk (continuous_scale
      (continuous_subtypeVal.comp continuous_fst)
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)) _) _
  refine ⟨c, h, hc, fun x ↦ Subtype.ext (scale_zero _), fun x ↦ Subtype.ext (scale_one _),
    fun a x ha he ↦ ?_, fun a b x y ha _ he ↦ ?_, fun z ↦ ?_⟩
  · have h' : v (a, x) = 0 := congrArg Subtype.val he
    exact unitInterval.coe_ne_zero.mpr ha ((hm _).symm.trans (mass_eq_zero.mpr h'))
  · have he' : v (a, x) = v (b, y) := congrArg Subtype.val he
    have hab : a = b := Subtype.ext
      ((hm _).symm.trans ((congrArg mass he').trans (hm _)))
    subst b
    refine ⟨rfl, Subtype.ext (Subtype.ext (ext fun i ↦ ?_))⟩
    exact mul_left_cancel₀ (unitInterval.coe_ne_zero.mpr ha) (congrArg (fun w ↦ wt w i) he')
  · rcases z.val.mass_nonneg.eq_or_lt with hz | hz
    · exact Or.inl (Subtype.ext (mass_eq_zero.mp hz.symm))
    · exact Or.inr ⟨⟨z.val.mass, hz.le, z.property⟩, rimHomeomorph s (z.val.project hz),
        Subtype.ext (z.val.scale_project hz)⟩

/-- A conical filling has coordinates in a truncated cone which agree
with the ambient coordinates throughout the base. -/
theorem disk_extension (ht : t ⊆ s) (hc : IsCone (part s t)) :
    ∃ e : level s ≃ₜ ball t, ∀ x ∈ part s t, ∀ i, (e x).val.wt i = x.val.wt i := by
  obtain ⟨e, he⟩ := hc.extend (isCone_rim t) ((partHomeomorph ht).trans (rimHomeomorph t))
  refine ⟨e, fun x hx i ↦ ?_⟩
  rw [he ⟨x, hx⟩]
  rfl

end TopologyByExample.PL.Directions
