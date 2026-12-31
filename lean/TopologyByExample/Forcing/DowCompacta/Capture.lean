/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Progress

/-!
# A countable set placed at a block stage is captured

If no previous row meets the given infinite set infinitely often,
the set escapes every finite union of previous rows. For every
finite exclusion there is then a dense set requiring a point of the
new row outside it. The name for the set need not predict which of
the two cases holds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {a d H J D : ZFSet.{u}}

private theorem uncovered_of_not_captured (ha : a ∈ V) (hD : D ∈ U) (hs : a ⊆ d)
    (ht : D ⊆ a) (he : Same a H J) (hi : ¬ IsFiniteIn U D) (hn : ¬ Captured U d J D) :
    Uncovered a (finSubsetsIn V a) H D := by
  let part (x : ZFSet.{u}) := {t | t ∈ D ∧ ZFSet.pair x t ∈ J}
  have hfin (x) (hx : x ∈ d) : (part x).Finite := by
    by_contra hinf
    refine hn ⟨x, hx, fun F _ hf ↦ ?_⟩
    by_contra h
    exact hinf (hf.finite.subset fun t ht ↦ by
      by_contra hout
      exact h ⟨t, ht.1, ht.2, hout⟩)
  intro F hf hsub
  have hu := (finite_of_mem_finSubsetsIn ha hf).biUnion (t := part)
    fun x hx ↦ hfin x (hs (hsub hx))
  by_contra h
  refine hi (isFiniteIn_of_finite hD (hu.subset fun t htd ↦ ?_))
  have ht' : Hit H F t := by
    by_contra hm
    exact h ⟨t, htd, hm⟩
  obtain ⟨x, hx, hxt⟩ := ht'
  exact Set.mem_iUnion₂.mpr ⟨x, hx, htd, (he _ (hsub hx) _ (ht htd)).mp hxt⟩

variable {M : CTM.{u}} {p : Layout M.carrier} {b : Book M} {G : Set ZFSet.{u}}
  {N : ZFSet.{u} → CTM.{u}}

namespace Along

variable (s : Along p b G N d)

include s

theorem final_same (ha : a ∈ insert d d) : Same a (history M p G a) (history M p G d) := by
  rcases ZFSet.mem_insert_iff.mp ha with rfl | h
  · exact fun _ _ _ _ ↦ Iff.rfl
  exact s.levels.same (ZFSet.mem_insert d d) h

theorem final_mono (ha : a ∈ insert d d) : (N a).carrier ⊆ (N d).carrier := by
  rcases ZFSet.mem_insert_iff.mp ha with rfl | h
  · exact Set.Subset.rfl
  exact s.levels.mono (ZFSet.mem_insert d d) h

theorem special (ha : a ∈ d) : ∃ c ∈ (N d).carrier, Special a (history M p G d) c := by
  have h := s.course.holds (s.levels.next ha)
  have hn : ¬ IsLimitOrdinal (insert a a) :=
    fun hl ↦ ZFSet.mem_irrefl _ (hl.2.2 a (ZFSet.mem_insert _ _))
  obtain ⟨c, hc, hsp⟩ := h.special hn
  have he := (s.final_same (s.levels.next ha)).special (fun _ h ↦ h) hsp
  have hid : Same a (history M p G d) (history M p G d) := fun _ _ _ _ ↦ Iff.rfl
  exact ⟨c, s.final_mono (s.levels.next ha) hc,
    hid.special (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) he⟩

/-- A single request captures every infinite subset present by that stage. -/
theorem captured_of_subset (ha : a ∈ d) (hb : a ∈ p.block) (he : D ⊆ request M p G a)
    (hDa : D ∈ (N a).carrier) (hD : D ∈ (N d).carrier) (hi : ¬ IsFiniteIn (N d).carrier D) :
    Captured (N d).carrier d (history M p G d) D := by
  let I := fsFrame M.carrier
  have ha' := ZFSet.mem_insert_of_mem d ha
  have ht : D ⊆ a := he.trans targets_sub
  have hd := s.levels.stage ha'
  have had := (s.levels.ordinal (ZFSet.mem_insert _ _)).isTransitive _ ha
  by_contra hn
  have hu := uncovered_of_not_captured hd hD had ht (s.final_same ha') hi hn
  obtain ⟨hm, hf⟩ := s.slot ha (p.disjoint _ hb)
  obtain ⟨K, hk, hsel⟩ := (s.blocks ha hb).selected (s.labels ha) targets_sub
    (s.levels.mono (s.levels.next ha) (ZFSet.mem_insert _ _)) hm hf
    (J := history M p G (insert a a)) fun _ h ↦ square_on (I := I) hb h
  refine hn ⟨_, ha, fun F _ hff ↦ ?_⟩
  obtain ⟨R, hR, hr⟩ := exists_mem_finSubsetsIn (S := {x | x ∈ F ∧ x ∈ a})
    hd (hff.finite.subset fun _ h ↦ h.1) fun _ h ↦ h.2
  obtain ⟨t, htd, htr, htk⟩ := selected_unbounded_of_subset hk (s.levels.ordinal ha')
    (s.course.holds ha').rows targets_sub hDa he hu hR
  have hit := (hsel t (ht htd)).mpr htk
  have same := s.final_same (s.levels.next ha)
  exact ⟨t, htd, (same a (ZFSet.mem_insert _ _) _ (ZFSet.mem_insert_of_mem _ (ht htd))).mp hit,
    fun h ↦ htr ((hr t).mpr ⟨h, ht htd⟩)⟩

theorem captured (ha : a ∈ d) (hb : a ∈ p.block) (he : request M p G a = D)
    (hD : D ∈ (N d).carrier) (hi : ¬ IsFiniteIn (N d).carrier D) :
    Captured (N d).carrier d (history M p G d) D := by
  subst D
  exact s.captured_of_subset ha hb (fun _ h ↦ h) (s.request_mem ha) hD hi

end Along

end TopologyByExample.Forcing.DowCompacta
