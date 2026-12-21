/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankLabels
import TopologyByExample.Theorems.RankErase
import TopologyByExample.Theorems.RankSweep
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Contracting charts and compact subsets of words with bounded ranks

Inside a chart erase the initial segment before the first prescribed
entry, then contract in the resulting level. For a compact subset the
levels are bounded, so we can move into a chart with one extra rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RankLabels

variable {G : Type} {K : Set (Total G)}

private theorem le_test {x : Total G} {m n : ℕ} {g : G}
    (h : Valid x.val m) (he : x.val n = some g) : m ≤ n :=
  le_of_not_gt fun hn ↦ Option.some_ne_none g (he.symm.trans (h.1 _ hn))

private def dropBefore (m : ℕ) (h : ∀ x : K, Valid (erase m x.val.val) m) :
    C(K, Total G) where
  toFun x := ⟨erase m x.val.val, m, h x⟩
  continuous_toFun := by
    apply continuous_word
    intro n g
    change IsOpen {x : K | erase m x.val.val n = some g}
    by_cases hn : m ≤ n
    · simp only [erase, hn, ↓reduceIte]
      exact (open_slice n g).preimage continuous_subtypeVal
    simp [erase, hn]

private theorem drop_spec (m : ℕ) (h : ∀ x : K, Valid (erase m x.val.val) m) (x : K) :
    x.val ⤳ dropBefore m h x := by
  refine specializes_iff.mpr fun n g hn ↦ ?_
  change erase m x.val.val n = some g at hn
  unfold erase at hn
  split at hn
  · exact hn
  contradiction

/-- Every nonempty chart prescribing a label contracts within itself. -/
theorem tiny : Tiny G := by
  intro T a ht hn
  let m := T.min' ht
  have hm : m ∈ T := T.min'_mem ht
  have hmin : ∀ i ∈ T, m ≤ i := fun i hi ↦ T.min'_le i hi
  have h (x : chart T a) : Valid (erase m x.val.val) m := by
    obtain ⟨k, hk⟩ := x.val.property
    exact hk.erase_of_le (le_test hk (x.property m hm))
  let S := {x : Total G | x ∈ chart T a ∧ Valid x.val m}
  have hS (x : chart T a) : dropBefore m h x ∈ S := by
    refine ⟨fun n hc ↦ ?_, h x⟩
    exact (ite_eq_left (hmin n hc)).trans (x.property n hc)
  let f : C(chart T a, S) := ⟨fun x ↦ ⟨_, hS x⟩, (dropBefore m h).continuous.subtype_mk _⟩
  have hne : S.Nonempty := hn.elim fun x hx ↦ ⟨_, hS ⟨x, hx⟩⟩
  have hs := sweep T a m hm hmin (S := S) (fun _ hx ↦ hx) hne
  obtain ⟨p, hp⟩ := hs.comp_left f
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨p, ContinuousMap.Homotopic.trans ?_ hp⟩
  apply SpecializationContractions.homotopic_of_specializes
  exact fun x ↦ (subtype_specializes_iff _ _).mpr (drop_spec m h x)

private theorem bounded (hk : IsCompact K) :
    ∃ M : ℕ, ∀ x : K, ∃ m ≤ M, Valid x.val.val m := by
  let U (i : ℕ) := ⋃ n ≤ i, ⋃ g : G, slice n g
  have hu (i) : IsOpen (U i) :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion (open_slice n)
  have hm : Monotone U := by
    intro i j hij x hx
    obtain ⟨n, hn, hg⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨n, hn.trans hij, hg⟩
  have hc : K ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨n, g, h⟩ := tail x
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, mem_iUnion.mpr ⟨g, h _ le_rfl⟩⟩⟩
  obtain ⟨M, hM⟩ := hk.elim_directed_cover U hu hc hm.directed_le
  refine ⟨M, fun x ↦ ?_⟩
  obtain ⟨n, hn, ht⟩ := mem_iUnion₂.mp (hM x.property)
  obtain ⟨g, hg⟩ := mem_iUnion.mp ht
  obtain ⟨m, h⟩ := x.val.property
  exact ⟨m, (le_test h hg).trans hn, h⟩

private def anchor (m : ℕ) (g : G) (h : ∀ x : K, Valid (insertAt m g x.val.val) m) :
    C(K, Total G) where
  toFun x := ⟨insertAt m g x.val.val, m, h x⟩
  continuous_toFun := by
    apply continuous_word
    intro n a
    change IsOpen {x : K | insertAt m g x.val.val n = some a}
    rcases lt_trichotomy n m with hn | rfl | hn
    · simp [insertAt, erase, hn.ne, show ¬m + 1 ≤ n by omega]
    · by_cases hga : g = a <;> simp [insertAt, hga]
    simp only [insertAt, hn.ne', ↓reduceIte, erase, show m + 1 ≤ n from hn]
    exact (open_slice n a).preimage continuous_subtypeVal

/-- With a spare rank, insert a fixed label and contract in its chart. -/
theorem nullhomotopic [One G] (hk : IsCompact K) :
    (ContinuousMap.subtypeVal K).Nullhomotopic := by
  obtain ⟨M, hM⟩ := bounded hk
  let m := M + 1
  have he (x : K) : Valid (erase (m + 1) x.val.val) (m + 1) := by
    obtain ⟨k, hk, h⟩ := hM x
    exact h.erase_of_le (hk.trans (Nat.le_add_right M 2))
  have hi (x : K) : Valid (insertAt m 1 x.val.val) m := by
    obtain ⟨k, hk, h⟩ := hM x
    exact h.insert_of_lt (Nat.lt_succ_of_le hk) _
  let A := chart {m} (fun _ ↦ (1 : G))
  have hA : A.Nonempty := ⟨point m 1, by simp [A, chart]⟩
  have : ContractibleSpace A := tiny _ _ (Finset.singleton_nonempty m) hA
  have ha (x : K) : anchor m 1 hi x ∈ A := by
    intro i h
    obtain rfl := Finset.mem_singleton.mp h
    simp [anchor, insertAt]
  let f : C(K, A) := ⟨fun x ↦ ⟨_, ha x⟩, (anchor m 1 hi).continuous.subtype_mk _⟩
  have hs : (anchor m 1 hi).Homotopic (dropBefore (m + 1) he) := by
    apply SpecializationContractions.homotopic_of_specializes
    intro x
    refine specializes_iff.mpr fun n g hn ↦ ?_
    change erase (m + 1) x.val.val n = some g at hn
    change insertAt m 1 x.val.val n = some g
    by_cases hnm : n = m
    · simp [erase, hnm] at hn
    exact (ite_eq_right hnm).trans hn
  obtain ⟨p, hp⟩ := ((id_nullhomotopic A).comp_left f).comp_right (ContinuousMap.subtypeVal A)
  exact ⟨p, (SpecializationContractions.homotopic_of_specializes (drop_spec (m + 1) he)).trans
    (hs.symm.trans hp)⟩

end TopologyByExample.RankLabels
