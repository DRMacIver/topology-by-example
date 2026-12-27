/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Values
public import TopologyByExample.Forcing.Boolean.Embedding.Internal

/-!
# Existing joins under change of ground

An internal supremum, whenever it exists, is also the actual external
supremum. Otherwise a basic value below the difference gives a better
internal bound by taking its complement. Therefore all existing joins
are preserved by the inclusion of internal algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

/-- The old algebra has a nonzero element below every nonzero external value. -/
theorem exists_internal_below {a : P.Values} (ha : a ≠ ⊥) :
    ∃ b : P.completion, b.val ≠ ⊥ ∧ b.val ≤ a := by
  obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp ha
  exact ⟨⟨_, principal_mem_completion (OrderDual.ofDual p).property⟩,
    RO.principal_ne_bot _, RO.principal_le_iff.mpr hp⟩

variable {S : Set P.completion} {a : P.completion}

/-- No coding hypothesis for this equivalence. The premise that an
internal least upper bound exists is essential. -/
theorem internal_isLUB_iff :
    IsLUB S a ↔ IsLUB (Subtype.val '' S) a.val := by
  constructor
  · intro ha
    constructor
    · rintro _ ⟨b, hb, rfl⟩
      exact ha.1 hb
    · intro c hc
      by_contra hn
      obtain ⟨b, hb, hle⟩ := exists_internal_below
        (mt sdiff_eq_bot_iff.mp hn : a.val \ c ≠ ⊥)
      rw [sdiff_eq] at hle
      have hcb : c ≤ b.valᶜ := by
        rw [← compl_le_compl_iff_le, compl_compl]
        exact hle.trans inf_le_right
      have hab : a ≤ bᶜ := ha.2 fun _ hx => (hc (Set.mem_image_of_mem _ hx)).trans hcb
      have hbb : b.val ≤ b.valᶜ := (hle.trans inf_le_left).trans hab
      exact hb (by rw [← inf_eq_left.mpr hbb, inf_compl_eq_bot])
  · intro ha
    refine ⟨fun _ hx => ha.1 (Set.mem_image_of_mem _ hx), fun c hc => ?_⟩
    change a.val ≤ c.val
    apply ha.2
    rintro _ ⟨_, hb, rfl⟩
    exact hc hb

theorem groundHom_isLUB_iff (h : M ⊆ N) :
    IsLUB (P.groundHom h '' S) (P.groundHom h a) ↔ IsLUB S a := by
  rw [internal_isLUB_iff, internal_isLUB_iff, Set.image_image]
  rfl

/-- In particular a family coded in the old ground has a supremum
there, and the same value is still its supremum in the larger ground. -/
theorem groundHom_join (h : M ⊆ N) {F : ZFSet.{u}} (hm : F ∈ M)
    (hf : ∀ s, s ∈ F ↔ ∃ a ∈ S, P.openCode a.val = s) :
    ∃ b : P.completion, IsLUB S b ∧ IsLUB (P.groundHom h '' S) (P.groundHom h b) := by
  obtain ⟨b, hb, _⟩ := (CompleteEmbedding.id P).internalHom_join hm hf
  exact ⟨b, hb, (groundHom_isLUB_iff h).mpr hb⟩

end TopologyByExample.Forcing.ForcingPoset
