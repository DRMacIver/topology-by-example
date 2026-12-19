/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScatteredQuotientExtension
import Mathlib.Tactic.TypeStar

/-!
# Perfect normality of the scattered attachment

A continuous function defining a closed set by its zeros can be given two
compatible constant values on a disjoint pair of closed sets. This allows
a function on the original space to be extended over every attached copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

section Values

variable {X : Type*} [TopologicalSpace X] [PerfectlyNormalSpace X] {A B F : Set X}

private theorem constant_on_closed_with_zeros (ha : IsClosed A) (hf : IsClosed F)
    {c : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (h : ∀ x ∈ A, x ∈ F → c = 0) :
    ∃ f : C(X, ℝ), (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x ∈ A, f x = c) ∧ (∀ x ∈ F, f x = 0) := by
  by_cases h0 : c = 0
  · exact ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ ↦ h0.symm, fun _ _ ↦ rfl⟩
  have hd : Disjoint F A := disjoint_left.mpr fun x hx ha ↦ h0 (h x ha hx)
  obtain ⟨g, hF, hA, hg⟩ := exists_continuous_zero_one_of_isClosed hf ha hd
  refine ⟨⟨fun x ↦ c * g x, continuous_const.mul g.continuous⟩,
    fun x ↦ ⟨mul_nonneg hc.1 (hg x).1, (mul_le_of_le_one_right hc.1 (hg x).2).trans hc.2⟩, ?_, ?_⟩
  · intro x hx
    change c * g x = c
    rw [show g x = 1 from hA hx, mul_one]
  · intro x hx
    change c * g x = 0
    rw [show g x = 0 from hF hx, mul_zero]

/-- A zero set can be prescribed together with compatible constant values on
two disjoint closed sets in a perfectly normal space. -/
public theorem exists_zero_set_with_two_values (hf : IsClosed F) (ha : IsClosed A)
    (hb : IsClosed B) (hd : Disjoint A B) {a b : ℝ} (ha' : a ∈ Icc (0 : ℝ) 1)
    (hb' : b ∈ Icc (0 : ℝ) 1) (h₁ : ∀ x ∈ A, x ∈ F ↔ a = 0)
    (h₂ : ∀ x ∈ B, x ∈ F ↔ b = 0) :
    ∃ f : C(X, ℝ), (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x, x ∈ F ↔ f x = 0) ∧
      (∀ x ∈ A, f x = a) ∧ (∀ x ∈ B, f x = b) := by
  obtain ⟨u, hu, hu'⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace X) _ (hf.union (ha.union hb))
  have hz (x : X) : x ∈ F ∪ (A ∪ B) ↔ u x = 0 := Set.ext_iff.mp hu x
  obtain ⟨v, hv, hvA, hvF⟩ := constant_on_closed_with_zeros ha (hf.union hb) ha'
    (fun x hx h ↦ (h₁ x hx).mp (h.resolve_right (disjoint_left.mp hd hx)))
  obtain ⟨w, hw, hwB, hwF⟩ := constant_on_closed_with_zeros hb (hf.union ha) hb'
    (fun x hx h ↦ (h₂ x hx).mp (h.resolve_right (disjoint_right.mp hd hx)))
  let f : C(X, ℝ) :=
    ⟨fun x ↦ max (u x) (max (v x) (w x)), u.continuous.max (v.continuous.max w.continuous)⟩
  have fa (x : X) (hx : x ∈ A) : f x = a := by
    change max (u x) (max (v x) (w x)) = a
    rw [(hz x).mp (.inr (.inl hx)), hvA _ hx, hwF _ (.inr hx),
      max_eq_left ha'.1, max_eq_right ha'.1]
  have fb (x : X) (hx : x ∈ B) : f x = b := by
    change max (u x) (max (v x) (w x)) = b
    rw [(hz x).mp (.inr (.inr hx)), hvF _ (.inr hx), hwB _ hx,
      max_eq_right hb'.1, max_eq_right hb'.1]
  refine ⟨f, fun x ↦ ⟨(hu' x).1.trans (le_max_left _ _),
    max_le (hu' x).2 (max_le (hv x).2 (hw x).2)⟩, fun x ↦ ⟨?_, ?_⟩, fa, fb⟩
  · intro hx
    change max (u x) (max (v x) (w x)) = 0
    rw [(hz x).mp (.inl hx), hvF _ (.inl hx), hwF _ (.inl hx), max_self, max_self]
  · intro he
    have hle : u x ≤ f x := le_max_left _ _
    rcases (hz x).mpr (le_antisymm (hle.trans_eq he) (hu' x).1) with h | h | h
    · exact h
    · exact (h₁ x h).mpr ((fa x h).symm.trans he)
    · exact (h₂ x h).mpr ((fb x h).symm.trans he)

end Values

namespace Scatter.Extension

variable {S : Type*} [TopologicalSpace S]

/-- The attachment preserves perfect normality regardless of the size of the core. -/
public theorem perfectlyNormalSpace [PerfectlyNormalSpace S] :
    PerfectlyNormalSpace (Extension S) := by
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mpr fun F hf ↦ ?_
  obtain ⟨hc, ha⟩ := isClosed_iff.mp hf
  obtain ⟨u, hu, hu'⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace S) _ hc
  have hz (x : S) : core x ∈ F ↔ u x = 0 := Set.ext_iff.mp hu x
  choose f hr he h0 h1 using fun a b : S ↦ exists_zero_set_with_two_values (ha a b)
    (isClosed_fibre 0) (isClosed_fibre 1) disjoint_fibres (hu' a) (hu' b)
    (fun z h ↦ by rw [mem_preimage, attach_left _ _ h, hz])
    (fun z h ↦ by rw [mem_preimage, attach_right _ _ h, hz])
  let g : Extension S → ℝ
    | core x => u x
    | side a b z => f a b z.val
  have hg (a b : S) (z : Space) : g (attach a b z) = f a b z := by
    by_cases h : z ∈ fibre 0 ∪ fibre 1
    · rcases h with h | h
      · rw [attach_left _ _ h, h0 _ _ _ h]
      · rw [attach_right _ _ h, h1 _ _ _ h]
    · rw [attach_side _ _ h]
  have hgc : Continuous g := by
    refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr
      ⟨show IsOpen (u ⁻¹' U) from ho.preimage u.continuous, fun a b ↦ ?_⟩
    rw [← preimage_comp, show g ∘ attach a b = f a b from funext (hg a b)]
    exact ho.preimage (f a b).continuous
  refine ⟨⟨g, hgc⟩, ?_, ?_⟩
  · ext y
    change y ∈ F ↔ g y = 0
    cases y with
    | core x => exact hz x
    | side a b z =>
      rw [← attach_side a b z.property, hg]
      exact he a b z.val
  · intro y
    cases y with
    | core x => exact hu' x
    | side a b z => exact hr a b z.val

end Scatter.Extension
end TopologyByExample
