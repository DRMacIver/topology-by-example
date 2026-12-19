/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Closed retracts and semilocal contractibility in sums

Collapse the other summand to a chosen point. When restricting a retraction,
choose this point in its image if the image meets the summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function Sum

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def left (x : X) : C(X ⊕ Y, X) :=
  ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩

private def right (y : Y) : C(X ⊕ Y, Y) :=
  ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩

private theorem closed_of_section [ClosedRetracts Y] (i : X → Y) (hi : Continuous i)
    (r : X → C(Y, X)) (hr : ∀ x, LeftInverse (r x) i) : ClosedRetracts X := by
  constructor
  intro A f hf ha he
  rcases A.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · rw [h]; exact isClosed_empty
  have hc := ClosedRetracts.out (i '' A) (i ∘ f ∘ r x)
    (hi.comp (hf.comp (r x).continuous)) (fun _ ↦ mem_image_of_mem i (ha _))
    (by
      rintro _ ⟨a, h, rfl⟩
      simp only [comp_apply, hr x a, he h, id_eq])
  simpa only [(hr x).injective.preimage_image] using hc.preimage hi

/-- Closedness of retracts is preserved and reflected by disjoint sums. -/
theorem closedRetracts_sum_iff : ClosedRetracts (X ⊕ Y) ↔ ClosedRetracts X ∧ ClosedRetracts Y := by
  constructor
  · intro h
    exact ⟨closed_of_section inl continuous_inl (left (Y := Y)) (fun _ _ ↦ rfl),
      closed_of_section inr continuous_inr (right (X := X)) (fun _ _ ↦ rfl)⟩
  rintro ⟨hx, hy⟩
  constructor
  intro A f hf ha he
  rw [isClosed_sum_iff]
  constructor
  · rcases (inl ⁻¹' A).eq_empty_or_nonempty with h | ⟨x, h⟩
    · rw [h]; exact isClosed_empty
    refine hx.out _ (left x ∘ f ∘ inl) ((left x).continuous.comp (hf.comp continuous_inl))
      (fun z ↦ ?_) (fun z hz ↦ ?_)
    · have ht := ha (inl z)
      simp only [comp_apply]
      generalize f (inl z) = w at ht ⊢
      cases w <;> first | exact h | exact ht
    · simp only [comp_apply, he (show inl z ∈ A from hz), id_eq]; rfl
  · rcases (inr ⁻¹' A).eq_empty_or_nonempty with h | ⟨y, h⟩
    · rw [h]; exact isClosed_empty
    refine hy.out _ (right y ∘ f ∘ inr) ((right y).continuous.comp (hf.comp continuous_inr))
      (fun z ↦ ?_) (fun z hz ↦ ?_)
    · have ht := ha (inr z)
      simp only [comp_apply]
      generalize f (inr z) = w at ht ⊢
      cases w <;> first | exact h | exact ht
    · simp only [comp_apply, he (show inr z ∈ A from hz), id_eq]; rfl

namespace LocalHomotopy

private theorem restrictSemi (i : C(X, Y)) (r : X → C(Y, X)) (hr : ∀ x, LeftInverse (r x) i)
    (h : SemiContractible Y) : SemiContractible X := by
  intro x
  obtain ⟨s, hs, ht⟩ := h (i x)
  let j : C(↥(i ⁻¹' s), s) := ⟨fun z ↦ ⟨i z, z.property⟩, by fun_prop⟩
  refine ⟨_, i.continuous.continuousAt.preimage_mem_nhds hs, ?_⟩
  convert! (ht.comp_left j).comp_right (r x) using 1
  ext z
  exact (hr x z).symm

private theorem extendSemi (i : C(X, Y)) (r : C(Y, X)) (hr : LeftInverse r i)
    (hi : IsOpenMap i) (h : SemiContractible X) (x : X) :
    ∃ s ∈ 𝓝 (i x), (⟨Subtype.val, continuous_subtypeVal⟩ : C(s, Y)).Nullhomotopic := by
  obtain ⟨s, hs, ht⟩ := h x
  have hm : ∀ z : ↥(i '' s), r z ∈ s := by
    rintro ⟨_, a, ha, rfl⟩
    exact (hr a).symm ▸ ha
  let j : C(↥(i '' s), s) := ⟨fun z ↦ ⟨r z, hm z⟩, by fun_prop⟩
  refine ⟨_, hi.image_mem_nhds hs, ?_⟩
  convert! (ht.comp_left j).comp_right i using 1
  ext z
  obtain ⟨_, a, _, rfl⟩ := z
  exact congrArg i (hr a).symm

/-- Semilocal contractibility is preserved and reflected by disjoint sums. -/
theorem semiContractible_sum_iff :
    SemiContractible (X ⊕ Y) ↔ SemiContractible X ∧ SemiContractible Y := by
  let i : C(X, X ⊕ Y) := ⟨inl, continuous_inl⟩
  let j : C(Y, X ⊕ Y) := ⟨inr, continuous_inr⟩
  constructor
  · exact fun h ↦ ⟨restrictSemi i left (fun _ _ ↦ rfl) h, restrictSemi j right (fun _ _ ↦ rfl) h⟩
  rintro ⟨hx, hy⟩ (x | y)
  · exact extendSemi i (left x) (fun _ ↦ rfl) isOpenMap_inl hx x
  · exact extendSemi j (right y) (fun _ ↦ rfl) isOpenMap_inr hy y

end LocalHomotopy
end TopologyByExample
