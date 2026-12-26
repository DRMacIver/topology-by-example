/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.NyikosExtensions.Ambient
public import TopologyByExample.Theorems.NyikosExtensions.Basic

/-!
# Choosing neighbourhoods for a countably compact extension

The bounding number permits a common choice of thresholds for small families
of eventually satisfied requirements. Families of traces refining the filters
of the points give a weight bound for intermediate spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics OpenProblems

/-- Simultaneous eventual choice below the bounding number. -/
theorem eventual_choice {ι : Type} (hi : #ι < boundingNumber)
    (P : ι → ℕ → ℕ → Prop) (h : ∀ i, ∀ᶠ n in atTop, ∀ᶠ k in atTop, P i n k) :
    ∃ f : ℕ → ℕ, ∀ i, ∀ᶠ n in atTop, P i n (f n) := by
  have h' (i : ι) (n : ℕ) :
      ∃ b, (∀ᶠ k in atTop, P i n k) → ∀ k ≥ b, P i n k := by
    by_cases he : ∀ᶠ k in atTop, P i n k
    · obtain ⟨b, hb⟩ := eventually_atTop.mp he
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨0, fun h ↦ (he h).elim⟩
  choose b hb using h'
  obtain ⟨f, hf⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt hi : #(range b) < _)
  exact ⟨f, fun i ↦ ((h i).and (hf _ (mem_range_self i))).mono fun n hn ↦
    hb i n hn.1 _ hn.2⟩

namespace Point

variable {X : Type} [TopologicalSpace X]

/-- Each decreasing sequence of nonempty open sets defines a point. -/
theorem exists_of_nested (A : ℕ → Set X) (ho : ∀ i, IsOpen (A i))
    (hn : ∀ i, (A i).Nonempty) (ha : Antitone A) :
    ∃ p : Point X, ∀ U : Set X, U ∈ p.F ↔ ∃ i, A i ⊆ U := by
  have hb : Filter.IsBasis (fun _ ↦ True) A :=
    ⟨⟨0, trivial⟩, fun {i j} _ _ ↦ ⟨max i j, trivial,
      subset_inter (ha (le_max_left _ _)) (ha (le_max_right _ _))⟩⟩
  have hi {U : Set X} (h : U ∈ hb.filter) : interior U ∈ hb.filter := by
    obtain ⟨i, -, hs⟩ := hb.mem_filter_iff.mp h
    exact hb.mem_filter_iff.mpr ⟨i, trivial, interior_maximal hs (ho i)⟩
  refine ⟨⟨hb.filter, hb.hasBasis.neBot_iff.mpr (fun {_} _ ↦ hn _),
    hb.hasBasis.isCountablyGenerated, hi⟩, ?_⟩
  intro U
  change U ∈ hb.filter ↔ _
  simp only [hb.mem_filter_iff, true_and]

/-- An indexed family refining all point filters gives a bound on weight. -/
theorem weight_le {Y : Set (Point X)} {ι : Type} (A : ι → Set X)
    (h : ∀ p ∈ Y, ∀ U ∈ p.F, ∃ i, A i ∈ p.F ∧ A i ⊆ U) :
    topWeight Y ≤ #ι := by
  let B (i : ι) : Set Y := Subtype.val ⁻¹' patch (A i)
  suffices hb : IsTopologicalBasis (range B) from (topWeight_le hb).trans mk_range_le
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨i, rfl⟩
    exact (isOpen_patch _).preimage continuous_subtypeVal
  · intro p V hv ho
    obtain ⟨U, hu, hs⟩ := (subtype_basis p).mem_iff.mp (ho.mem_nhds hv)
    obtain ⟨i, hi, ht⟩ := h p p.property _ hu
    exact ⟨_, mem_range_self i, hi, (preimage_mono (patch_mono ht)).trans hs⟩

/-- Failure to be a cluster point provides a patch eventually avoided. -/
theorem exists_patch_avoided {p : Point X} {u : ℕ → Point X}
    (h : ¬ MapClusterPt p atTop u) :
    ∃ U ∈ p.F, ∀ᶠ n in atTop, U ∉ (u n).F := by
  rw [(nhds_basis p).mapClusterPt_iff_frequently] at h
  push Not at h
  exact h

end Point

end TopologyByExample.Nyikos
