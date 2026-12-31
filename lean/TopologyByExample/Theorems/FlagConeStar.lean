/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlagCone
public import TopologyByExample.Slices.FiniteT0.BundlePart03
import Mathlib.Tactic.FieldSimp

/-!
# The open star of a vertex in an order complex

Divide each coordinate by the positive weight of the chosen vertex.
Deleting its own coordinate gives the full cone on its link. Conversely
restore that coordinate with weight one and divide by the total.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FlagCone

open McCord

variable {α : Type*} [PartialOrder α]

/-- A vertex of the link. -/
@[expose] def neighbor (p a : α) := a ≠ p ∧ (a ≤ p ∨ p ≤ a)

/-- The compatibility relation in the link of a vertex. -/
@[expose] def link (p a b : α) := neighbor p a ∧ neighbor p b ∧ (a ≤ b ∨ b ≤ a)

theorem link_symm (p : α) : ∀ ⦃a b⦄, link p a b → link p b a :=
  fun _ _ h ↦ ⟨h.2.1, h.1, h.2.2.symm⟩

variable [Fintype α]

/-- The open star of the chosen vertex in the realization of a finite partial order. -/
abbrev star (p : α) := {w : Realization α // 0 < w.weight p}

variable (p : α) [DecidableEq α]

private def ratio (w : star p) (a : α) : ℝ :=
  if a = p then 0 else w.val.weight a / w.val.weight p

private theorem ratio_pos (w : star p) (a : α) (h : 0 < ratio p w a) :
    a ≠ p ∧ 0 < w.val.weight a := by
  unfold ratio at h
  split at h
  · exact (lt_irrefl _ h).elim
  · exact ⟨by assumption, (div_pos_iff_of_pos_right w.property).mp h⟩

private def toCone (w : star p) : Cone (link p) := by
  refine ⟨ratio p w, fun a ↦ ?_, fun a b ha hb ↦ ?_⟩
  · unfold ratio
    split
    · exact le_rfl
    · exact div_nonneg (w.val.weight_nonneg _) w.property.le
  obtain ⟨han, hap⟩ := ratio_pos p w a ha
  obtain ⟨hbn, hbp⟩ := ratio_pos p w b hb
  exact ⟨⟨han, w.val.weight_comparable hap w.property⟩,
    ⟨hbn, w.val.weight_comparable hbp w.property⟩, w.val.weight_comparable hap hbp⟩

private def restore (w : Cone (link p)) (a : α) : ℝ :=
  if a = p then 1 else w.val a

omit [Fintype α] in
private theorem restore_nn (w : Cone (link p)) (a : α) : 0 ≤ restore p w a := by
  unfold restore
  split
  · exact zero_le_one
  · exact w.property.1 _

private theorem total_pos (w : Cone (link p)) : 0 < ∑ a, restore p w a := by
  exact Finset.sum_pos' (fun a _ ↦ restore_nn p w a)
    ⟨p, Finset.mem_univ _, by simp [restore]⟩

omit [Fintype α] in
private theorem restore_comp (w : Cone (link p)) (a b : α)
    (ha : 0 < restore p w a) (hb : 0 < restore p w b) : a ≤ b ∨ b ≤ a := by
  by_cases hpa : a = p
  · subst a
    by_cases hpb : b = p
    · exact Or.inl hpb.ge
    simp only [restore, ite_eq_right hpb] at hb
    exact (w.property.2 hb hb).1.2.symm
  simp only [restore, ite_eq_right hpa] at ha
  by_cases hpb : b = p
  · subst b
    exact (w.property.2 ha ha).1.2
  simp only [restore, ite_eq_right hpb] at hb
  exact (w.property.2 ha hb).2.2

private def fromCone (w : Cone (link p)) : star p := by
  have h := total_pos p w
  refine ⟨⟨fun a ↦ restore p w a / ∑ b, restore p w b,
    fun a ↦ div_nonneg (restore_nn p w a) h.le, ?_, ?_⟩, ?_⟩
  · rw [← Finset.sum_div, div_self h.ne']
  · exact fun a b ha hb ↦ restore_comp p w a b
      ((div_pos_iff_of_pos_right h).mp ha) ((div_pos_iff_of_pos_right h).mp hb)
  · exact div_pos (by simp [restore]) h

private theorem ratio_restore (w : star p) (a : α) :
    restore p (toCone p w) a = w.val.weight a / w.val.weight p := by
  by_cases ha : a = p
  · subst a
    simp [restore, w.property.ne']
  · simp [restore, toCone, ratio, ha]

private theorem from_to (w : star p) : fromCone p (toCone p w) = w := by
  refine Subtype.ext (Subtype.ext (funext fun a ↦ ?_))
  change (restore p (toCone p w) a / ∑ b, restore p (toCone p w) b) = w.val.weight a
  simp only [ratio_restore, ← Finset.sum_div, w.val.sum_weight]
  field_simp [w.property.ne']

private theorem to_from (w : Cone (link p)) : toCone p (fromCone p w) = w := by
  refine Subtype.ext (funext fun a ↦ ?_)
  change ratio p (fromCone p w) a = w.val a
  by_cases ha : a = p
  · subst a
    simp [ratio, weight_zero w (fun h ↦ h.1.1 rfl)]
  simp only [ratio, ite_eq_right ha, fromCone, Realization.weight]
  have h := total_pos p w
  rw [div_div_div_cancel_right₀ h.ne']
  simp [restore, ha]

omit [Fintype α] in
private theorem cont_restore (a : α) : Continuous (fun w ↦ restore p w a) := by
  unfold restore
  split
  · exact continuous_const
  · exact continuous_weight a

/-- An open star is the cone on the comparability graph of its link. -/
def starHomeomorph : star p ≃ₜ Cone (link p) where
  toFun := toCone p
  invFun := fromCone p
  left_inv := from_to p
  right_inv := to_from p
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun a ↦ ?_) _
    change Continuous (fun w ↦ ratio p w a)
    unfold ratio
    split
    · exact continuous_const
    exact ((Realization.continuous_weight a).comp continuous_subtypeVal).div
      ((Realization.continuous_weight p).comp continuous_subtypeVal)
      (fun w : star p ↦ w.property.ne')
  continuous_invFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun a ↦ ?_) _) _
    exact (cont_restore p a).div (continuous_finsetSum _ fun b _ ↦ cont_restore p b)
      (fun w ↦ (total_pos p w).ne')

end TopologyByExample.FlagCone
