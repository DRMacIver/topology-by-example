/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Singular

/-!
# The covering matrix at the successor of a singular cardinal

We isolate the part of the square argument used by the topology. Countably
many indices of an uncountable thinning are captured by one of the small
sets scheduled before a cut with only countably many predecessors in the
thinning. The compact trace calculation then uses countable tightness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X J : Type} [LinearOrder J] {κ : Cardinal.{0}}

/-- At stage a, at most κ subsets of the earlier stages, each of size less
than κ, capture the countable subsets of a thinning of each set of size above μ. -/
structure Capturing (κ : Cardinal.{0}) (M : J → Set (Set J))
    (μ : Cardinal.{0} := ℵ₀) : Prop where
  /-- The budget at a single stage. -/
  size : ∀ a, #(M a) ≤ κ
  /-- Each requirement involves only a small set of preceding indices. -/
  prior : ∀ a, ∀ D ∈ M a, D ⊆ Iio a ∧ #D < κ
  /-- Countable subsets are captured while the initial segment is countable. -/
  capture : ∀ B : Set J, μ < #B → ∃ A ⊆ B, ¬ A.Countable ∧
    ∀ t ⊆ A, t.Countable → ∃ a, (A ∩ Iic a).Countable ∧ ∃ D ∈ M a, t ⊆ D

variable [TopologicalSpace X] {Y Z : Set X} {M : J → Set (Set J)}

/-- A family escaping earlier open sets has traces of size ≤ μ on compacta if the
open sets absorb the closures required by a capturing matrix. -/
theorem Capturing.compact_trace [ht : CountablyTightSpace X] {μ : Cardinal.{0}}
    (hm : Capturing κ M μ)
    {y : J → X} {U : J → Set X} (ho : ∀ a, IsOpen (U a))
    (hn : ∀ a b, a < b → y b ∉ U a)
    (hc : ∀ a, ∀ D ∈ M a, Y ∩ closure (y '' D) ⊆ U a)
    {K : Set X} (hk : IsCompact K) (hy : K ⊆ Y) :
    #{a | y a ∈ K} ≤ μ := by
  classical
  by_contra he
  obtain ⟨A, ha, hA, hcap⟩ := hm.capture _ (lt_of_not_ge he)
  let I := {a | (A ∩ Iic a).Countable}
  have hsub : K ∩ closure (y '' A) ⊆ ⋃ a ∈ I, U a := by
    rintro x ⟨hx, h⟩
    obtain ⟨S, hs, hs', hxS⟩ := ht.out _ _ h
    choose f hf hfy using fun z : S ↦ hs z.property
    have := hs'.to_subtype
    obtain ⟨a, hai, D, hd, hsd⟩ := hcap _ (range_subset_iff.mpr hf) (countable_range f)
    refine mem_iUnion₂.mpr ⟨a, hai, hc a D hd ⟨hy hx, closure_mono ?_ hxS⟩⟩
    exact fun z hz ↦ ⟨f ⟨z, hz⟩, hsd (mem_range_self _), hfy _⟩
  obtain ⟨t, ht', hfin, hcov⟩ := (hk.inter_right isClosed_closure).elim_finite_subcover_image
    (fun a _ ↦ ho a) hsub
  apply hA
  have htf : ∀ a ∈ t, (A ∩ Iic a).Countable := by
    exact fun a h ↦ ht' h
  refine (hfin.countable.biUnion (t := fun a _ ↦ A ∩ Iic a) htf).mono ?_
  intro b hb
  obtain ⟨a, hat, hba⟩ := mem_iUnion₂.mp (hcov ⟨ha hb, subset_closure (mem_image_of_mem y hb)⟩)
  exact mem_iUnion₂.mpr ⟨a, hat, hb, le_of_not_gt fun h ↦ hn a b h hba⟩

/-- Enlarge a covered subset to an open one of the same bound. -/
theorem Covered.open_superset [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (h : Covered Y κ Z) (hy : IsOpen Y) :
    ∃ U, IsOpen U ∧ U ⊆ Y ∧ Covered Y κ U ∧ Covered U κ U ∧ Z ⊆ U := by
  obtain ⟨I, hi, K, hk, he⟩ := h
  choose V ho hσ hsub hV using fun i ↦ sigma_enlarge hy (hk i).1 (hk i).2
  exact ⟨_, isOpen_iUnion ho, iUnion_subset hV,
    ⟨I, hi, V, fun i ↦ ⟨(hσ i).isLindelof, hV i⟩, Subset.rfl⟩,
    ⟨I, hi, V, fun i ↦ ⟨(hσ i).isLindelof, subset_iUnion _ _⟩, Subset.rfl⟩,
    he.trans (iUnion_mono hsub)⟩

omit [LinearOrder J] in
/-- Close the points indexed by each matrix entry inside a smaller patch
using the induction hypothesis. -/
theorem Below.close_points (ih : Below Y κ) (hκ : ℵ₁ < κ)
    {A : Set J} (ha : #A < κ) (y : A → X) (hy : ∀ a, y a ∈ Y) :
    Covered Y κ (Y ∩ closure (range y)) := by
  let μ := max ℵ₁ #A
  have hv : Covered Y μ (range y) := by
    refine ⟨A, le_max_right _ _, fun a ↦ {y a}, fun a ↦ ⟨isLindelof_singleton,
      singleton_subset_iff.mpr (hy a)⟩, ?_⟩
    rintro _ ⟨a, rfl⟩
    exact mem_iUnion.mpr ⟨a, rfl⟩
  obtain ⟨V, hd, hs⟩ := ih μ (le_max_left _ _) (max_lt hκ ha) _ hv
  exact hd.covered.mono (max_lt hκ ha).le fun _ h ↦ hd.1.closed ⟨h.1, closure_mono hs h.2⟩

end TopologyByExample.TightReflection
