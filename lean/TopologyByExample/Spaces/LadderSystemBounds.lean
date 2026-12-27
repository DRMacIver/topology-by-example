/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemCountable
public import TopologyByExample.Spaces.LadderSystemOrdinals

/-!
# Bounded families of ladders

When all bounded families admit disjoint tails, the same holds
for all families of size less than the cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Ladders

open Set Cardinal Order

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ} (L : Ladders S) (tag : ℕ → T)

/-- Ladders below any fixed bound have pairwise disjoint tails. -/
def SeparatesInitial : Prop :=
  ∀ b : Γ, (L.system tag).Separated {i | i.val ≤ b}

variable {L tag}

theorem SeparatesInitial.smallCuts {κ : Cardinal} (h : L.SeparatesInitial tag)
    (hk : κ < Order.cof Γ) : (L.system tag).SmallCuts κ := by
  intro B hb
  have hB : #(Subtype.val '' B) < Order.cof Γ := mk_image_le.trans_lt (hb.trans_lt hk)
  obtain ⟨b, hbound⟩ := bounded hB
  exact (h b).mono fun i hi ↦ (hbound _ ⟨i, hi, rfl⟩).le

theorem separatesInitial_of_countable (L : Ladders S) (tag : ℕ → T)
    (hc : ∀ b : Γ, (Iio b).Countable) : L.SeparatesInitial tag := by
  intro b
  apply (L.system tag).separated_countable
  have h : (Iic b).Countable := (hc b).insert b |>.mono fun x hx ↦
    (lt_or_eq_of_le hx).elim (fun h ↦ Or.inr h) Or.inl
  exact h.preimage Subtype.val_injective

end TopologyByExample.LadderSystems.Ladders
