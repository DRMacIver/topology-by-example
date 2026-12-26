/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Coset
public import TopologyByExample.Spaces.BooleanLipham.Other

/-!
# Avoiding finitely many translates in the seed

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable (w : Wall f)
include w

theorem finite_generated {A : Set X} (h : A.Finite) :
    ((AddSubgroup.closure A) : Set X).Finite := by
  induction A, h using Set.Finite.induction_on with
  | empty => simp
  | @insert a A _ _ ih =>
    refine (ih.union (ih.image (a + ·))).subset fun z hz ↦ ?_
    exact (one_more (w.twice a) hz).imp_right fun ⟨t, ht, he⟩ ↦ ⟨t, ht, he.symm⟩

/-- Choosing the next generator preserves the trace of its coordinate and
keeps it independent of the previous choices. -/
@[expose] def Good (f : X → ℝ) (P : Prop) (U A : Set X) (t : X) :=
  t ∈ U ∧ (P → f t = 0) ∧ ∀ y ∈ A, t + y ≠ 0 ∧ (f (t + y) = 0 → P ∧ y = 0)

variable [IsTopologicalAddGroup X] [T1Space X]

private theorem one_avoid (P : Prop) {U : Set X} (ho : IsOpen U)
    (hp : ∃ t ∈ U, P → f t = 0) (y : X) :
    ∃ V : Set X, IsOpen V ∧ V ⊆ U ∧ (∃ t ∈ V, P → f t = 0) ∧
      ∀ t ∈ V, t + y ≠ 0 ∧ (f (t + y) = 0 → P ∧ y = 0) := by
  obtain ⟨x,hx,hf⟩ := hp
  let W := {t | t + y ≠ 0}
  have hW : IsOpen W := isOpen_ne_fun (continuous_id.add continuous_const) continuous_const
  have hn : ∃ t ∈ U ∩ W, P → f t = 0 := by
    have he (t) (ht : t ≠ y) : t ∈ W :=
      fun h ↦ ht ((add_eq_zero_iff_eq_neg.mp h).trans (neg_eq_of_add_eq_zero_right (w.twice y)))
    by_cases hz : x = y
    · subst y
      by_cases h : P
      · obtain ⟨t,ht,hf',hne⟩ := w.crowded x (hf h) U ho hx
        exact ⟨_, ⟨ht,he t hne⟩, fun _ ↦ hf'⟩
      · obtain ⟨t,ht,hne⟩ := w.ne_open x U ho ⟨_,hx⟩
        exact ⟨_, ⟨ht,he t hne⟩, fun hh ↦ (h hh).elim⟩
    · exact ⟨x, ⟨hx,he x hz⟩, hf⟩
  by_cases hh : P ∧ y = 0
  · exact ⟨_, ho.inter hW, inter_subset_left, hn, fun _ ht ↦ ⟨ht.2, fun _ ↦ hh⟩⟩
  have hv : IsOpen {t | f (t + y) ≠ 0} :=
    isOpen_ne_fun (w.cont.comp (continuous_id.add continuous_const)) continuous_const
  refine ⟨_, (ho.inter hW).inter hv, inter_subset_left.trans inter_subset_left, ?_,
    fun _ ht ↦ ⟨ht.1.2, fun h ↦ (ht.2 h).elim⟩⟩
  obtain ⟨t,ht,hf'⟩ := hn
  by_cases h : P
  · obtain ⟨z,hz,hf'',hne⟩ := w.moves t (hf' h) _ (ho.inter hW) ht y fun he ↦ hh ⟨h,he⟩
    exact ⟨_, ⟨hz,hne⟩, fun _ ↦ hf''⟩
  · obtain ⟨z,hz,hne⟩ := (dense_off w y).exists_mem_open (ho.inter hW) ⟨_,ht⟩
    exact ⟨_, ⟨hne,hz⟩, fun hh ↦ (h hh).elim⟩

theorem good_exists (P : Prop) {U A : Set X} (ha : A.Finite) (ho : IsOpen U)
    (hp : ∃ t ∈ U, P → f t = 0) : ∃ t, Good f P U A t := by
  induction A, ha using Set.Finite.induction_on generalizing U with
  | empty =>
    obtain ⟨t,ht,hf⟩ := hp
    exact ⟨_,ht,hf, by simp⟩
  | @insert a A _ _ ih =>
    obtain ⟨V,hv,hs,hx,hy⟩ := one_avoid w P ho hp a
    obtain ⟨t,ht,hf,h⟩ := ih hv hx
    refine ⟨t, hs ht, hf, fun y he ↦ ?_⟩
    rcases he with rfl | he
    · exact hy t ht
    · exact h y he

end TopologyByExample.BooleanLipham
