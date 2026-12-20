/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Free involutions of finite order complexes

The support of a fixed point would contain two comparable vertices interchanged
by the involution. Order preservation would then force them to coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWHigmanDouble

/-- A fixed-point-free order involution acts freely on the order complex. -/
theorem free_realization {α : Type} [PartialOrder α] [Fintype α]
    (s : α → α) (hs : ∀ x, s (s x) = x) (ho : ∀ x y, s x ≤ s y ↔ x ≤ y)
    (hf : ∀ x, s x ≠ x) :
    ∃ e : McCord.Realization α ≃ₜ McCord.Realization α,
      (∀ z, e (e z) = z) ∧ ∀ z, e z ≠ z := by
  let p : α ≃ α := ⟨s, s, hs, hs⟩
  let e := McCord.Realization.congr p fun x y ↦ or_congr (ho x y) (ho y x)
  have weight (z : McCord.Realization α) (a : α) : (e z).val a = z.val (s a) := rfl
  refine ⟨e, fun z ↦ ?_, fun z he ↦ ?_⟩
  · apply Subtype.ext
    funext a
    rw [weight, weight, hs]
  · obtain ⟨a, ha⟩ := McCord.Realization.exists_pos_weight z
    have hb : 0 < z.val (s a) := by rw [← weight, he]; exact ha
    apply hf a
    rcases z.property.2.2 ha hb with h | h
    · exact le_antisymm (by simpa only [hs] using (ho _ _).mpr h) h
    · exact le_antisymm h (by simpa only [hs] using (ho _ _).mpr h)

end TopologyByExample.CWHigmanDouble
