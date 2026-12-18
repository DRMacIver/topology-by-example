/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Compact intersections and dimension of the square of the one-point compactified rationals

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- In a countable space with unique sequential limits, compacta have compact intersections. -/
theorem coherentSpace_of_countable_uniqueSequentialLimits {X : Type*} [TopologicalSpace X]
    [Countable X] [UniqueSequentialLimitsSpace X] : CoherentSpace X := by
  constructor
  intro A B ha _ hb _
  have sa : IsSeqCompact A := by
    have := isCompact_iff_compactSpace.mp ha
    exact isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable
  have sb : IsSeqCompact B := by
    have := isCompact_iff_compactSpace.mp hb
    exact isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable
  suffices IsSeqCompact (A ∩ B) from (to_countable _).isLindelof.isCompact this.isCountablyCompact
  intro u hu
  obtain ⟨a, hA, φ, hφ, ht⟩ := sa (fun n ↦ (hu n).1)
  obtain ⟨b, hB, ψ, hψ, ht'⟩ := sb (x := u ∘ φ) (fun n ↦ (hu (φ n)).2)
  have he : a = b := UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hψ.tendsto_atTop) ht'
  exact ⟨a, ⟨hA, he.symm ▸ hB⟩, φ, hφ, ht⟩

namespace OpcRationalsSquare

open _root_.OnePoint

/-- The compactified rationals have unique sequential limits, as does their square. -/
theorem coherent : CoherentSpace (OnePoint ℚ × OnePoint ℚ) := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : UniqueSequentialLimitsSpace (OnePoint ℚ) := uniqueSequentialLimitsSpace_of_kcSpace
  have : UniqueSequentialLimitsSpace (OnePoint ℚ × OnePoint ℚ) :=
    ⟨fun h k ↦ Prod.ext (UniqueSequentialLimitsSpace.eq_of_tendsto h.fst_nhds k.fst_nhds)
      (UniqueSequentialLimitsSpace.eq_of_tendsto h.snd_nhds k.snd_nhds)⟩
  exact coherentSpace_of_countable_uniqueSequentialLimits

/-- Pull a disjoint shrinking on a retract of an open subspace back to the
subspace, then intersect it with the original cover. -/
private theorem shrink_section {X Y A : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace A] [LindelofSpace Y] [ZeroDimensionalSpace Y]
    {m : ℕ} (U : Fin m → Set X) (ho : ∀ i, IsOpen (U i)) (hu : (⋃ i, U i) = univ)
    {e : A → X} (he : IsOpenEmbedding e) {p : A → Y} (hp : Continuous p)
    {s : Y → A} (hs : Continuous s) (hr : Function.LeftInverse p s) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ y, ∃ i, e (s y) ∈ V i) ∧ ∀ x : X, {i | x ∈ V i}.ncard ≤ 1 := by
  have h : (⋃ i, (e ∘ s) ⁻¹' U i) = univ := by rw [← preimage_iUnion, hu, preimage_univ]
  obtain ⟨W, hw, hl, hc, hn⟩ := PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
    m _ (fun i ↦ (ho i).preimage (he.continuous.comp hs)) h
  refine ⟨fun i ↦ U i ∩ e '' (p ⁻¹' W i),
    fun i ↦ (ho i).inter (he.isOpenMap _ ((hw i).preimage hp)),
    fun _ ↦ inter_subset_left, ?_, ?_⟩
  · intro y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, W i by rw [hc]; trivial)
    exact ⟨i, hl i hi, s y, show p (s y) ∈ W i by rwa [hr y], rfl⟩
  intro x
  apply ncard_le_one_iff_subsingleton.mpr
  rintro i ⟨_, a, ha, rfl⟩ j ⟨_, b, hb, hba⟩
  obtain rfl := he.injective hba
  exact (ncard_le_one_iff_subsingleton.mp (hn (p b))) ha hb

/-- Use the four strata according to which coordinates are finite. Each is
a retract of an open subspace and contributes at most one set at each point. -/
theorem finiteDimensional : FiniteDimensionalSpace (OnePoint ℚ × OnePoint ℚ) := by
  refine ⟨3, ?_⟩
  intro m U ho hu
  have e : IsOpenEmbedding ((↑) : ℚ → OnePoint ℚ) := isOpenEmbedding_coe
  obtain ⟨A, ao, al, ac, an⟩ := shrink_section U ho hu (e.prodMap e)
    continuous_id continuous_id (fun _ ↦ rfl)
  obtain ⟨B, bo, bl, bc, bn⟩ := shrink_section U ho hu (e.prodMap .id)
    continuous_fst (continuous_id.prodMk (continuous_const (y := ∞))) (fun _ ↦ rfl)
  obtain ⟨C, co, cl, cc, cn⟩ := shrink_section U ho hu (IsOpenEmbedding.id.prodMap e)
    continuous_snd ((continuous_const (y := ∞)).prodMk continuous_id) (fun _ ↦ rfl)
  obtain ⟨D, do', dl, dc, dn⟩ := shrink_section U ho hu .id (continuous_const (y := ()))
    (continuous_const (y := (∞, ∞))) (by rintro ⟨⟩; rfl)
  refine ⟨fun i ↦ (A i ∪ B i) ∪ (C i ∪ D i),
    fun i ↦ ((ao i).union (bo i)).union ((co i).union (do' i)),
    fun i ↦ union_subset (union_subset (al i) (bl i)) (union_subset (cl i) (dl i)), ?_, ?_⟩
  · apply eq_univ_of_forall
    rintro ⟨x, y⟩
    apply mem_iUnion.mpr
    induction x using OnePoint.rec with
    | infty =>
      induction y using OnePoint.rec with
      | infty => exact (dc ()).imp fun _ h ↦ Or.inr (Or.inr h)
      | coe y => exact (cc y).imp fun _ h ↦ Or.inr (Or.inl h)
    | coe x =>
      induction y using OnePoint.rec with
      | infty => exact (bc x).imp fun _ h ↦ Or.inl (Or.inr h)
      | coe y => exact (ac (x, y)).imp fun _ h ↦ Or.inl (Or.inl h)
  intro x
  change (({i | x ∈ A i} ∪ {i | x ∈ B i}) ∪ ({i | x ∈ C i} ∪ {i | x ∈ D i})).ncard ≤ 4
  exact (ncard_union_le _ _).trans (Nat.add_le_add
    ((ncard_union_le _ _).trans (Nat.add_le_add (an x) (bn x)))
    ((ncard_union_le _ _).trans (Nat.add_le_add (cn x) (dn x))))

end OpcRationalsSquare

end TopologyByExample
