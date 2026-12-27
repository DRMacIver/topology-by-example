/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemStationary
public import TopologyByExample.Theorems.SparseTwin064

/-!
# A stationary set with at most one accumulation point per square sequence term

Each term indexed by a point of countable cofinality has countable
order type. At the accumulation points of any one term, coherence
makes these order types strictly increasing.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Square

open Set Cardinal Order DowkerAlephTwo SquareSequence
open scoped Ordinal

variable {C : Omega2 → Set Omega2} (hC : IsSquareSeq C)

include hC

theorem countable_term {a : Omega2} (ha : a ∈ limits Omega2) :
    (C a).Countable := by
  obtain ⟨s⟩ := ha
  choose c hc hle using fun n ↦ hC.cofinal _ _ (s.below n)
  refine (countable_iUnion fun n ↦ hC.countable a (c n) (hc n)).mono ?_
  intro b hb
  obtain ⟨n, hn⟩ := s.cofinal b (hC.subset a hb)
  exact mem_iUnion.mpr ⟨n, hb, hn.trans_le (hle n)⟩

theorem increasing_types {a b γ : Omega2} (hab : a < b) (hb : b < γ)
    (ha' : IsAcc (C γ) a) (hb' : IsAcc (C γ) b) :
    typeLT (C a) < typeLT (C b) := by
  obtain ⟨u, hu, hau, hub⟩ := hb' a hab
  have hi : C a ⊆ C b := by
    rw [hC.coherent _ _ (hab.trans hb) ha', hC.coherent _ _ hb hb']
    exact inter_subset_inter_right _ (Iio_subset_Iio hab.le)
  have hu' : u ∈ C b := by
    rw [hC.coherent _ _ hb hb']
    exact ⟨hu, hub⟩
  let v : C b := ⟨u, hu'⟩
  let e (x : C a) : Iio v := ⟨⟨x.val, hi x.property⟩,
    (show x.val < a from hC.subset a x.property).trans hau⟩
  have he : typeLT (C a) ≤ typeLT (Iio v) :=
    (RelEmbedding.ofMonotone e (r := LT.lt) (s := LT.lt) (fun _ _ h ↦ h)).ordinal_type_le
  exact he.trans_lt (Ordinal.typein_lt_type LT.lt v)

theorem stationary_equal_types :
    ∃ S ⊆ limits Omega2, IsStationary S ∧
      ∀ a ∈ S, ∀ b ∈ S, typeLT (C a) = typeLT (C b) := by
  let B (i : Omega1) := {a ∈ limits Omega2 |
    typeLT (C a) = Ordinal.typein LT.lt i}
  have hs : IsStationary (⋃ i, B i) := by
    apply (limits_stationary aleph0_lt_cof_omega2).mono
    intro a ha
    have hl : typeLT (C a) < typeLT Omega1 := by
      rw [Ordinal.type_toType, lt_ord, Ordinal.card_type, lt_aleph_one_iff]
      exact le_aleph0_iff_set_countable.mpr (countable_term hC ha)
    obtain ⟨i, hi⟩ := Ordinal.typein_surj LT.lt hl
    exact mem_iUnion.mpr ⟨i, ha, hi.symm⟩
  have hb : lift.{0} #Omega1 < lift.{0} (Order.cof Omega2) := by
    rw [lift_id, lift_id, mk_omega1, cof_omega2]
    exact lt_succ _
  obtain ⟨i, hi⟩ := (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne' hb).mp hs
  exact ⟨B i, fun _ h ↦ h.1, hi, fun _ ha _ hb ↦ ha.2.trans hb.2.symm⟩

theorem stationary_sparse :
    ∃ S ⊆ limits Omega2, IsStationary S ∧
      ∀ γ, {a ∈ S | a < γ ∧ IsAcc (C γ) a}.Subsingleton := by
  obtain ⟨S, hs, hst, ht⟩ := stationary_equal_types hC
  refine ⟨S, hs, hst, fun γ ↦ ?_⟩
  intro a ha b hb
  rcases lt_trichotomy a b with h | h | h
  · exact ((increasing_types hC h hb.2.1 ha.2.2 hb.2.2).ne (ht a ha.1 b hb.1)).elim
  · exact h
  exact ((increasing_types hC h ha.2.1 hb.2.2 ha.2.2).ne (ht b hb.1 a ha.1)).elim

end TopologyByExample.LadderSystems.Square
