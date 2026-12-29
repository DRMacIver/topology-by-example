/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Ordinals

/-!
# The compactum of a family of sets

Map each point to its membership indicators in the distinguished
sets. The closure of the image is a compact Hausdorff space.
Each finite pattern cuts out an element of the original algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set

variable {X B H : ZFSet.{0}}

/-- A point as seen by the distinguished sets. -/
def point (H x : ZFSet.{0}) (i : OmegaOne) : Bool := by
  classical
  exact decide (x ∈ apply H (idx i))

@[simp] theorem point_true {x : ZFSet.{0}} {i : OmegaOne} :
    point H x i = true ↔ x ∈ apply H (idx i) := by simp [point]

/-- Close the membership vectors in the Cantor cube. -/
def cube (X H : ZFSet.{0}) : Set (OmegaOne → Bool) :=
  closure (point H '' {x | x ∈ X})

instance (X H : ZFSet.{0}) : CompactSpace (cube X H) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

theorem match_finite (p : cube X H) (s : Set OmegaOne) (hs : s.Finite) :
    ∃ x ∈ X, ∀ i ∈ s, point H x i = p.val i := by
  let U : Set (OmegaOne → Bool) := ⋂ i ∈ s, (fun v ↦ v i) ⁻¹' {p.val i}
  have ho : IsOpen U := hs.isOpen_biInter fun i _ ↦
    (isOpen_discrete _).preimage (continuous_apply i)
  have hp : p.val ∈ U := mem_iInter₂.mpr fun _ _ ↦ rfl
  obtain ⟨_, hu, x, hx, rfl⟩ := mem_closure_iff.mp p.property U ho hp
  exact ⟨x, hx, mem_iInter₂.mp hu⟩

namespace Algebra

theorem inter (h : Algebra ambient X B H) {b c : ZFSet.{0}} (hb : b ∈ B) (hc : c ∈ B) :
    b ∩ c ∈ B := by
  have he : b ∩ c = b \ (b \ c) := ZFSet.ext fun x ↦ by
    simp only [ZFSet.mem_inter, ZFSet.mem_sdiff]
    tauto
  exact he.symm ▸ h.diff _ hb _ (h.diff _ hb _ hc)

/-- Add the condition at one coordinate to an earlier label. -/
private theorem one (h : Algebra ambient X B H) {b : ZFSet.{0}} (hb : b ∈ B)
    (i : OmegaOne) (v : Bool) :
    ∃ c ∈ B, ∀ x, x ∈ c ↔ x ∈ b ∧ point H x i = v := by
  have hc := apply_mem_codomain h.func (ords.mem i)
  cases v with
  | true => exact ⟨_, h.inter hb hc, fun x ↦ by rw [ZFSet.mem_inter, point_true]⟩
  | false =>
    exact ⟨_, h.diff _ hb _ hc, fun x ↦ by
      rw [ZFSet.mem_sdiff, ← point_true (i := i), Bool.not_eq_true]⟩

theorem label (h : Algebra ambient X B H) (p : OmegaOne → Bool) (s : Finset OmegaOne) :
    ∃ b ∈ B, ∀ x, x ∈ b ↔ x ∈ X ∧ ∀ i ∈ s, point H x i = p i := by
  induction s using Finset.induction_on with
  | empty => exact ⟨_, h.top, fun x ↦ by simp⟩
  | @insert i s _ ih =>
    obtain ⟨b, hb, he⟩ := ih
    obtain ⟨c, hc, hh⟩ := h.one hb i (p i)
    exact ⟨_, hc, fun x ↦ by
      rw [hh, he, Finset.forall_mem_insert]
      tauto⟩

end Algebra

end TopologyByExample.Forcing.LabelCovers
