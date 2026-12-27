/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinHit
public import TopologyByExample.Spaces.LeptinCardinality
import TopologyByExample.Theorems.LeafBundle006

/-!
# Two visible covers do not suffice

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open CoverGames

variable {I J : Type}

theorem pair_quotient [Uncountable I] [Nonempty J] :
    ∃ f : Power I J → Bool → Fortissimo OmegaOne, Continuous f ∧ Function.Surjective f := by
  obtain ⟨e⟩ : Nonempty (Bool × OmegaOne ↪ I) := by
    change #(Bool × OmegaOne) ≤ #I
    rw [mk_prod, lift_id, lift_id, omega_size]
    have hi := aleph0_le_mk I
    exact mul_le_of_le hi ((mk_le_aleph0 (α := Bool)).trans hi)
      (aleph_one_le_iff.mpr aleph0_lt_mk)
  let j := Classical.arbitrary J
  choose h hh he hv using fun b ↦ hit (fun a ↦ e (b, a))
  refine ⟨fun x b ↦ h b (x j), continuous_pi fun b ↦ (hh b).comp (continuous_apply j), ?_⟩
  intro t
  let S : Set (Bool × OmegaOne) := {p | t p.1 = Fortissimo.some p.2}
  have hs : S.Finite := by
    refine (Set.toFinite (Prod.fst '' S)).of_finite_image ?_
    rintro ⟨b, a⟩ hb ⟨c, d⟩ hc he
    change b = c at he
    subst c
    exact Prod.ext rfl (Fortissimo.some_injective (hb.symm.trans hc))
  let x : SumSpace I := ⟨e '' S, hs.image _⟩
  have hm (b : Bool) (a : OmegaOne) :
      e (b, a) ∈ x.val ↔ t b = Fortissimo.some a :=
    e.injective.mem_set_image
  refine ⟨fun _ ↦ x, funext fun b ↦ ?_⟩
  generalize ht : t b = u
  cases u with
  | point =>
    exact he b x fun a ha ↦ Fortissimo.point_ne_some _ (ht.symm.trans ((hm _ _).mp ha))
  | coe a =>
    refine hv b x a ((hm _ _).mpr ht) fun c hc ↦ ?_
    exact (Fortissimo.some_injective (ht.symm.trans ((hm _ _).mp hc))).le

theorem not_two [Uncountable I] [Nonempty J] :
    ¬ Wins .point .fin .two (Power I J) := by
  obtain ⟨_, hc, hs⟩ := pair_quotient (I := I) (J := J)
  exact fun h ↦ Fortissimo.power_not_twoMarkov (SatX3.wins_of_surjective hc hs h)

theorem not_menger [Infinite I] [Infinite J] :
    ¬ Wins .point .fin .sequence (Power I J) := by
  intro h
  have : CompactSpace (SumSpace I) := compact_of_infinite_power h
  have hf : Finite (SumSpace I) := PSpace.finite_of_countablyCompactSpace
  exact (mk_lt_aleph0 (α := SumSpace I)).not_ge ((aleph0_le_mk I).trans_eq (summand_size I).symm)

end TopologyByExample.Leptin
