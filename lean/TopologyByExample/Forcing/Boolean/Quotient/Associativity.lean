/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Embedding
public import TopologyByExample.Forcing.Boolean.Quotient.Extension

/-!
# Associativity of quotient forcing

For `P → Q → R`, first force with `P` and fix the generic `G`. If `H` is
generic for `Q/G`, then `(R/G)/H` and `R/H` have precisely the same
generic filters. This gives equality of the two sets of conditions. Both
orders are restrictions of the original order on `R`, hence we get
equality of the forcings paired with their respective grounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace ForcingPoset

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}

/-- A condition can be recovered by asking which generics contain it. -/
theorem conditions_eq_of_generics (h : ∀ H, IsGeneric P H ↔ IsGeneric Q H) : P.P = Q.P := by
  ext p
  constructor
  · intro hp
    obtain ⟨H, hH, hpH⟩ := exists_generic M P hp
    exact ((h H).mp hH).subset hpH
  · intro hp
    obtain ⟨H, hH, hpH⟩ := exists_generic N Q hp
    exact ((h H).mpr hH).subset hpH

/-- Equality of the ground, conditions, order and top determines a forcing. -/
theorem pack_eq (h : M = N) (hp : P.P = Q.P) (hl : P.le = Q.le) (ht : P.one = Q.one) :
    (⟨M, P⟩ : Σ K : CTM.{u}, ForcingPoset K.carrier) = ⟨N, Q⟩ := by
  subst N
  cases P
  cases Q
  dsimp only at hp hl ht
  subst_vars
  rfl

end ForcingPoset

namespace CompleteEmbedding

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  (j : CompleteEmbedding Q R) (i : CompleteEmbedding P Q)
  {G H K : Set ZFSet.{u}} (hG : IsGeneric P G) (hH : IsGeneric (i.quotient hG) H)

theorem quotient_assoc_generic :
    IsGeneric ((j.quotientEmbedding i hG).quotient hH) K ↔
      IsGeneric (j.quotient (i.generic_of_quotient hG hH)) K := by
  rw [(j.quotientEmbedding i hG).quotient_generic_iff hH,
    j.quotient_generic_iff (i.generic_of_quotient hG hH)]
  constructor
  · rintro ⟨hk, he⟩
    rw [j.quotientEmbedding_preimage i hG hk] at he
    exact ⟨(j.comp i).generic_of_quotient hG hk, he⟩
  · rintro ⟨hk, he⟩
    have hk' := j.quotient_generic_of_preimage i hG hk (he.symm ▸ hH)
    exact ⟨hk', (j.quotientEmbedding_preimage i hG hk').trans he⟩

theorem quotient_assoc_conditions :
    ((j.quotientEmbedding i hG).quotient hH).P =
      (j.quotient (i.generic_of_quotient hG hH)).P :=
  ForcingPoset.conditions_eq_of_generics fun _ ↦ j.quotient_assoc_generic i hG hH

theorem quotient_assoc_le :
    ((j.quotientEmbedding i hG).quotient hH).le =
      (j.quotient (i.generic_of_quotient hG hH)).le := by
  let A := ((j.quotientEmbedding i hG).quotient hH).P
  let B := (j.quotient (i.generic_of_quotient hG hH)).P
  let C := ((j.comp i).quotient hG).P
  have he : A = B := j.quotient_assoc_conditions i hG hH
  have hs : A ⊆ C := fun _ h ↦ (((j.quotientEmbedding i hG).mem_quotient hH).mp h).1
  change ZFSet.prod A A ∩ (ZFSet.prod C C ∩ R.le) = ZFSet.prod B B ∩ R.le
  rw [← he]
  ext t
  simp only [ZFSet.mem_inter]
  refine ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h.1
  exact ZFSet.pair_mem_prod.mpr ⟨hs hx, hs hy⟩

/-- Associativity identifies the actual grounds and forcings simultaneously. -/
theorem quotient_assoc :
    (⟨(M.extend P hG).extend _ hH, (j.quotientEmbedding i hG).quotient hH⟩ :
      Σ W : CTM.{u}, ForcingPoset W.carrier) =
    ⟨M.extend Q (i.generic_of_quotient hG hH), j.quotient (i.generic_of_quotient hG hH)⟩ :=
  ForcingPoset.pack_eq (i.extend_generic_of_quotient hG hH)
    (j.quotient_assoc_conditions i hG hH) (j.quotient_assoc_le i hG hH) rfl

end CompleteEmbedding

end TopologyByExample.Forcing
