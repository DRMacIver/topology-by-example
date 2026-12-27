/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaProfiles

/-!
# Selecting a countable set that detects all pertinent cutoffs

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type} {P : Set (Piece A)} {C : Set (Label A)}

/-- One witness per relevant piece suffices to detect all its high ranks. -/
theorem detects (hp : P.Countable) (C : Set (Label A)) :
    ∃ K ∈ parts C, ∀ p ∈ P, ∀ d ∈ C, p.1 ≤ rank d → ∃ b ∈ K, p.1 ≤ rank b := by
  let Q := {p ∈ P | ∃ d ∈ C, p.1 ≤ rank d}
  have hq : Q.Countable := hp.mono (sep_subset _ _)
  choose d hd he using fun p : Q ↦ p.property.2
  have : Countable Q := hq.to_subtype
  refine ⟨range d, ⟨countable_range _, range_subset_iff.mpr hd⟩, ?_⟩
  intro p hp' a ha hr
  let q : Q := ⟨p, hp', a, ha, hr⟩
  exact ⟨d q, mem_range_self _, he q⟩

/-- Equality of truncated ranks detects whether a given piece can contain the label. -/
theorem below {θ : Height} (hθ : ∀ p ∈ P, ∀ d ∈ C, p.1 ≤ rank d → p.1 ≤ θ)
    {u b : ℕ → Label A} (hb : range b ⊆ C) (he : clipped θ u = clipped θ b)
    {p : Piece A} (hp : p ∈ P) {i : ℕ} (hu : rank (u i) < p.1) : rank (b i) < p.1 := by
  by_contra! hn
  have h : min (rank (u i)) θ = min (rank (b i)) θ :=
    congrArg Subtype.val (congrFun he i)
  have hle : p.1 ≤ min (rank (b i)) θ := le_min hn (hθ p hp _ (hb (mem_range_self i)) hn)
  exact hu.not_ge ((hle.trans_eq h.symm).trans (min_le_left _ _))

/-- One countable test combines all the available sparsity tests. -/
theorem simultaneous (hp : P.Countable) (hg : ∀ p ∈ P, Good p)
    {b : ℕ → Label A} (hb : ∀ i, Eligible (b i)) :
    ∃ H : Set (Label A), H.Countable ∧ ∀ p ∈ P, ∀ i, rank (b i) < p.1 →
      ∀ d ∈ p.2, Agree (supp d) (supp (b i)) H → d ∈ H := by
  choose! K hk hs using fun p h i hr ↦ (hg p h).2 _ hr (hb i)
  let H := ⋃ p ∈ P, ⋃ i ∈ {i | rank (b i) < p.1}, K p i
  have hc : H.Countable := by
    exact hp.biUnion fun p h ↦ (to_countable _).biUnion fun i hi ↦ hk p h i hi
  refine ⟨H, hc, fun p h i hr d hd ha ↦ ?_⟩
  have hsub : K p i ⊆ H := fun _ ht ↦ mem_iUnion₂.mpr ⟨p, h, mem_iUnion₂.mpr ⟨i, hr, ht⟩⟩
  exact hsub (hs p h i hr d hd (ha.mono hsub))

end TopologyByExample.RankedSigma
