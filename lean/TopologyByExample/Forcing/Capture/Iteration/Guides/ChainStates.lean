/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Predicates
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Schedule

/-!
# Countable chains of schemes as states

An auxiliary request for a guide can depend on every previously
accepted scheme. Record the chain up to the present stage. At a
limit take the union, and at a successor append a common refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B I Y C A g : ZFSet.{u}}
  {P : (ZFSet.{u} → Prop) → Prop}

/-- Scheme codes form a definable class on the tests. -/
theorem scheme_def (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) :
    Definable1 V fun g ↦ g ∈ B ∧ Scheme S B P (row g) := by
  have hS := hs.domain
  have hB := hs.tests
  have hX := trans hB F.vertices
  let R (x l : ZFSet.{u}) := ∃ g ∈ B, ∃ t ∈ S, x = ZFSet.pair g t ∧ ∀ u ∈ t, row g u l
  have hr : Definable2 V R := by unfold R row; zfdef
  have hp := hi.definable (trans hB hP.letters) hr
  have hd : Definable1 V fun g ↦ g ∈ B ∧ ∀ t ∈ S, t ∉ X → P (R (ZFSet.pair g t)) := by
    zfdef [hp]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun hg ↦ ?_
  constructor
  · intro h
    refine ⟨binary_row F.alg hg, fun t ht ↦ ?_⟩
    have hm := ht.mem F.alg.toDomain
    refine hP.mono (h t hm ((F.small hm).mp ht)) ?_
    rintro _ _ ⟨g, _, s, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  exact fun h t ht hh ↦ hP.mono (h.joint t ((F.small ht).mpr hh)) fun _ _ hp ↦
    ⟨_, hg, _, ht, rfl, hp⟩

namespace Chain

/-- The states in a guide construction on a fixed alphabet. -/
def states (V : Set ZFSet.{u}) [TransitiveModel V] (S B : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (Y : ZFSet.{u}) :=
  ZFSet.sep (fun C ↦ IsCountableIn V C ∧ Chain S B P C Y) (powersetIn V B)

theorem states_mem (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) : states V S B P Y ∈ V := by
  have hω := omega_mem (M := V)
  have hg := scheme_def F hs hP hi
  have hr := stronger_def hs.domain (trans hs.tests hP.letters)
  have hd : Definable1 V fun C ↦ IsCountableIn V C ∧
      (∀ g ∈ C, g ∈ B ∧ Scheme S B P (row g)) ∧
      Capture.Comparable (fun b g ↦ Stronger S b g Y) C ∧ C ≠ ∅ := by
    unfold IsCountableIn Capture.Comparable
    zfdef [hg, hr, PartitionForcing.definable_hasInjectionIn (V := V)]
  refine sep_mem_of_definable (hd.of_iff fun _ _ ↦ and_congr_right fun _ ↦ ?_)
    (powersetIn_mem hs.tests)
  refine ⟨fun ⟨hv, hc, he⟩ ↦ ⟨fun _ h ↦ (hv _ h).1, fun _ h ↦ (hv _ h).2, hc,
    (ZFSet.eq_empty_or_nonempty _).resolve_left he⟩, fun h ↦
      ⟨fun g hg ↦ ⟨h.sub hg, h.valid g hg⟩, h.comp, fun he ↦ ?_⟩⟩
  obtain ⟨g, hg⟩ := h.exists_mem
  exact ZFSet.notMem_empty _ (he ▸ hg)

theorem state_iff (hs : Stored V S B) :
    C ∈ states V S B P Y ↔ C ∈ V ∧ IsCountableIn V C ∧ Chain S B P C Y := by
  rw [states, ZFSet.mem_sep, mem_powersetIn hs.tests]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.2.sub⟩, h.2⟩⟩

theorem singleton_state (hs : Stored V S B) (hg : g ∈ B) (hv : Scheme S B P (row g)) :
    ({g} : ZFSet.{u}) ∈ states V S B P Y := by
  have hm := trans hs.tests hg
  refine (state_iff hs).mpr ⟨singleton_mem hm, isCountableIn_singleton hm, ?_, ?_, ?_,
    g, ZFSet.mem_singleton.mpr rfl⟩
  · exact fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hg
  · exact fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hv
  intro a ha b hb
  rw [ZFSet.mem_singleton.mp ha, ZFSet.mem_singleton.mp hb]
  exact .inl fun u hu ↦ ⟨u, hu, fun _ _ ↦ id⟩

/-- Adjoin a common refinement. -/
theorem extend_state (hs : Stored V S B) (hc : C ∈ states V S B P Y)
    (hg : g ∈ B) (hv : Scheme S B P (row g)) (he : ∀ b ∈ C, Stronger S g b Y) :
    insert g C ∈ states V S B P Y := by
  obtain ⟨hC, ht, h⟩ := (state_iff hs).mp hc
  have hm := trans hs.tests hg
  refine (state_iff hs).mpr ⟨insert_mem hm hC, isCountableIn_insert hm hC ht, ?_, ?_, ?_,
    g, ZFSet.mem_insert _ _⟩
  · exact fun _ ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (fun h ↦ h.symm ▸ hg) (fun h' ↦ h.sub h')
  · exact fun _ ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (fun h ↦ h.symm ▸ hv) (h.valid _)
  intro a ha b hb
  rcases ZFSet.mem_insert_iff.mp ha with rfl | ha' <;>
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hb'
  · exact .inl fun u hu ↦ ⟨u, hu, fun _ _ ↦ id⟩
  · exact .inl (he _ hb')
  · exact .inr (he _ ha')
  exact h.comp _ ha' _ hb'

/-- An increasing union of nonempty chains is a chain. -/
theorem union_of_states (hs : Stored V S B) (hne : ∃ i, i ∈ A)
    (ha : A ⊆ states V S B P Y) (he : Capture.Comparable (· ⊆ ·) A) :
    Chain S B P (ZFSet.sUnion A) Y := by
  have hc {i} (hi : i ∈ A) := ((state_iff hs).mp (ha hi)).2.2
  constructor
  · intro g hg
    obtain ⟨i, hi, hg⟩ := ZFSet.mem_sUnion.mp hg
    exact (hc hi).sub hg
  · intro g hg
    obtain ⟨i, hi, hg⟩ := ZFSet.mem_sUnion.mp hg
    exact (hc hi).valid _ hg
  · intro g hg b hb
    obtain ⟨i, hi, hg⟩ := ZFSet.mem_sUnion.mp hg
    obtain ⟨j, hj, hb⟩ := ZFSet.mem_sUnion.mp hb
    exact (he i hi j hj).elim (fun h ↦ (hc hj).comp _ (h hg) _ hb)
      fun h ↦ (hc hi).comp _ hg _ (h hb)
  obtain ⟨i, hi⟩ := hne
  obtain ⟨g, hg⟩ := (hc hi).exists_mem
  exact ⟨_, ZFSet.mem_sUnion.mpr ⟨i, hi, hg⟩⟩

/-- Countable increasing unions of states are states. -/
theorem union_state (hs : Stored V S B) (hA : A ∈ V) (ht : IsCountableIn V A)
    (hne : ∃ i, i ∈ A) (ha : A ⊆ states V S B P Y) (he : Capture.Comparable (· ⊆ ·) A) :
    ZFSet.sUnion A ∈ states V S B P Y :=
  (state_iff hs).mpr ⟨sUnion_mem hA, isCountableIn_sUnion_of_isCountableIn hA ht
    (fun _ hi ↦ ((state_iff hs).mp (ha hi)).2.1), union_of_states hs hne ha he⟩

end Chain

end TopologyByExample.Forcing.Capture.Trace
