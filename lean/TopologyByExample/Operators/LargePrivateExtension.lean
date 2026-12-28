/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalCoverObstructions

/-!
# A private extension with large fibres

Each original point has more than continuum many isolated leaves.
A neighbourhood may omit at most continuum many leaves in each fibre
whose original point it contains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.LargePrivateExtension

/-- Each real label occurs more than continuum many times. -/
abbrev Label := ℝ × Set ℝ

/-- Original points and their private leaves. -/
inductive Space (X : Type*)
  /-- A point in the original copy. -/
  | root (x : X)
  /-- An isolated point over x. -/
  | leaf (x : X) (d : Label)

open Space

variable {X : Type*}

instance [Nonempty X] : Nontrivial (Space X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨root x, leaf x (0, ∅), by simp⟩

/-- Forget the label of a leaf and fix original points. -/
def proj : Space X → X
  | root x => x
  | leaf x _ => x

/-- The co-small filter on each fibre. -/
abbrev large : Filter Label := cocardinal Label (isRegular_succ aleph0_le_continuum)

private instance : CountableInterFilter large :=
  CardinalInterFilter.toCountableInterFilter large (Order.lt_succ_iff.mpr aleph0_le_continuum)

/-- Every real first coordinate is represented in each large set. -/
theorem large_column {S : Set Label} (hs : S ∈ large) (r : ℝ) : ∃ d : Set ℝ, (r, d) ∈ S := by
  by_contra! hn
  have hc : #(Sᶜ : Set Label) ≤ 𝔠 := Order.lt_succ_iff.mp (mem_cocardinal.mp hs)
  have hi : #(Set ℝ) ≤ #(Sᶜ : Set Label) := mk_le_of_injective
    (f := fun d : Set ℝ ↦ (⟨(r, d), hn d⟩ : (Sᶜ : Set Label)))
    fun _ _ h ↦ (Prod.mk.inj (congrArg Subtype.val h)).2
  rw [mk_set, mk_real] at hi
  exact (cantor 𝔠).not_ge (hi.trans hc)

variable [TopologicalSpace X]

instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (root ⁻¹' U) ∧ ∀ x, root x ∈ U → leaf x ⁻¹' U ∈ large
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ ha hb := ⟨ha.1.inter hb.1, fun x hx ↦ inter_mem (ha.2 x hx.1) (hb.2 x hx.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun A ha ↦ (h A ha).1
    rintro x ⟨A, ha, hx⟩
    exact mem_of_superset ((h A ha).2 x hx) (preimage_mono (subset_sUnion_of_mem ha))

/-- The projection is continuous. -/
theorem continuous_proj : Continuous (proj : Space X → X) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu, fun x hx ↦ ?_⟩
  exact mem_of_superset univ_mem fun _ _ ↦ hx

/-- The original copy is closed and embedded. -/
theorem embedding : IsClosedEmbedding (root : X → Space X) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_def.mpr fun _ h ↦ h.1, fun _ _ ↦ root.inj,
      fun A ha ↦ isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ (show Injective (root : X → Space X)
      from fun _ _ ↦ root.inj)]
    exact ha.isOpen_compl
  exact fun _ _ ↦ mem_of_superset univ_mem fun _ _ ⟨_, _, h⟩ ↦ by cases h

/-- All points off the original copy are isolated. -/
theorem open_leaf (x : X) (d : Label) : IsOpen ({leaf x d} : Set (Space X)) :=
  ⟨by simp [preimage], fun _ h ↦ by cases h⟩

/-- Any set of leaves using at most continuum many labels is closed. -/
theorem closed_leaves {A : Set (Space X)} (ha : ∀ x, root x ∉ A)
    (hs : ∀ x, #(leaf x ⁻¹' A) ≤ 𝔠) : IsClosed A := by
  refine isOpen_compl_iff.mp ⟨?_, fun x _ ↦ ?_⟩
  · rw [eq_univ_of_forall (s := root ⁻¹' Aᶜ) ha]
    exact isOpen_univ
  rw [preimage_compl]
  exact compl_mem_cocardinal_of_card_lt (Order.lt_succ_iff.mpr (hs x))

/-- Every leaf is a clopen singleton. -/
theorem clopen_leaf (x : X) (d : Label) : IsClopen ({leaf x d} : Set (Space X)) := by
  refine ⟨closed_leaves (fun _ h ↦ by cases h) fun y ↦ ?_, open_leaf x d⟩
  have hs : (leaf y ⁻¹' {leaf x d}) ⊆ {d} := fun _ h ↦ (leaf.inj h).2
  exact (mk_le_mk_of_subset hs).trans
    ((mk_singleton d).le.trans (one_le_aleph0.trans aleph0_le_continuum))

/-- Hausdorff separation lifts from the original space. -/
theorem t2 [T2Space X] : T2Space (Space X) := by
  constructor
  rintro (x | ⟨x, d⟩) (y | ⟨y, e⟩) hn
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (fun h ↦ hn (congrArg root h) : x ≠ y)
    exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj, hx, hy,
      hd.preimage proj⟩
  · exact ⟨_, _, (clopen_leaf y e).isClosed.isOpen_compl, open_leaf y e, hn, rfl,
      disjoint_compl_left⟩
  · exact ⟨_, _, open_leaf x d, (clopen_leaf x d).isClosed.isOpen_compl, rfl, Ne.symm hn,
      disjoint_compl_right⟩
  exact ⟨_, _, open_leaf x d, (clopen_leaf x d).isClosed.isOpen_compl, rfl, Ne.symm hn,
    disjoint_compl_right⟩

/-- Every nonempty Gδ contains a leaf. -/
theorem exists_leaf {A : Set (Space X)} (hg : IsGδ A) (ha : A.Nonempty) :
    ∃ x d, leaf x d ∈ A := by
  obtain ⟨p, hx⟩ := ha
  rcases p with x | ⟨x, d⟩
  · obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
    have hs : leaf x ⁻¹' (⋂ n, U n) ∈ large := by
      rw [preimage_iInter]
      exact countable_iInter_mem.mpr fun n ↦ (hu n).2 x (mem_iInter.mp hx n)
    obtain ⟨d, hd⟩ := large_column hs 0
    exact ⟨x, (0, d), hd⟩
  exact ⟨x, d, hx⟩

/-- The extension is always an almost P-space. -/
theorem almostP : AlmostPSpace (Space X) := by
  intro A hg ha
  obtain ⟨x, d, hd⟩ := exists_leaf hg ha
  exact ⟨leaf x d, interior_maximal (singleton_subset_iff.mpr hd) (open_leaf x d) rfl⟩

/-- The isolated points are dense. -/
theorem denseIsolated : DenseIsolatedPoints (Space X) := by
  refine DenseIsolatedPoints.iff.mpr fun U hu hn ↦ ?_
  obtain ⟨x, d, hd⟩ := exists_leaf hu.isGδ hn
  exact ⟨_, hd, open_leaf x d⟩

/-- Each neighbourhood of an original point contains a closed transversal
of the real-indexed family of columns over that point. -/
theorem not_local [Nonempty X] :
    ¬ LocallyLindelofSpace (Space X) ∧ ¬ LocallyCCCSpace (Space X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  let V (r : ℝ) := range fun d : Set ℝ ↦ leaf x (r, d)
  refine not_local_of_closed_transversals (root x) V (fun r ↦ ?_) ?_ ?_
  · rw [show V r = ⋃ d : Set ℝ, {leaf x (r, d)} by ext p; simp [V, eq_comm]]
    exact isOpen_iUnion fun d ↦ open_leaf _ _
  · rintro i j _ ⟨d, rfl⟩ ⟨e, he⟩
    exact (Prod.mk.inj (leaf.inj he.symm).2).1
  intro U ho hx
  choose f hf using fun r ↦ large_column (ho.2 x hx) r
  refine ⟨fun r ↦ leaf x (r, f r), closed_leaves ?_ ?_, fun r ↦ ⟨hf r, f r, rfl⟩⟩
  · rintro y ⟨r, he⟩
    cases he
  intro y
  refine (mk_le_mk_of_subset (t := range fun r ↦ (r, f r)) ?_).trans ?_
  · rintro d ⟨r, he⟩
    exact ⟨r, (leaf.inj he).2⟩
  exact mk_range_le.trans mk_real.le

end TopologyByExample.LargePrivateExtension
