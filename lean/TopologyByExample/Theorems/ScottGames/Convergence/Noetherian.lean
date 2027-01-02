/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Finite
public import TopologyByExample.Theorems.LeafBundle011
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems

/-!
# Countable tightness and character in Noetherian Scott spaces

Finite intersections of principal ideals record every trace of a principal
upper set. A countable supply of witnesses to non-neighbourhoods then
suffices to recover the whole local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

variable {X : Type*} [TopologicalSpace X]

/-- The upper bounds of the common predecessors of a finite set T. -/
def hull (T : Set X) : Set X :=
  {y | ∀ a, (∀ d ∈ T, SpecLE a d) → SpecLE a y}

/-- All finite families of finite subsets of D. -/
def families (D : Set X) := {E : Set (Set X) | E.Finite ∧ E ⊆ {T | T.Finite ∧ T ⊆ D}}

/-- A finite union of hulls. -/
def envelope (E : Set (Set X)) := ⋃ T ∈ E, hull T

omit [TopologicalSpace X] in
theorem countable_families {D : Set X} (hd : D.Countable) : (families D).Countable :=
  countable_ofPred_finite_subset (countable_ofPred_finite_subset hd)

/-- Noetherianity makes the common-predecessor test finitary. -/
theorem finite_trace [NoetherianSpace X] (D : Set X) (a : X) :
    ∃ T : Set X, T.Finite ∧ T ⊆ D ∧
      D ∩ saturation {a} ⊆ hull T ∧ hull T ⊆ saturation {a} := by
  let B := D ∩ saturation {a}
  let O (d : X) := (closure {d})ᶜ
  let U := ⋃ d ∈ B, O d
  obtain ⟨T, ht, hf, hs⟩ := (NoetherianSpace.isCompact U).elim_finite_subcover_image
    (b := B) (c := O) (fun _ _ ↦ isClosed_closure.isOpen_compl) Subset.rfl
  refine ⟨T, hf, ht.trans inter_subset_left, fun d hd b hb ↦ ?_, fun d hd ↦ ?_⟩
  · by_contra hn
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨d, hd, hn⟩))
    exact he (hb y hy)
  rw [saturation_singleton_eq]
  exact hd a fun y hy ↦ by simpa only [saturation_singleton_eq, mem_ofPred_eq] using (ht hy).2

theorem sandwich [NoetherianSpace X] (D : Set X) {U : Set X} {F : Set X}
    (hf : F.Finite) (hs : F ⊆ U) (ho : IsOpen U) (he : U ⊆ saturation F) :
    ∃ E ∈ families D, U ∩ D ⊆ envelope E ∧ envelope E ⊆ U := by
  choose T ht htd h1 h2 using finite_trace D
  refine ⟨T '' F, ⟨hf.image _, ?_⟩, ?_, ?_⟩
  · rintro _ ⟨a, _, rfl⟩
    exact ⟨ht a, htd a⟩
  · intro y hy
    obtain ⟨a, ha, hay⟩ := mem_saturation_iff.mp (he hy.1)
    exact mem_iUnion₂.mpr ⟨T a, mem_image_of_mem _ ha, h1 a
      ⟨hy.2, mem_saturation_iff.mpr ⟨a, mem_singleton _, hay⟩⟩⟩
  intro y hy
  obtain ⟨_, ⟨a, ha, rfl⟩, he'⟩ := mem_iUnion₂.mp hy
  exact h2 a he' U ⟨ho, singleton_subset_iff.mpr (hs ha)⟩

omit [TopologicalSpace X] in
/-- Close a countable set under countable witnesses for all finite
families of finite subsets. -/
theorem witness_pool (w : Set (Set X) → Set X) (hw : ∀ E, (w E).Countable) :
    ∃ D : Set X, D.Countable ∧ ∀ E ∈ families D, w E ⊆ D := by
  let step (D : Set X) := D ∪ ⋃ E ∈ families D, w E
  let L : ℕ → Set X := Nat.rec ∅ fun _ D ↦ step D
  have hm : Monotone L := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n : ℕ) : (L n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((countable_families ih).biUnion fun _ _ ↦ hw _)
  refine ⟨⋃ n, L n, countable_iUnion hc, fun E he ↦ ?_⟩
  have hf : (⋃₀ E).Finite := he.1.sUnion fun t h ↦ (he.2 h).1
  have hs : ⋃₀ E ⊆ ⋃₀ range L := by
    rw [sUnion_range]
    exact sUnion_subset fun _ h ↦ (he.2 h).2
  have hd : DirectedOn (· ⊆ ·) (range L) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (max m n), hm (le_max_left _ _), hm (le_max_right _ _)⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
    hd.exists_mem_subset_of_finite_of_subset_sUnion (range_nonempty L) hf hs
  have hi : E ∈ families (L n) :=
    ⟨he.1, fun _ h ↦ ⟨(he.2 h).1, (subset_sUnion_of_mem h).trans hn⟩⟩
  exact fun _ h ↦ mem_iUnion.mpr ⟨n+1, Or.inr (mem_iUnion₂.mpr ⟨E, hi, h⟩)⟩

/-- Only the tightness at the named point is needed. -/
theorem first_at [ScottTopologySpace X] [NoetherianSpace X] (x : X)
    (ht : ∀ S : Set X, x ∈ closure S → ∃ C ⊆ S, C.Countable ∧ x ∈ closure C) :
    (𝓝 x).IsCountablyGenerated := by
  classical
  have choose_w (E : Set (Set X)) : ∃ C : Set X, C.Countable ∧ C ⊆ (envelope E)ᶜ ∧
      (envelope E ∉ 𝓝 x → x ∈ closure C) := by
    by_cases h : envelope E ∈ 𝓝 x
    · exact ⟨∅, countable_empty, empty_subset _, fun he ↦ (he h).elim⟩
    have he : x ∈ closure (envelope E)ᶜ := by
      rw [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
      exact h
    obtain ⟨C, hs, hc, hx⟩ := ht _ he
    exact ⟨C, hc, hs, fun _ ↦ hx⟩
  choose w hw hs hx using choose_w
  obtain ⟨D, hd, h⟩ := witness_pool w hw
  have := (countable_families hd).to_subtype
  suffices (𝓝 x).HasBasis (fun E : families D ↦ envelope E.val ∈ 𝓝 x)
      (fun E ↦ envelope E.val) from this.isCountablyGenerated
  rw [hasBasis_iff]
  refine fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hm, he⟩ ↦ mem_of_superset hm he⟩
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hc, he⟩ := finite_generators (NoetherianSpace.isCompact V) ho
  obtain ⟨E, hE, h1, h2⟩ := sandwich D hc hf ho he
  refine ⟨⟨E, hE⟩, ?_, h2.trans hv⟩
  by_contra hn
  obtain ⟨y, hy', hyw⟩ := mem_closure_iff.mp (hx E hn) V ho hy
  exact hs E hyw (h1 ⟨hy', h E hE hyw⟩)

theorem first_noetherian [ScottTopologySpace X] [NoetherianSpace X] [CountablyTightSpace X] :
    FirstCountableTopology X := ⟨fun x ↦ first_at x fun S ↦ CountablyTightSpace.out S x⟩

theorem countable_dcpo [ScottTopologySpace X] [DSpace X] [NoetherianSpace X]
    [CountablyTightSpace X] : Countable X := by
  have := first_noetherian (X := X)
  have := SecondScott.soberSpace_of_noetherian (X := X)
  exact countable_of_noetherian_of_sober_of_firstCountable

end TopologyByExample.ScottGame.Convergence
