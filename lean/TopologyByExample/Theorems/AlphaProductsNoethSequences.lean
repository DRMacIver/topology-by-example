/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethMaximal
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Finitely many sequences suffice for closures of countable sets

In a Noetherian space with the fourth property in its countable power,
each countable set is covered by finitely many maximal sets of simultaneous
limits and finitely many points. In particular the third property and
countable tightness imply the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Joint

variable {X : Type*} [TopologicalSpace X] [NoetherianSpace X] {S : Set X}

/-- Some maximal set of simultaneous limits contains infinitely many
members of any given infinite subset of S. -/
private theorem infinite_trace (h : Space .four (ℕ → X)) (hs : S.Countable)
    {W : Set X} (hw : W ⊆ S) (hi : W.Infinite) :
    ∃ M, Full S M ∧ (W ∩ M).Infinite := by
  obtain ⟨T, ht, hti, hv⟩ := thin hi
  obtain ⟨M, hm, hf⟩ := extend h hs (ht.trans hw)
    ⟨T, ht.trans hw, hti, fun x hx ↦ hv x (subset_closure hx)⟩
  exact ⟨M, hf, hti.mono (subset_inter ht hm)⟩

/-- Finitely many maximal sets cover S up to finitely many points. -/
theorem finite_cover (h : Space .four (ℕ → X)) (hs : S.Countable) :
    ∃ C : Set (Set X), C.Finite ∧ (∀ M ∈ C, Full S M) ∧ (S \ ⋃₀ C).Finite := by
  classical
  rcases S.finite_or_infinite with hf | hi
  · exact ⟨∅, finite_empty, by simp, hf.subset sdiff_subset⟩
  obtain ⟨M, hm, -⟩ := infinite_trace h hs Subset.rfl hi
  obtain ⟨m, he⟩ := (countable_full h hs).exists_eq_range ⟨M, hm⟩
  by_contra! hn
  let C (n : ℕ) := m '' Iic n
  have hin (n : ℕ) : (S \ ⋃₀ C n).Infinite := by
    apply hn _ ((finite_Iic n).image m)
    intro B hb
    exact (show B ∈ {M | Full S M} by rw [he]; exact image_subset_range _ _ hb)
  obtain ⟨f, hf, hm⟩ := choose_distinct _ hin
  have hs' : range f ⊆ S := range_subset_iff.mpr fun n ↦ (hm n).1
  obtain ⟨B, hb, hbi⟩ := infinite_trace h hs hs' (infinite_range_of_injective hf)
  obtain ⟨n, rfl⟩ := (show B ∈ range m by rw [← he]; exact hb)
  apply hbi
  refine ((finite_Iio n).image f).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact ⟨k, show k < n from lt_of_not_ge fun hnk ↦
    (hm k).2 (mem_sUnion_of_mem hk (mem_image_of_mem m hnk)), rfl⟩

/-- One sequence in S suffices for the whole closure of a maximal
set of simultaneous limits. -/
private theorem Full.sequence {A : Set X} (ha : Full S A) :
    ∃ f : ℕ → X, (∀ n, f n ∈ S) ∧ ∀ x ∈ closure A, Tendsto f atTop (𝓝 x) := by
  obtain ⟨T, ht, hi, he, hv⟩ := ha.trace Subset.rfl ha.prop.2
  obtain ⟨f, hf, hm⟩ := choose_distinct (fun _ ↦ T) fun _ ↦ hi
  have hsub : closure A ⊆ closure T := closure_minimal
    (show A ⊆ closure T by rw [← he]; exact inter_subset_right) isClosed_closure
  refine ⟨f, fun n ↦ ht (hm n), fun x hx ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  intro U hu
  exact mem_cofinite.mpr (((hv x (hsub hx) U hu).preimage hf.injOn).subset
    fun n hn ↦ ⟨hm n, hn⟩)

/-- The limits of finitely many sequences in S cover its entire closure. -/
theorem finite_sequences (h : Space .four (ℕ → X)) (hs : S.Countable) :
    ∃ C : Set (ℕ → X), C.Finite ∧ (∀ f ∈ C, ∀ n, f n ∈ S) ∧
      ∀ x ∈ closure S, ∃ f ∈ C, Tendsto f atTop (𝓝 x) := by
  classical
  obtain ⟨D, hd, hm, hr⟩ := finite_cover h hs
  let E := D ∪ (fun z ↦ ({z} : Set X)) '' (S \ ⋃₀ D)
  have he : E.Finite := hd.union (hr.image _)
  have hsub : S ⊆ ⋃₀ E := by
    intro z hz
    by_cases hn : z ∈ ⋃₀ D
    · exact sUnion_mono (show D ⊆ E from subset_union_left) hn
    exact mem_sUnion.mpr ⟨{z}, .inr ⟨z, ⟨hz, hn⟩, rfl⟩, rfl⟩
  have ex (M : E) : ∃ f : ℕ → X, (∀ n, f n ∈ S) ∧
      ∀ x ∈ closure M.val, Tendsto f atTop (𝓝 x) := by
    rcases M with ⟨M, (hM | ⟨z, hz, rfl⟩)⟩
    · exact (hm M hM).sequence
    refine ⟨fun _ ↦ z, fun _ ↦ hz.1, ?_⟩
    intro x hx
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨y, hy, rfl⟩ := mem_closure_iff_nhds.mp (show x ∈ closure {z} from hx) U hu
    exact Eventually.of_forall fun _ ↦ hy
  choose f hf ht using ex
  have := he.to_subtype
  refine ⟨range f, finite_range _, ?_, fun x hx ↦ ?_⟩
  · rintro _ ⟨M, rfl⟩
    exact hf M
  have hx' := closure_mono hsub hx
  rw [he.closure_sUnion] at hx'
  obtain ⟨M, hM, hxM⟩ := mem_iUnion₂.mp hx'
  exact ⟨_, mem_range_self ⟨M, hM⟩, ht _ x hxM⟩

/-- Countable tightness suffices for Fréchet–Urysohn under the power
hypothesis. -/
theorem frechet_power [CountablyTightSpace X] (h : Space .four (ℕ → X)) :
    FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨S, hs, hc, hx'⟩ := CountablyTightSpace.out A x hx
  obtain ⟨C, -, hf, ht⟩ := finite_sequences h hc
  obtain ⟨f, hfc, hv⟩ := ht x hx'
  exact ⟨f, fun n ↦ hs (hf f hfc n), hv⟩

/-- Noetherian spaces of countable tightness with the third property
are Fréchet–Urysohn. -/
theorem frechet [CountablyTightSpace X] [h : Space .three X] : FrechetUrysohnSpace X :=
  frechet_power (three_four (three_pi fun _ ↦ h))

end TopologyByExample.Alpha.Joint
