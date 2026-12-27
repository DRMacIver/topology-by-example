/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScalePartner
public import TopologyByExample.Spaces.MichaelScaleInitial
public import TopologyByExample.Theorems.MengerNotHurewicz

/-!
# The Menger product theorem for dominating Michael scales

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets MichaelModification SelectionPrinciples CoverGames

namespace Scale

/-- A dominating example can be chosen whenever 𝔟 = 𝔡. -/
def dominating (h : boundingNumber = dominatingNumber) : Scale :=
  let f := exists_increasing_dominating_scale h
  ⟨f.choose, f.choose_spec.1, f.choose_spec.2.1, f.choose_spec.2.2.isUnbounded⟩

/-- Domination for this particular choice of scale. -/
theorem dominates (h : boundingNumber = dominatingNumber) :
    IsDominating (range (dominating h).seq) :=
  (exists_increasing_dominating_scale h).choose_spec.2.2

variable (s : Scale) {Y : Type*} [TopologicalSpace Y]

/-- For a dominating scale, every prescribed sequence of cutoffs is
eventually exceeded by every enumeration on some tail. -/
theorem cofinal (hd : IsDominating (range s.seq)) (g : ℕ → ℕ) :
    ∃ a, ∀ b ≥ a, ∀ᶠ n in atTop, g n < s.seq b n := by
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hd (fun n ↦ g n + 1)
  refine ⟨a, fun b hab ↦ ?_⟩
  rcases hab.eq_or_lt with h | h
  · subst b
    exact ha
  filter_upwards [ha, s.grows a b h] with n hn h'
  exact lt_trans (show g n < s.seq a n from hn) h'

/-- A dominating Michael scale at 𝔟 = ℵ₁ preserves the Menger property in
products. Here it is the second factor which gives frequently many choices,
and the enumerations which eventually meet the required bound. -/
theorem preserves_menger (hb : boundingNumber = ℵ₁) (hd : IsDominating (range s.seq))
    (h : Wins .point .fin .sequence Y) : Wins .point .fin .sequence (s.Space × Y) := by
  classical
  refine menger_except h fun U hu ↦ ?_
  choose B m W hw hy hs using fun n y ↦ Family.patch (A := s.family)
    (U := fun i : U n ↦ i.val) (fun i ↦ (hu n).isOpen _ i.property)
    (s.family.members_cover (hu n)) n y
  obtain ⟨T, ht⟩ := select_often h W hw (fun n y ↦ ⟨y, hy n y⟩)
  obtain ⟨a, ha⟩ := s.cofinal hd (fun n ↦ (T n).sup (m n))
  refine ⟨s.initial a, fun n ↦ (T n).biUnion (B n), s.countable_initial hb a,
    fun p hp y ↦ ?_⟩
  obtain ⟨b, hb, rfl⟩ := (s.split a p).resolve_left hp
  obtain ⟨n, ⟨z, hz, hyz⟩, hn⟩ := ((ht y).and_eventually (ha b hb)).exists
  have hu : m n z < s.seq b n := (Finset.le_sup (f := m n) hz).trans_lt hn
  have hp : truncate (out (s.row b)) (m n z) ∈ supportBound n :=
    truncate_mem_supportBound (rangeCode_sparse_prefix (s.mono b) hu)
  obtain ⟨i, hi, hx⟩ := hs n z y hyz (s.row b) hp
  exact ⟨n, i, Finset.mem_biUnion.mpr ⟨z, hz, hi⟩, hx⟩

end Scale

end TopologyByExample.MichaelScale
