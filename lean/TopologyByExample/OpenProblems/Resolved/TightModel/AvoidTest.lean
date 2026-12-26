/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Families

/-!
# Avoidance of a basic open as a closed test

Take the basic family subordinate to a cover with no finite subcover.
Avoidance at a node means absence of positive labels on its whole cone.
Simultaneous limits preserve such an avoidance requirement.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- No node above t gives x a positive label for i. -/
def Miss (t x i : ZFSet.{u}) :=
  ∀ s ∈ D.T, t ⊆ s → ¬ D.Hit x s i

/-- Avoidance persists. -/
theorem miss_up (ht : D.Miss t x i) (hts : t ⊆ s) : D.Miss s x i :=
  fun d hd hsd ↦ ht d hd fun _ h ↦ hsd (hts h)

/-- If a limit hits the open then eventually each term can hit the open on
some stronger node. -/
theorem hit_terms (hf : f ∈ D.tuples ZFSet.omega) (hl : D.Limit f B x)
    (hs : s ∈ D.T) (hi : i ∈ D.I) (hx : D.Hit x s i) :
    ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → ¬ D.Miss s (apply f k) i := by
  obtain ⟨r, hr, hsr, n, hn, h⟩ := hl _ hs _ hs (fun _ h ↦ h) _ hi hx
  have hF := ((mem_funsIn omega_mem D.names).mp hf).2
  refine ⟨n, hn, fun k hk hnk hm ↦ ?_⟩
  obtain ⟨d, hd, hrd, y, -, he, hy⟩ := h r hr (fun _ h ↦ h) k hk hnk
  rw [apply_eq_of_mem (isFunction_of_isFunc hF) he] at hm
  exact hm d hd (fun _ h ↦ hrd (hsr h)) hy

/-- Avoidance in one coordinate of a sequence eventually implies avoidance
at the simultaneous limit. -/
theorem joint_miss (hl : D.Joint W f B z) (hb : B ∈ Indices.pool V)
    (hi : i ∈ D.I) (hw : w ∈ W) (hm : ∃ n ∈ ZFSet.omega,
      ∀ k ∈ B, n ∈ k → D.Miss t (apply (apply f k) w) i) : D.Miss t (apply z w) i := by
  intro s hs hts h
  obtain ⟨g, hg, he, hL⟩ := hl w hw
  obtain ⟨n, hn, hu⟩ := D.hit_terms hg hL hs hi h
  obtain ⟨m, hm, hh⟩ := hm
  have ha := (Indices.mem_pool.mp hb).2
  obtain ⟨k, hk, hmk⟩ := ha.2 _ (union_mem_of_isOrdinal isOrdinal_omega hm hn)
  have ho := isOrdinal_omega.mem (ha.1 hk)
  have h₁ := (isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk
  have h₂ := (isOrdinal_omega.mem hn).mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk
  apply hu k hk h₂
  rw [he k (ha.1 hk)]
  exact D.miss_up (hh k hk h₁) hts

/-- One family of avoidance tests at level zero. -/
def avoid (i : ZFSet.{u}) :=
  relation D.T (D.rows ∅) fun t z ↦ D.Miss t (apply z ∅) i

/-- The initial level contains the empty node. -/
theorem root : ∅ ∈ level D.T ∅ := by
  refine ZFSet.mem_sep.mpr ⟨(souslinTree_empty_and_inj D.tree D.souslin).1, ?_⟩
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp h
    exact (ZFSet.notMem_empty _ h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The avoidance relation is internal. -/
theorem avoid_mem (hi : i ∈ V) : D.avoid i ∈ V := by
  have hr := D.incidences
  have ht := D.tree
  apply relation_mem ht (D.rows_mem (D.ht_level D.root))
  unfold Miss Hit
  zfdef [Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Each avoidance test can be used as an initial requirement. -/
theorem avoid_test (hi : i ∈ D.I) (b : ZFSet.{u}) :
    D.avoid i ∈ D.tests (level D.T ∅) b := by
  have hp := prod_mem D.tree (D.rows_mem (D.ht_level D.root))
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hp).mpr
    ⟨D.avoid_mem (trans D.opens hi), by unfold avoid relation; exact ZFSet.sep_subset⟩, ?_, ?_⟩
  · intro t _ _ s hs hts z hz h
    exact mem_relation.mpr ⟨hs, hz, D.miss_up (mem_relation.mp h).2.2 hts⟩
  rintro t ht _ f _ B hb z hz h ⟨n, hn, he⟩
  exact ZFSet.mem_sep.mpr ⟨hz, mem_relation.mpr ⟨ht, hz, D.joint_miss h hb hi D.root
    ⟨n, hn, fun _ hk hnk ↦ (mem_relation.mp (ZFSet.mem_sep.mp (he _ hk hnk)).2).2.2⟩⟩⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
