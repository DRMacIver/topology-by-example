/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Embedding
public import TopologyByExample.Theorems.AlphaOverlap.Profile
public import TopologyByExample.Theorems.AlphaPointOverlap

/-!
# Selection on arbitrary hereditary families of overlaps

Label the rows injectively. A finite group with a common point
must have its labels among the permitted faces. Thus a single test
allows the use of any infinite set of labels. Thin the labels for
an upper bound, or embed a given nerve for a lower bound.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {X : Type*} {R : Family} {s : ℕ → Set X} {κ : Ordinal.{0}}

/-- The rows can be labeled injectively so that all finite overlaps
are allowed by R. The labels need not exhaust the natural numbers. -/
def OnFamily (R : Family) (s : ℕ → Set X) : Prop :=
  ∃ b : ℕ → ℕ, Injective b ∧ ∀ F : Finset ℕ, (commonRows s F).Nonempty → R (F.image b)

/-- A rank bound on the allowed family transfers to each permitted array. -/
theorem OnFamily.ranked (h : OnFamily R s) (hr : NerveRank κ R) : Ranked κ s := by
  obtain ⟨b, hb, he⟩ := h
  exact ranked_of_nerve (hr.pullback hb he)

/-- Reindexing by an injection uses a subset of the former labels. -/
theorem OnFamily.reindex (h : OnFamily R s) {c : ℕ → ℕ} (hc : Injective c) :
    OnFamily R (s ∘ c) := by
  obtain ⟨b, hb, he⟩ := h
  refine ⟨b ∘ c, hb.comp hc, ?_⟩
  rintro F ⟨z, hz⟩
  rw [← Finset.image_image]
  refine he _ ⟨z, ?_⟩
  intro i hi
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hi
  exact hz j hj

/-- Every array of rank at most κ can be labeled in a family
persistent at κ. -/
theorem Persistent.onFamily (h : Persistent R κ) (hr : Antitone R)
    (h0 : R ∅) (hs : Ranked κ s) : OnFamily R s := by
  obtain ⟨M, hi, hm⟩ := h
  have he : Antitone (fun F ↦ (commonRows s F).Nonempty) := by
    rintro F G h ⟨z, hz⟩
    exact ⟨z, fun i hi ↦ hz i (h hi)⟩
  obtain ⟨b, hb, -, hh⟩ := hm.embeds hi hr h0 he (ranked_iff_nerve.mp hs)
  exact ⟨b, hb.injective, hh⟩

/-- In the absence of persistence at κ, each permitted array has a
subarray of strictly lower rank. -/
theorem OnFamily.thin (h : OnFamily R s) (hn : ¬ Persistent R κ) :
    ∃ c : ℕ → ℕ, Injective c ∧ ∃ β < κ, Ranked β (s ∘ c) := by
  obtain ⟨b, hb, he⟩ := h
  have hl : ¬ Lower R (range b) κ := fun h ↦ hn ⟨_, infinite_range_of_injective hb, h⟩
  unfold Lower at hl
  push Not at hl
  obtain ⟨N, hN, hi, β, hβ, hr⟩ := hl
  let e := hi.natEmbedding _
  choose c hc using fun i ↦ hN (e i).property
  have hbc : Injective (b ∘ c) := by
    intro i j h
    exact e.injective (Subtype.ext ((hc i).symm.trans (h.trans (hc j))))
  refine ⟨c, fun _ _ h ↦ hbc (congrArg b h), β, hβ, ranked_of_nerve (hr.pullback hbc ?_)⟩
  rintro G ⟨z, hz⟩
  constructor
  · intro n hn
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hn
    exact show b (c i) ∈ N from (hc i).symm ▸ (e i).property
  rw [← Finset.image_image]
  refine he _ ⟨z, ?_⟩
  intro n hn
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hn
  exact hz i hi

variable [TopologicalSpace X] {x : X}

/-- If the array class is thin enough and lower ranks all work,
then the family test succeeds. -/
theorem halfFor_of_not_persistent (hn : ¬ Persistent R κ)
    (h : ∀ β < κ, HalfFor x (Ranked β)) : HalfFor x (OnFamily R) := by
  intro s hs hr
  obtain ⟨c, hc, β, hb, he⟩ := hr.thin hn
  obtain ⟨A, ha, hj⟩ := h β hb _ (hs.reindex c) he
  refine ⟨A, ha, (hj.image hc.injOn).mono ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact hi

/-- Any infinite set all of whose finite subsets are allowed gives
the unrestricted test, equivalent to α₁. -/
theorem HasClique.halfFor_iff (h : HasClique R) : HalfFor x (OnFamily R) ↔ Selects .one x := by
  refine ⟨fun hs ↦ halfFor_pointFinite_iff.mp (hs.mono ?_), fun hs ↦ hs.halfFor⟩
  obtain ⟨M, hi, hm⟩ := h
  let e := hi.natEmbedding _
  refine fun _ _ ↦ ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective, fun F _ ↦ hm _ ?_⟩
  intro n hn
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hn
  exact (e i).property

/-- A point failing α₁ has a critical ordinal. It is the first
failing incidence rank, or ω₁ if compact incidence still works. -/
def Critical (κ : Ordinal.{0}) (x : X) : Prop :=
  FirstFailure κ x ∨ (κ = ω₁ ∧ HalfFor x CompactIncidence ∧ ¬ Selects .one x)

/-- The critical ordinal classifies all hereditary families of
allowed overlaps at once. -/
theorem Critical.test (h : Critical κ x) (hr : Antitone R) (h0 : R ∅) :
    HalfFor x (OnFamily R) ↔ ¬ Persistent R κ := by
  rcases h with h | ⟨rfl, hc, hn⟩
  · exact ⟨fun hp he ↦ h.2 (hp.mono fun _ hs ↦ he.onFamily hr h0 hs),
      fun he ↦ halfFor_of_not_persistent he h.1⟩
  exact ⟨fun hp he ↦ hn (((persistent_omega_one hr h0).mp he).halfFor_iff.mp hp),
    fun he ↦ halfFor_of_not_persistent he (halfFor_compact_iff.mp hc)⟩

/-- Every point failing α₁ has a unique critical ordinal. -/
theorem existsUnique_critical (h : ¬ Selects .one x) : ∃! κ, Critical κ x := by
  by_cases hc : HalfFor x CompactIncidence
  · refine ⟨ω₁, .inr ⟨rfl, hc, h⟩, fun κ hh ↦ ?_⟩
    exact hh.elim (fun hf ↦ (exists_firstFailure.mp ⟨κ, hf⟩ hc).elim) And.left
  obtain ⟨κ, hk⟩ := exists_firstFailure.mpr hc
  exact ⟨κ, .inl hk, fun μ hh ↦ hh.elim (fun hf ↦ hf.unique hk) (fun he ↦ (hc he.2.1).elim)⟩

end TopologyByExample.Alpha.Overlap
