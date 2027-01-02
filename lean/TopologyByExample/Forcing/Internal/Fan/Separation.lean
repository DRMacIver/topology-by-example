/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Fan.Clopen
public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Forcing.Cardinals.CountableGeneration
import TopologyByExample.Forcing.Definability.Choice

/-!
# Separation and the Corson family for the fan

The point-countable separating family consists of clopen cones. Complete
normality also has an explicit construction. Each centre claims its own
branch, and infinity claims branches missing the opposite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Fan

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A E D x y p q U V : ZFSet.{u}}

theorem hausdorff (ha : A ∈ M) : Hausdorff (carrier A) (opens M A) := by
  intro p hp q hq hne
  obtain ⟨i, hi, h⟩ := separating hp hq hne
  obtain ⟨hu, hv⟩ := clopen ha hi
  rcases h with ⟨h, hn⟩ | ⟨h, hn⟩
  · exact ⟨_, hu, h, _, hv, ZFSet.mem_sdiff.mpr ⟨hq, hn⟩,
      fun _ h k ↦ (ZFSet.mem_sdiff.mp k).2 h⟩
  exact ⟨_, hv, ZFSet.mem_sdiff.mpr ⟨hp, hn⟩, _, hu, h, fun _ k ↦ (ZFSet.mem_sdiff.mp k).2⟩

theorem corson (ha : A ∈ M) : HasCorsonFamily M (carrier A) (opens M A) := by
  have ht := total_mem ha
  have hc := carrier_mem ha
  obtain ⟨f, hf, hfn, he⟩ := exists_graph_of_definable ht (powersetIn_mem hc)
    (P := fun p C ↦ C = cone A p) (by unfold cone centre; zfdef) (fun _ hp ↦
      ⟨_, (mem_powersetIn hc).mpr ⟨trans (opens_mem ha) (clopen ha hp).1,
        (topology ha).subset (clopen ha hp).1⟩, rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  have hm := (mem_funsIn ht (powersetIn_mem hc)).mpr ⟨hf, hfn⟩
  refine ⟨_, ht, f, hm, f, hm, ?_, ?_, ?_⟩
  · intro i hi
    rw [he _ hi]
    exact ⟨(clopen ha hi).2, (clopen ha hi).1, fun _ h ↦ h⟩
  · intro p hp
    rcases mem_carrier.mp hp with rfl | hp
    · exact ⟨∅, (mem_powersetIn ht).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩,
        isCountableIn_of_isFiniteIn (empty_mem M) isFiniteIn_empty, fun i hi h ↦ by
          rw [he _ hi] at h
          exact (empty_notMem_total A (mem_cone.mp h).1).elim⟩
    obtain ⟨E, hE, hpE⟩ := mem_total.mp hp
    have hk := branch_sub hE (centre_mem E)
    have hm := trans ht hp
    have hn := trans ht hk
    refine ⟨{p, centre E}, (mem_powersetIn ht).mpr ⟨insert_mem hm (singleton_mem hn), ?_⟩,
      isCountableIn_upair hm hn, fun i hi h ↦ ?_⟩
    · intro i hi
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hh
      · exact hp
      exact (ZFSet.mem_singleton.mp hh).symm ▸ hk
    rw [he _ hi] at h
    rcases (mem_cone.mp h).2 with rfl | h
    · exact ZFSet.mem_insert _ _
    rw [left_of_mem hpE] at h
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr h)
  intro p hp q hq hne
  obtain ⟨i, hi, hh⟩ := separating hp hq hne
  exact ⟨i, hi, by rw [he _ hi]; exact hh⟩

/-- The branch is allocated to S by its centre or by the point at infinity. -/
def claims (S T E : ZFSet.{u}) : Prop :=
  centre E ∈ S ∨ (∅ ∈ S ∧ ∀ p ∈ branch E, p ∉ T)

/-- Enlarge S along the branches it claims while avoiding T. -/
def region (A S T : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ p ∈ S ∨ p ∉ T ∧ ∃ E ∈ A, p ∈ branch E ∧ claims S T E) (carrier A)

variable {S T : ZFSet.{u}}

theorem region_mem (ha : A ∈ M) (hs : S ∈ M) (ht : T ∈ M) : region A S T ∈ M := by
  unfold region claims branch centre tip
  in_model [carrier_mem ha]

theorem region_sub (hs : S ⊆ carrier A) : S ⊆ region A S T :=
  fun _ h ↦ ZFSet.mem_sep.mpr ⟨hs h, .inl h⟩

theorem in_region (he : E ∈ A) (hp : p ∈ branch E) (h : claims S T E) (hn : p ∉ T) :
    p ∈ region A S T :=
  ZFSet.mem_sep.mpr ⟨total_sub _ (branch_sub he hp), .inr ⟨hn, E, he, hp, h⟩⟩

theorem region_open (ha : A ∈ M) (hs : S ∈ M) (ht : T ∈ M)
    (hn : ∀ p ∈ S, ¬ Adherent (opens M A) T p) : region A S T ∈ opens M A := by
  unfold Adherent at hn
  push Not at hn
  refine (mem_opens ha).mpr ⟨region_mem ha hs ht, ZFSet.sep_subset, ?_, ?_⟩
  · intro h
    have he : ∅ ∈ S := (ZFSet.mem_sep.mp h).2.resolve_right fun ⟨_, _, _, hp, _⟩ ↦
      ne_empty_of_mem hp rfl
    obtain ⟨U, hu, hx, hd⟩ := hn _ he
    apply (((mem_opens ha).mp hu).2.2.1 hx).mono
    intro E hE hs
    have hm : ∀ p ∈ branch E, p ∉ T := fun p hp h ↦ hd p h (hs hp)
    exact fun _ hp ↦ in_region hE hp (.inr ⟨he, hm⟩) (hm _ hp)
  intro E hE h
  have hc : claims S T E := by
    rcases (ZFSet.mem_sep.mp h).2 with h | ⟨_, D, _, hx, h⟩
    · exact .inl h
    exact (same_branch hx (centre_mem E)) ▸ h
  rcases hc with h | h
  · obtain ⟨U, hu, hx, hd⟩ := hn _ h
    exact (((mem_opens ha).mp hu).2.2.2 E hE hx).mono fun _ hy h' ↦
      in_region hE (tip_mem hy) (.inl h) fun ht ↦ hd _ ht h'
  exact .of_all (trans ha hE) fun _ hy ↦
    in_region hE (tip_mem hy) (.inr h) (h.2 _ (tip_mem hy))

theorem completelyNormal (ha : A ∈ M) : CompletelyNormal M (carrier A) (opens M A) := by
  intro S hs T ht hts hst
  obtain ⟨hm, hs⟩ := (mem_powersetIn (carrier_mem ha)).mp hs
  obtain ⟨hn, ht⟩ := (mem_powersetIn (carrier_mem ha)).mp ht
  have dis : ∀ p ∈ S, p ∉ T := fun p hp h ↦ hst _ hp fun _ _ hx ↦ ⟨p, h, hx⟩
  refine ⟨_, region_open ha hm hn hst, _, region_open ha hn hm hts,
    region_sub hs, region_sub ht, fun p hp hq ↦ ?_⟩
  rcases (ZFSet.mem_sep.mp hp).2 with hp | ⟨hn, E, _, hp, h⟩
  · exact (ZFSet.mem_sep.mp hq).2.elim (dis p hp) (fun hh ↦ hh.1 hp)
  obtain ⟨_, D, _, hq, h'⟩ := (ZFSet.mem_sep.mp hq).2.resolve_left hn
  obtain rfl := same_branch hp hq
  rcases h with h | h <;> rcases h' with h' | h'
  · exact dis _ h h'
  · exact h'.2 _ (centre_mem _) h
  · exact h.2 _ (centre_mem _) h'
  · exact dis _ h.1 h'.1

end TopologyByExample.Forcing.Internal.Fan
