/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadRegularOpens
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Short covers by closed neighbourhoods under the partition principle

Using the strongly right separated obstruction of Dow and Juhász, we count
sets admitting internal covers by closed neighbourhoods. Applications include
the Hausdorff cardinality bound and a weight bound for spaces covered by
countably many regular subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ContinuumPartition

open Set Topology TopologicalSpace
open Cardinal hiding univ
open CardinalFunctions.CountableSpread

universe u

variable {X : Type u} [TopologicalSpace X] [CountableSpread X] {I : Type} [LinearOrder I]

/-- No long sequence has closed neighbourhoods missing all its later terms. -/
theorem no_right_sequence
    (hp : ∀ U : I → Set I,
      (∃ S : Set I, ¬S.Countable ∧ ∀ i ∈ S, ∀ j ∈ S, i < j → j ∉ U i) ∨
      ∃ S : Set I, (∀ i, ∃ j ∈ S, i < j) ∧ ∀ A ⊆ S, A.Countable →
        ∃ j : I, ∀ i ∈ A, i < j ∧ j ∈ U i)
    (x : I → X) (V : I → Set X) (ho : ∀ i, IsOpen (V i)) (hv : ∀ i, x i ∈ V i)
    (hr : ∀ i, ∀ j < i, x i ∉ closure (V j)) : False := by
  classical
  rcases hp (fun i ↦ {j | x i ∈ closure (V j)}) with ⟨S, hs, hS⟩ | ⟨S, hs, hS⟩
  · refine hs (countable_coe_iff.mp (CountableSpread.countable_index
      (fun i : S ↦ x i) (fun i ↦ V i) (fun _ ↦ ho _) ?_))
    intro i j
    refine ⟨fun hij ↦ ?_, by rintro rfl; exact hv _⟩
    apply Subtype.ext
    rcases lt_trichotomy i.val j.val with h | h | h
    · exact (hr _ _ h (subset_closure hij)).elim
    · exact h
    · exact (hS _ j.property _ i.property h (subset_closure hij)).elim
  have : Nonempty I := (hS ∅ (empty_subset _) countable_empty).nonempty
  choose! r hri hre using fun p (h : p ∈ x '' S) ↦ h
  obtain ⟨C, hc, hct, hcov⟩ := exists_countable_cover CountableSpread.out
    (x '' S) (fun p ↦ V (r p)) fun p h ↦
      ⟨ho _, (congrArg (· ∈ V (r p)) (hre p h)).mp (hv _)⟩
  obtain ⟨k, hk⟩ := hS (r '' C) (image_subset_iff.mpr (fun p h ↦ hri p (hc h))) (hct.image _)
  obtain ⟨i, hi, hki⟩ := hs k
  rcases hcov (mem_image_of_mem x hi) with h | h
  · apply hr i k hki
    refine closure_minimal (s := C) ?_ isClosed_closure h
    intro p h
    rw [← hre p (hc h)]
    exact (hk _ (mem_image_of_mem _ h)).2
  obtain ⟨p, hp, hvp⟩ := mem_iUnion₂.mp h
  exact hr i (r p) ((hk _ (mem_image_of_mem _ hp)).1.trans hki) (subset_closure hvp)

omit [CountableSpread X] in
/-- Each point may have its own prescribed open neighbourhood. The closures of
a short sequence of these neighbourhoods suffice to cover the entire subset. -/
theorem short_cover [WellFoundedLT I]
    (hs : ∀ x : I → X, ∀ V : I → Set X, (∀ i, IsOpen (V i)) → (∀ i, x i ∈ V i) →
      (∀ i, ∀ j < i, x i ∉ closure (V j)) → False)
    {A : Set X} (V : A → Set X) (ho : ∀ p, IsOpen (V p)) (hv : ∀ p : A, p.val ∈ V p) :
    ∃ i : I, ∃ f : Iio i → A, A ⊆ ⋃ a, closure (V (f a)) := by
  classical
  by_contra hn
  have step (i : I) (f : Iio i → A) :
      ∃ p : A, p.val ∉ ⋃ a, closure (V (f a)) := by
    obtain ⟨p, hp, hh⟩ := not_subset.mp (fun h ↦ hn ⟨i, f, h⟩)
    exact ⟨⟨p, hp⟩, hh⟩
  let f : I → A := wellFounded_lt.fix fun i old ↦ (step i fun a ↦ old a a.property).choose
  apply hs (fun i ↦ (f i).val) (fun i ↦ V (f i)) (fun _ ↦ ho _) (fun _ ↦ hv _)
  intro i j hj
  have he : f i = (step i fun a ↦ f a).choose := WellFounded.fix_eq _ _ _
  rw [he]
  exact fun h ↦ (step i fun a ↦ f a).choose_spec (mem_iUnion.mpr ⟨⟨j, hj⟩, h⟩)

/-- Sets which contain a closed neighbourhood of each of their points, also
known as θ-open sets, are determined by short sequences of regular opens. -/
theorem theta_opens (hp : ContinuumPartition) (X : Type u) [TopologicalSpace X]
    [CountableSpread X] :
    #{U : Set X | ∀ p ∈ U, ∃ V, IsOpen V ∧ p ∈ V ∧ closure V ⊆ U} ≤ 𝔠 := by
  classical
  have hreg := regular_opens hp X
  obtain ⟨I, lo, wf, hi, hb, hp⟩ := hp
  let L := {U : Set X | IsRegularOpen U}
  let T := {U : Set X | ∀ p ∈ U, ∃ V, IsOpen V ∧ p ∈ V ∧ closure V ⊆ U}
  have codes (U : T) : ∃ c : Σ i : I, Iio i → L, U.val = ⋃ a, (c.2 a).valᶜ := by
    choose V ho hv hc using fun p : U.val ↦ U.property p p.property
    obtain ⟨i, f, hf⟩ := short_cover (no_right_sequence hp) V ho hv
    refine ⟨⟨i, fun a ↦ ⟨_, regular_exterior (ho (f a))⟩⟩, ?_⟩
    change U.val = ⋃ a, (closure (V (f a)))ᶜᶜ
    simp only [compl_compl]
    exact Subset.antisymm hf (iUnion_subset fun a ↦ hc (f a))
  choose c hc using codes
  refine (mk_le_of_injective (f := c) ?_).trans (code_bound hi hb hreg)
  intro U V he
  exact Subtype.ext ((hc U).trans (by rw [he, ← hc V]))

/-- The cardinality bound of Dow and Juhász, by coding complements of points. -/
theorem hausdorff_cardinality (hp : ContinuumPartition) [T2Space X] : #X ≤ 𝔠 := by
  refine (mk_le_of_injective (f := fun x : X ↦
    (⟨{x}ᶜ, ?_⟩ : {U : Set X | ∀ p ∈ U, ∃ V, IsOpen V ∧ p ∈ V ∧ closure V ⊆ U})) ?_).trans
    (theta_opens hp X)
  · rename_i x
    intro p h
    obtain ⟨U, V, hu, hv, hp, hx, hd⟩ := t2_separation (show p ≠ x from h)
    refine ⟨U, hu, hp, fun y hy he ↦ ?_⟩
    obtain rfl : y = x := he
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy V hv hx
    exact disjoint_left.mp hd hz' hz
  · intro x y h
    simpa using congrArg Subtype.val h

/-- The open sets themselves are small in number for a regular space. -/
theorem regular_open_count (hp : ContinuumPartition) [RegularSpace X] :
    #{U : Set X | IsOpen U} ≤ 𝔠 := by
  refine (mk_le_mk_of_subset ?_).trans (theta_opens hp X)
  intro U hu p h
  obtain ⟨V, ho, hv, hc⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (by simpa [nhdsSet_singleton] using (show IsOpen U from hu).mem_nhds h : U ∈ 𝓝ˢ {p})
  exact ⟨V, ho, hv rfl, hc⟩

/-- No separation property of the whole space is required for this bound. -/
theorem spread_regular_cover (hp : ContinuumPartition)
    (A : ℕ → Set X) (ha : ⋃ n, A n = univ) (hr : ∀ n, RegularSpace (A n)) :
    #{U : Set X | IsOpen U} ≤ 𝔠 := by
  apply opens_cover A ha
  intro n
  have : CountableSpread (A n) := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact regular_open_count hp

/-- Countable dimension and countable spread bound the weight in this model. -/
theorem spread_dimensional (hp : ContinuumPartition) [CountableDimensionalSpace X] :
    WeightAtMostContinuum X := by
  obtain ⟨A, ha, hd⟩ := CountableDimensionalSpace.out (X := X)
  exact ⟨_, isTopologicalBasis_opens, spread_regular_cover hp A ha fun n ↦ by
    have := hd n
    infer_instance⟩

end TopologyByExample.ContinuumPartition
