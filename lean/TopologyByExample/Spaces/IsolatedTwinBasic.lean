/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchProfile
public import TopologyByExample.Spaces.TwinPatchRequests

/-!
# Keeping an isolated pair above selected codes

Retain all lower points and only the upper points over specified
codes where both points have singleton patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Topology TwinPatches Cardinal

/-- A system with a chosen set of codes carrying isolated pairs. -/
structure Data where
  /-- The original system of paired Cantor patches. -/
  system : System
  /-- The codes above which to retain both points. -/
  extra : Set Code
  free : ∀ a ∈ extra, ∀ b, system.patch (a, b) = {(a, b)}

namespace Data

variable (D : Data)

/-- The lower sheet together with the chosen isolated upper points. -/
def region : Set D.system.Space := {x | x.val.2 = false ∨ D.system.code x ∈ D.extra}

/-- The subspace with the induced topology. -/
abbrev Space := ↥D.region

/-- Projection onto Cantor space. -/
def code (x : D.Space) := D.system.code x.val

theorem continuous_code : Continuous D.code := D.system.continuous_code.comp continuous_subtypeVal

/-- Every code has a lower point. -/
def lower (a : Code) : D.Space := ⟨D.system.point (a, false), Or.inl rfl⟩

/-- The second point at a chosen code. -/
def upper (a : D.extra) : D.Space := ⟨D.system.point (a.val, true), Or.inr a.property⟩

theorem lower_injective : Function.Injective D.lower :=
  Function.LeftInverse.injective (show Function.LeftInverse D.code D.lower from fun _ ↦ rfl)

theorem upper_injective : Function.Injective D.upper :=
  fun _ _ h ↦ Subtype.ext (congrArg D.code h)

theorem different (a : D.extra) : D.lower a.val ≠ D.upper a :=
  fun h ↦ Bool.false_ne_true (congrArg (fun x : D.Space ↦ x.val.val.2) h)

theorem unique {x y : D.Space} (h : D.code x = D.code y) (he : D.code x ∉ D.extra) :
    x = y := by
  have hx := x.property.resolve_right he
  have hy := y.property.resolve_right (show D.code y ∉ D.extra from h ▸ he)
  exact Subtype.ext (System.Space.ext (Prod.ext h (hx.trans hy.symm)))

theorem isolated (x : D.Space) (hx : D.code x ∈ D.extra) : IsOpen ({x} : Set D.Space) := by
  have hh : IsOpen ({x.val} : Set D.system.Space) := by
    have ho := D.system.open_sheet x.val.val
    have he : D.system.patch x.val.val = {x.val.val} := D.free _ hx _
    rw [System.sheet, he, image_singleton] at ho
    exact ho
  have he : Subtype.val ⁻¹' {x.val} = ({x} : Set D.Space) := by
    ext y
    exact Subtype.val_injective.eq_iff
  rw [← he]
  exact hh.preimage continuous_subtypeVal

theorem countable_preimage {B : Set Code} (h : B.Countable) : (D.code ⁻¹' B).Countable :=
  (D.system.small_preimage h).preimage Subtype.val_injective

theorem size : #D.Space = 𝔠 := by
  refine le_antisymm ((mk_subtype_le _).trans_eq D.system.cardinality)
    (code_size.symm.trans_le (mk_le_of_injective D.lower_injective))

theorem uncountable : ¬D.region.Countable :=
  fun h ↦ aleph0_lt_continuum.not_ge (D.size.symm.trans_le h.le_aleph0)

end Data

end TopologyByExample.IsolatedTwins
