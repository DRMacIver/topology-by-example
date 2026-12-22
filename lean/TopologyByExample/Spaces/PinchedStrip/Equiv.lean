/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Base
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.LongCircleRecognition
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Homotopy type of the pinched strip

Collapse the extra interval to its image, then scale the height to zero.
The resulting long circle is weakly contractible and its semilocal
obstruction survives both attachments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.PinchedStrip

open Set Topology ContinuousMap Space
open scoped unitInterval

/-- The extra interval collapses by pointwise specialization. -/
private def projectEquiv : HomotopyEquiv Space Core := by
  let f : C(Space, Core) := ⟨proj, continuous_proj⟩
  let g : C(Core, Space) := ⟨base, continuous_base⟩
  have he : f.comp g = ContinuousMap.id _ := ContinuousMap.ext proj_base
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id Space) (g := g.comp f) specializes_proj).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

private theorem section_map :
    ∃ i : C(OnePoint OpenLongRay, Core), ∀ x, i (r x) = q (x, 0) := by
  obtain ⟨s, hs⟩ := quotient_r.surjective.hasRightInverse
  let i := fun y ↦ q (s y, 0)
  have he (x) : i (r x) = q (x, 0) := by
    obtain h | h := (r_eq _ _).mp (hs (r x))
    · exact congrArg (fun a ↦ q (a, 0)) h
    · exact (q_eq _ _).mpr (.inr ⟨rfl, rfl, h⟩)
  refine ⟨⟨i, quotient_r.continuous_iff.mpr ?_⟩, he⟩
  rw [show i ∘ r = fun x ↦ q (x, 0) from funext he]
  exact continuous_q.comp (continuous_id.prodMk continuous_const)

private theorem scale_map :
    ∃ H : C(I × Core, Core), ∀ t (x : Strip), H (t, q x) = q (x.1, t * x.2) := by
  obtain ⟨s, hs⟩ := quotient_q.surjective.hasRightInverse
  let H := fun p : I × Core ↦ q ((s p.2).1, p.1 * (s p.2).2)
  have he (t) (x : Strip) : H (t, q x) = q (x.1, t * x.2) := by
    change q ((s (q x)).1, t * (s (q x)).2) = _
    obtain h | ⟨hy, hx, h⟩ := (q_eq _ _).mp (hs (q x))
    · rw [h]
    · rw [hy, hx, mul_zero]
      exact (q_eq _ _).mpr (.inr ⟨rfl, rfl, h⟩)
  let j : I × Strip → I × Core := fun p ↦ (p.1, q p.2)
  have hj : Continuous j := continuous_fst.prodMk (continuous_q.comp continuous_snd)
  have hq : IsQuotientMap j := hj.isClosedMap.isQuotientMap hj (by
    rintro ⟨t, y⟩
    obtain ⟨x, rfl⟩ := quotient_q.surjective y
    exact ⟨(t, x), rfl⟩)
  refine ⟨⟨H, hq.continuous_iff.mpr ?_⟩, he⟩
  rw [show H ∘ j = fun p ↦ q (p.2.1, p.1 * p.2.2) from funext fun _ ↦ he _ _]
  exact continuous_q.comp (continuous_snd.fst.prodMk (continuous_fst.mul continuous_snd.snd))

/-- The enlarged pinched strip has the homotopy type of the long circle. -/
theorem equiv : Nonempty (HomotopyEquiv Space (OnePoint OpenLongRay)) := by
  obtain ⟨i, hi⟩ := section_map
  obtain ⟨H, hh⟩ := scale_map
  let f : C(Core, OnePoint OpenLongRay) :=
    ⟨fun y ↦ y.val.1, continuous_subtypeVal.fst⟩
  refine ⟨projectEquiv.trans ⟨f, i, ⟨⟨H, ?_, ?_⟩⟩, ?_⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := quotient_q.surjective y
    change H (0, q x) = i (r x.1)
    rw [hh, zero_mul, hi]
  · intro y
    obtain ⟨x, rfl⟩ := quotient_q.surjective y
    change H (1, q x) = q x
    rw [hh, one_mul]
  · have he : f.comp i = ContinuousMap.id _ := by
      ext x
      obtain ⟨z, rfl⟩ := quotient_r.surjective x
      change f (i (r z)) = r z
      rw [hi]
      rfl
    rw [he]

/-- Each map from a sphere contracts after collapsing the two attachments. -/
theorem weakContractible : LocalHomotopy.WeakContractible Space := by
  obtain ⟨a⟩ := equiv
  refine ⟨⟨tip 0⟩, fun n f ↦ ?_⟩
  obtain ⟨y, hy⟩ := (LongCircle.weakContractible.2 n (a.toFun.comp f)).comp_right a.invFun
  exact ⟨y, (a.left_inv.symm.comp (.refl f)).trans hy⟩

/-- Semilocal contractibility would descend to the long circle. -/
theorem not_semiContractible : ¬LocalHomotopy.SemiContractible Space := by
  intro h
  obtain ⟨a⟩ := equiv
  apply LongCircle.not_semiContractible
  intro x
  obtain ⟨U, hu, hn⟩ := h (a.invFun x)
  let V := a.invFun ⁻¹' U
  refine ⟨V, a.invFun.continuous.continuousAt hu, ?_⟩
  let f : C(V, U) := ⟨fun v ↦ ⟨a.invFun v, v.prop⟩,
    (a.invFun.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨y, hy⟩ := (hn.comp_left f).comp_right a.toFun
  let i : C(V, OnePoint OpenLongRay) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ⟨y, (a.right_inv.symm.comp (.refl i)).trans hy⟩

end TopologyByExample.PinchedStrip
