/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.TinyBundle001

/-!
# A splitting family obstructing countably compact regular extensions

Adjoin countably many rows of isolated points to a family of subsets of ℕ.
A neighbourhood of a family member A includes rows indexed by longer finite
patterns with the same initial segment as A. In each row on the branch of A
omit the entries indexed by A. If the family is splitting, no embedding in
a regular first countable countably compact space is possible. Simultaneous
convergence on the countably many rows would give two disjoint closed sets
containing the same limit.

This gives the splitting obstruction in Theorems 3.3–3.5 of Bardyla, Nyikos
and Zdomskyy, *Countably compact extensions and cardinal characteristics of the
continuum*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics

namespace Splitting

/-- A row is indexed by a finite pattern read up to a specified length. -/
abbrev Index := ℕ × Finset ℕ

/-- A family of subsets of ℕ together with countably many isolated rows. -/
inductive Space (S : Set (Set ℕ)) where
  /-- A point of the original family. -/
  | point (A : S)
  /-- The nth isolated point of the row with pattern r. -/
  | row (r : Index) (n : ℕ)

open Space

variable {S : Set (Set ℕ)}

/-- Agreement below k. -/
def Agree (A B : Set ℕ) (k : ℕ) : Prop := ∀ i < k, i ∈ A ↔ i ∈ B

variable {A B C : Set ℕ} {j k : ℕ}

private theorem Agree.trans (h : Agree A B k) (g : Agree B C k) : Agree A C k :=
  fun i hi ↦ (h i hi).trans (g i hi)

private theorem Agree.symm (h : Agree A B k) : Agree B A k :=
  fun i hi ↦ (h i hi).symm

private theorem Agree.mono (h : Agree A B k) (hjk : j ≤ k) : Agree A B j :=
  fun i hi ↦ h i (hi.trans_le hjk)

private theorem exists_disagree (h : A ≠ B) : ∃ k, ¬ Agree A B k := by
  by_contra! hn
  exact h (Set.ext fun i ↦ hn (i + 1) i (Nat.lt_succ_self i))

/-- Basic neighbourhoods have holes along precisely one branch. -/
def basic (A : S) (k : ℕ) : Set (Space S) := {x | match x with
  | point B => Agree B.val A.val k
  | row r n => k ≤ r.1 ∧ Agree r.2 A.val k ∧ (Agree r.2 A.val r.1 → n ∉ A.val)}

private theorem mem_basic (A : S) (k : ℕ) : point A ∈ basic A k :=
  fun _ _ ↦ Iff.rfl

private theorem anti (A : S) : Antitone (basic A) := by
  intro j k h
  rintro (B | r) hx
  · exact Agree.mono hx h
  · exact ⟨h.trans hx.1, hx.2.1.mono h, hx.2.2⟩

/-- The rows consist of isolated points, and the other points use the basic sets. -/
instance : TopologicalSpace (Space S) where
  IsOpen U := ∀ A : S, point A ∈ U → ∃ k, basic A k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV A hx := by
    obtain ⟨j, hj⟩ := hU A hx.1
    obtain ⟨k, hk⟩ := hV A hx.2
    exact ⟨max j k, subset_inter ((anti A (le_max_left _ _)).trans hj)
      ((anti A (le_max_right _ _)).trans hk)⟩
  isOpen_sUnion F h A hx := by
    obtain ⟨U, hUF, hx⟩ := hx
    obtain ⟨k, hk⟩ := h U hUF A hx
    exact ⟨k, hk.trans (subset_sUnion_of_mem hUF)⟩

private theorem isOpen_row (r : Index) (n : ℕ) :
    IsOpen ({row r n} : Set (Space S)) := by
  rintro A ⟨⟩

/-- The basic neighbourhoods are clopen. -/
theorem isClopen_basic (A : S) (k : ℕ) : IsClopen (basic A k) := by
  constructor
  · apply isOpen_compl_iff.mp
    intro B hB
    refine ⟨k, ?_⟩
    rintro (C | r) h h'
    · exact hB ((Agree.symm h).trans h')
    · exact hB (h.2.1.symm.trans h'.2.1)
  · intro B hB
    by_cases he : B = A
    · subst B
      exact ⟨k, Subset.rfl⟩
    obtain ⟨j, hj⟩ := exists_disagree (fun h ↦ he (Subtype.ext h))
    refine ⟨max k j, ?_⟩
    rintro (C | ⟨r, n⟩) h
    · exact (Agree.mono h (le_max_left _ _)).trans hB
    refine ⟨(le_max_left _ _).trans h.1, (h.2.1.mono (le_max_left _ _)).trans hB, ?_⟩
    intro hg
    exact (hj ((h.2.1.mono (le_max_right _ _)).symm.trans
      (hg.mono ((le_max_right _ _).trans h.1)))).elim

/-- Each point can be excluded by shrinking a basic neighbourhood at any other point. -/
instance : T1Space (Space S) where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro A hA
    cases x with
    | row r n =>
      refine ⟨r.1 + 1, ?_⟩
      rintro _ h rfl
      exact Nat.not_succ_le_self _ h.1
    | point B =>
      obtain ⟨k, hk⟩ := exists_disagree (A := B.val) (B := A.val)
        (fun h ↦ hA (congrArg point (Subtype.ext h.symm)))
      refine ⟨k, ?_⟩
      rintro _ h rfl
      exact hk h

/-- The basic sets and the isolated singletons form a clopen base. -/
instance : ZeroDimensionalSpace (Space S) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  rintro (A | ⟨r, n⟩) U hx hU
  · obtain ⟨k, hk⟩ := hU A hx
    exact ⟨_, isClopen_basic A k, mem_basic A k, hk⟩
  exact ⟨_, ⟨isClosed_singleton, isOpen_row r n⟩, rfl, singleton_subset_iff.mpr hx⟩

private theorem mem_nhds_point {A : S} {U : Set (Space S)} :
    U ∈ 𝓝 (point A) ↔ ∃ k, basic A k ⊆ U := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨k, hk⟩ := ho A hx
    exact ⟨k, hk.trans hs⟩
  · rintro ⟨k, hk⟩
    exact mem_of_superset ((isClopen_basic A k).isOpen.mem_nhds (mem_basic A k)) hk

/-- The neighbourhood base at each nonisolated point is indexed by the natural numbers. -/
instance : FirstCountableTopology (Space S) where
  nhds_generated_countable x := by
    cases x with
    | point A =>
      have hb : (𝓝 (point A)).HasBasis (fun _ ↦ True) (basic A) :=
        ⟨fun _ ↦ by simp only [mem_nhds_point, true_and]⟩
      exact hb.isCountablyGenerated
    | row r n =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_row r n)]
      infer_instance

open Classical in
private noncomputable def pattern (A : Set ℕ) (k : ℕ) : Finset ℕ :=
  (Finset.range k).filter (· ∈ A)

private theorem agree_pattern (A : Set ℕ) (k : ℕ) : Agree (pattern A k) A k := by
  intro i hi
  simp [pattern, hi]

/-- The union of the countably many rows is countable and dense. -/
instance : SeparableSpace (Space S) := by
  let f (p : Index × ℕ) : Space S := row p.1 p.2
  refine SeparableSpace.of_denseRange f (dense_iff_inter_open.mpr ?_)
  rintro U hU ⟨A | ⟨r, n⟩, hx⟩
  · obtain ⟨k, hk⟩ := hU A hx
    refine ⟨_, hk (show row (k + 1, pattern A.val k) k ∈ basic A k from ?_),
      mem_range_self ((k + 1, pattern A.val k), k)⟩
    refine ⟨Nat.le_succ _, agree_pattern _ _, fun h ha ↦ ?_⟩
    have h' : k ∈ pattern A.val k := (h k (Nat.lt_succ_self _)).mpr ha
    simp [pattern] at h'
  exact ⟨_, hx, mem_range_self (r, n)⟩

/-- Adding countably many isolated rows does not increase an infinite size bound. -/
theorem mk_le {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (h : #S ≤ κ) : #(Space S) ≤ κ := by
  let f : S ⊕ (Index × ℕ) → Space S := Sum.elim point fun p ↦ row p.1 p.2
  have hs : Function.Surjective f := by
    rintro (A | ⟨r, n⟩)
    · exact ⟨.inl A, rfl⟩
    · exact ⟨.inr (r, n), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_sum, lift_id]
  exact add_le_of_le hκ h (mk_le_aleph0.trans hκ)

private theorem frequently_in {φ : ℕ → ℕ} (hφ : StrictMono φ) {A : Set ℕ}
    (h : (range φ ∩ A).Infinite) : ∃ᶠ n in atTop, φ n ∈ A := by
  refine frequently_atTop.mpr fun m ↦ ?_
  obtain ⟨_, ⟨⟨n, rfl⟩, hn⟩, hnm⟩ := h.exists_notMem_finite (finite_Iic (φ m))
  exact ⟨n, (hφ.lt_iff_lt.mp (lt_of_not_ge hnm)).le, hn⟩

/-- The splitting property prevents even an inducing map to a regular
first countable countably compact space. -/
theorem not_isInducing (hS : IsSplitting S) {Y : Type} [TopologicalSpace Y]
    [RegularSpace Y] [FirstCountableTopology Y] [CountablyCompactSpace Y]
    (e : Space S → Y) : ¬ IsInducing e := by
  intro he
  obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq
    (fun n (r : Index) ↦ e (row r n))
  obtain ⟨A, hA, hs⟩ := hS (range φ) (infinite_range_of_injective hφ.injective)
  let a : S := ⟨A, hA⟩
  obtain ⟨W, hw, hW⟩ := he.isOpen_iff.mp (isClopen_basic a 0).isOpen
  have hw' : e (point a) ∈ W := by
    change point a ∈ e ⁻¹' W
    rw [hW]
    exact mem_basic _ _
  obtain ⟨V, hv, hvc, hvw⟩ := exists_mem_nhds_isClosed_subset (hw.mem_nhds hw')
  obtain ⟨k, hk⟩ := mem_nhds_point.mp (he.continuous.continuousAt.preimage_mem_nhds hv)
  let r : Index := (k, pattern A k)
  have htr : Tendsto (fun n ↦ e (row r (φ n))) atTop (𝓝 (y r)) :=
    tendsto_pi_nhds.mp ht r
  have hin : y r ∈ V := by
    apply hvc.mem_of_frequently_of_tendsto _ htr
    exact (frequently_in hφ (A := Aᶜ) hs.2).mono fun n hn ↦
      hk (show row r (φ n) ∈ basic a k from ⟨le_rfl, agree_pattern _ _, fun _ ↦ hn⟩)
  have hout : y r ∈ Wᶜ := by
    apply hw.isClosed_compl.mem_of_frequently_of_tendsto _ htr
    refine (frequently_in hφ hs.1).mono fun n hn hm ↦ ?_
    have h : row r (φ n) ∈ e ⁻¹' W := hm
    rw [hW] at h
    exact h.2.2 (agree_pattern _ _) hn
  exact hout (hvw hin)

end Splitting

/-- A separable first countable zero-dimensional Hausdorff space of
cardinality at most 𝔰 with no regular first countable countably compact extension. -/
theorem exists_splitting_counterexample :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ ZeroDimensionalSpace X ∧
      FirstCountableTopology X ∧ SeparableSpace X ∧ #X ≤ splittingNumber ∧
      ∀ (Y : Type) [TopologicalSpace Y] [RegularSpace Y] [FirstCountableTopology Y]
        [CountablyCompactSpace Y] (e : X → Y), ¬ IsEmbedding e := by
  obtain ⟨S, hS, hc⟩ := exists_splitting_cardinal_eq
  refine ⟨Splitting.Space S, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, Splitting.mk_le aleph0_lt_splittingNumber.le hc.le, ?_⟩
  exact fun _ _ _ _ _ e he ↦ Splitting.not_isInducing hS e he.isInducing

end TopologyByExample.Nyikos
