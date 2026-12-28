/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Cell
public import TopologyByExample.Forcing.Cichon.Preparation.Schedule
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite amalgamation over a smaller window

Finite families with disjoint extra coordinates can be combined once common
strengthenings at the shared coordinates are available. The smaller window
may already include other shared coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Preparation.Engine

open Assignment

variable {I L ι : Type u} [Zero L] {d : Layout I} {E : Engine d L}
variable {v t : Window d} {r : Set I}

theorem common_refinement (p : ι → Assignment I L) (J : Finset ι) (w : E.Val v)
    (hw : w ≠ ⊥) (hp : ∀ j ∈ J, w ≤ E.basic v (p j)) :
    ∃ q, E.basic v q ≤ w ∧ ∀ j ∈ J, E.Le v q (p j) := by
  classical
  induction J using Finset.induction_on with
  | empty =>
    obtain ⟨q, hq⟩ := exists_basic hw
    exact ⟨q, hq, by simp⟩
  | @insert i J _ ih =>
    obtain ⟨q, hq, hq'⟩ := ih fun j hj => hp j (Finset.mem_insert_of_mem hj)
    have hi := hq.trans (hp i (Finset.mem_insert_self _ _))
    obtain ⟨z, hz, hzi⟩ : ∃ z, E.Le v z q ∧ E.Le v z (p i) :=
      RO.mem_principal_iff.mp (basic_le.mp hi) _ le_rfl
    refine ⟨z, hz.basic.trans hq, fun j hj => ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | hj'
    · exact hzi
    · exact hz.trans (hq' _ hj')

theorem band_merge (h : Band v t r) (p : ι → Assignment I L) (J : Finset ι)
    (hsep : Separated v t r p J) (w : E.Val v) (hw : w ≠ ⊥)
    (hp : ∀ j ∈ J, w ≤ E.basic v (p j))
    (ha : ∀ i, ∀ hi : i ∈ r, ∃ a, w ≤ E.emb (h.before i hi)
      (⨅ j ∈ J, (E.atStep i).rel a (p j i))) :
    E.emb h.le w ⊓ (⨅ j ∈ J, E.basic t (p j)) ≠ ⊥ := by
  classical
  obtain ⟨q, hq, hqp⟩ := common_refinement p J w hw hp
  let a : Assignment I L := {
    val := fun i => if hi : i ∈ r then (ha i hi).choose
      else if hj : ∃ j ∈ J, p j i ≠ 0 then p hj.choose i else 0
    finite := (h.finite.union (J.finite_toSet.biUnion fun j _ => (p j).supp_finite)).subset
      fun i hi => by
        by_cases hir : i ∈ r
        · exact Or.inl hir
        by_cases hj : ∃ j ∈ J, p j i ≠ 0
        · exact Or.inr (Set.mem_iUnion₂.mpr ⟨hj.choose, hj.choose_spec.1, hj.choose_spec.2⟩)
        · exact (hi ((dite_eq_right hir).trans (dite_eq_right hj))).elim }
  let z := splice v q a
  have hz : E.Le v z q := splice_le_left _ _ _
  have hzw := hz.basic.trans hq
  have he (j : ι) (hj : j ∈ J) : E.Le t z (p j) := by
    refine le_of_test fun i hi => basic_le.mp ?_
    by_cases hiv : i ∈ v
    · exact (hz.trans (hqp j hj)).rel hiv
    rw [show z i = a i from splice_out _ _ hiv]
    by_cases hir : i ∈ r
    · rw [show a i = (ha i hir).choose from dite_eq_left hir]
      exact ((basic_emb (h.before i hir)).mp
        (hzw.trans (ha i hir).choose_spec)).trans (iInf₂_le _ hj)
    by_cases hji : p j i = 0
    · rw [hji, Step.weakest]
      exact le_top
    have hm : ∃ k ∈ J, p k i ≠ 0 := ⟨j, hj, hji⟩
    have hkj : hm.choose = j := by
      by_contra hne
      exact hsep hm.choose_spec.1 hj hne i hi hiv hir hm.choose_spec.2 hji
    rw [show a i = p hm.choose i from (dite_eq_right hir).trans (dite_eq_left hm),
      hkj, Step.refl]
    exact le_top
  have hh := le_inf ((basic_emb h.le).mpr hzw) (le_iInf₂ fun j hj => (he j hj).basic)
  exact fun hbot => E.basic_ne_bot t z (bot_unique (hh.trans hbot.le))

end TopologyByExample.Forcing.Preparation.Engine
