/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.CCC
public import TopologyByExample.Forcing.Boolean.Reading.ProdCCC

/-!
# The chain condition through a complete embedding

For a complete embedding of P into Q, the order Q is ccc exactly
when P is ccc and the quotient is ccc in every extension by P.
In the reverse direction each member of a ground antichain of Q
survives in some quotient. Each quotient sees only countably many
members, so the ccc of P gives a countable ground cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel


variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)

/-- Build the chain condition from the prefix and quotient. -/
theorem hasCCC_of_quotient (hc : HasCCC M.carrier P)
    (hq : ∀ G, ∀ hg : IsGeneric P G, HasCCC (M.extend P hg).carrier (i.quotient hg)) :
    HasCCC M.carrier Q := by
  intro A ha ht
  have hd : Definable2 M.carrier i.Reduces := (i.delta0_reduces 0 1).toDefinable
  obtain ⟨B, hb, _, hbc, h⟩ := Boolean.Reading.possible_of_ccc hc ha hd
    (fun _ _ le _ h ↦ h.mono le) fun G hg ↦ by
      let S := i.quotient hg
      have hm : A ∩ S.P ∈ (M.extend _ hg).carrier :=
        TransitiveModel.inter_mem (subset_genericExtension _ hg.one_mem ha) S.P_mem
      have hs : S.IsAntichain (A ∩ S.P) := by
        refine ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, ?_⟩
        rintro p hp q hq he ⟨r, _, hrp, hrq⟩
        have h₁ := ((i.quotient_le_iff hg).mp hrp).2
        have h₂ := ((i.quotient_le_iff hg).mp hrq).2
        exact ht.2 p (ZFSet.mem_inter.mp hp).1 q (ZFSet.mem_inter.mp hq).1 he
          ⟨r, h₁.mem_left, h₁, h₂⟩
      exact ⟨_, hm, fun _ h ↦ (ZFSet.mem_inter.mp h).1, hq G hg _ hm hs, fun p hp x hx h ↦
        ZFSet.mem_inter.mpr ⟨hx, (i.mem_quotientSet_iff_reduces hg).mpr ⟨p, hp, h⟩⟩⟩
  refine isCountableIn_of_subset ha hb ?_ hbc
  intro x hx
  obtain ⟨p, hp, hred⟩ := i.reduction x (ht.1 hx)
  exact h p hp x hx ⟨hp, hred⟩

theorem hasCCC_iff_quotient :
    HasCCC M.carrier Q ↔ HasCCC M.carrier P ∧
      ∀ G, ∀ hg : IsGeneric P G, HasCCC (M.extend P hg).carrier (i.quotient hg) :=
  ⟨fun h ↦ ⟨i.hasCCC h, fun _ hg ↦ i.quotient_hasCCC hg h⟩, fun h ↦
    i.hasCCC_of_quotient h.1 h.2⟩

end TopologyByExample.Forcing.CompleteEmbedding
