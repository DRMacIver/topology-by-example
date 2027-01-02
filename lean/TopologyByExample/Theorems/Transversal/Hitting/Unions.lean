/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Closed
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import Mathlib.Tactic.TypeStar

/-!
# Cofinite capture as a directed union of bipolar ideals

For a fixed choice of tails the sets of labels on which their literal
union converges form a bipolar ideal. By thinning the rows we can
increase fewer than 𝔟 of these ideals simultaneously. The argument tags
each point by its label and works even with arbitrary overlaps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

variable {X : Type*} [TopologicalSpace X] {x : X} {s t : ℕ → Set X}

/-- The label sets on which the union of the given rows already converges. -/
def unionIdeal (x : X) (s : ℕ → Set X) : Set (Set ℕ) :=
  {J | Converges x (⋃ n ∈ J, s n)}

/-- Any set of labels on which the union fails to converge contains an infinite
set orthogonal to every successful set of labels. The rows may overlap. -/
theorem unionIdeal.bipolar (hs : ∀ n, Converges x (s n)) : Bipolar (unionIdeal x s) := by
  classical
  refine Subset.antisymm (fun J hj ↦ ?_) (subset_bipolar _)
  intro U hu
  let D := (⋃ n ∈ J, s n) \ U
  choose! f hf hf' using fun y (hy : y ∈ D) ↦ mem_iUnion₂.mp hy.1
  have hr : f '' D ∈ orth (unionIdeal x s) := by
    intro B hb
    refine ((hb _ hu).image f).subset ?_
    rintro i ⟨⟨y, hy, rfl⟩, hi⟩
    exact ⟨y, ⟨mem_iUnion₂.mpr ⟨_, hi, hf' y hy⟩, hy.2⟩, rfl⟩
  apply ((hj _ hr).biUnion (t := fun n ↦ s n \ U) fun n _ ↦ hs n U hu).subset
  exact fun y hy ↦ mem_iUnion₂.mpr ⟨f y, ⟨hf y hy, mem_image_of_mem _ hy⟩, hf' y hy, hy.2⟩

/-- Every union of cofinite thinnings captures the corresponding original rows. -/
theorem unionIdeal.subset (ht : ∀ n, (s n \ t n).Finite) :
    unionIdeal x t ⊆ rowIdeal .cofinite x s := by
  intro J hj
  exact ⟨_, hj, fun n hn ↦ (ht n).subset (sdiff_subset_sdiff Subset.rfl
    (subset_iUnion₂ (s := fun n _ ↦ t n) n hn))⟩

/-- Each successful set of labels admits a literal union after a cofinite thinning. -/
theorem rowIdeal.mem_cofinite_iff {J : Set ℕ} :
    J ∈ rowIdeal .cofinite x s ↔ ∃ t : ℕ → Set X,
      (∀ n, t n ⊆ s n) ∧ (∀ n, (s n \ t n).Finite) ∧ J ∈ unionIdeal x t := by
  classical
  constructor
  · rintro ⟨A, ha, h⟩
    let t n := {z ∈ s n | n ∈ J → z ∈ A}
    refine ⟨t, fun _ ↦ sep_subset _ _, fun n ↦ ?_, ha.subset ?_⟩
    · by_cases hn : n ∈ J
      · exact (show (s n \ A).Finite from h n hn).subset
          fun _ hz ↦ ⟨hz.1, fun hm ↦ hz.2 ⟨hz.1, fun _ ↦ hm⟩⟩
      exact finite_empty.subset fun _ hz ↦ (hz.2 ⟨hz.1, fun hm ↦ (hn hm).elim⟩).elim
    exact iUnion₂_subset fun n hn _ hz ↦ hz.2 hn
  rintro ⟨t, -, ht, hj⟩
  exact unionIdeal.subset ht hj

/-- Fewer than 𝔟 cofinite thinnings have a common refinement modulo a finite set
of tagged points for each thinning. In particular their union ideals increase. -/
theorem unionIdeal.directed {ι : Type} (hι : #ι < boundingNumber)
    (hs : ∀ n, (s n).Countable) (r : ι → ℕ → Set X)
    (hr : ∀ i n, (s n \ r i n).Finite) :
    ∃ t : ℕ → Set X, (∀ n, t n ⊆ s n) ∧ (∀ n, (s n \ t n).Finite) ∧
      ∀ i, unionIdeal x (r i) ⊆ unionIdeal x t := by
  let R (n : ℕ) := Prod.mk n '' s n
  let B (i : ι) := {z : ℕ × X | z.2 ∈ r i z.1}
  have hb (i : ι) (n : ℕ) : (R n \ B i).Finite := by
    refine ((hr i n).image (Prod.mk n)).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, h⟩
    exact ⟨_, ⟨hz, h⟩, rfl⟩
  obtain ⟨D, -, hd, hf⟩ := WideDiscrete.thin (s := R) (fun n ↦ (hs n).image _) B hb hι
  let t n := {z ∈ s n | (n, z) ∈ D}
  refine ⟨t, fun _ ↦ sep_subset _ _, fun n ↦ ?_, fun i J hj U hU ↦ ?_⟩
  · refine ((hd n).preimage (Prod.mk_right_injective n).injOn).subset fun z hz ↦ ?_
    exact ⟨mem_image_of_mem _ hz.1, fun h ↦ hz.2 ⟨hz.1, h⟩⟩
  refine ((hj U hU).union ((hf i).image Prod.snd)).subset ?_
  intro z hz
  obtain ⟨n, hn, hm⟩ := mem_iUnion₂.mp hz.1
  by_cases h : z ∈ r i n
  · exact .inl ⟨mem_iUnion₂.mpr ⟨_, hn, h⟩, hz.2⟩
  exact .inr ⟨(n, z), ⟨hm.2, h⟩, rfl⟩

/-- A single cofinite thinning works for any subfamily of size below 𝔟. -/
theorem rowIdeal.common_tails (hs : ∀ n, (s n).Countable)
    {G : Set (Set ℕ)} (hg : G ⊆ rowIdeal .cofinite x s) (hG : #G < boundingNumber) :
    ∃ t : ℕ → Set X, (∀ n, t n ⊆ s n) ∧ (∀ n, (s n \ t n).Finite) ∧ G ⊆ unionIdeal x t := by
  choose r _ hr he using fun J : G ↦ mem_cofinite_iff.mp (hg J.property)
  obtain ⟨t, ht, hf, h⟩ := unionIdeal.directed (x := x) hG hs r hr
  exact ⟨t, ht, hf, fun J hj ↦ h ⟨J, hj⟩ (he _)⟩

/-- The cofinite row ideal contains the double orthogonal of each of its
subfamilies of cardinality strictly below 𝔟. -/
theorem rowIdeal.closedBelowBounding (hs : Rows x s) :
    ClosedBelowBounding (rowIdeal .cofinite x s) := by
  intro G hg hG
  obtain ⟨t, ht, hf, h⟩ := common_tails (fun n ↦ (hs n).1) hg hG
  have hb := unionIdeal.bipolar (x := x) fun n ↦ (hs n).2.2.subset (ht n)
  exact (closedBelowBounding_of_bipolar hb G h hG).trans (unionIdeal.subset hf)

end TopologyByExample.Alpha
