/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Bool.Set
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Covers
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Finite

/-!
# The finite-cover hierarchy of compact metrizable spaces

On compact metrizable spaces, weak infinite-dimensionality is the `2`-C condition.
We compare the two versions of `m`-C used by the catalogue and apply this comparison
to the hierarchy and product questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

variable {X : Type}

/-- Two refining sets containing the same point must be equal in a disjoint family. -/
private theorem pairwiseDisjoint_iff_encard (V : Set (Set X)) :
    V.PairwiseDisjoint id ↔ ∀ x : X, {v ∈ V | x ∈ v}.encard ≤ 1 := by
  constructor
  · intro h x
    apply encard_le_one_iff.mpr
    intro a b ha hb
    by_contra hne
    exact Set.disjoint_left.mp (h ha.1 hb.1 hne) ha.2 hb.2
  · intro h a ha b hb hne
    exact Set.disjoint_left.mpr fun x hxa hxb ↦
      hne (encard_le_one_iff.mp (h x) a b ⟨ha, hxa⟩ ⟨hb, hxb⟩)

variable [TopologicalSpace X] {m : ℕ}

/-- The two catalogue predicates for `m`-C agree. -/
theorem opit_mC_iff_qagt_mC : Opit2Ch57To70.IsMCSpace m X ↔ QagtPartQ1.IsMCSpace m X := by
  classical
  constructor
  · rintro ⟨hn, h₁, h⟩
    refine ⟨hn, h₁, fun U hU ↦ ?_⟩
    have hex := not_not.mp (h U hU)
    obtain ⟨V, hV, hc⟩ := hex
    exact ⟨V, fun n ↦ ⟨(hV n).1, (pairwiseDisjoint_iff_encard (V n)).mp (hV n).2⟩, hc⟩
  · rintro ⟨hn, h₁, h⟩
    refine ⟨hn, h₁, fun U hU hess ↦ ?_⟩
    obtain ⟨V, hV, hc⟩ := h U hU
    exact hess ⟨V, fun n ↦ ⟨(hV n).1, (pairwiseDisjoint_iff_encard (V n)).mpr (hV n).2⟩, hc⟩

private theorem exists_range_bool_eq {α : Type} {s : Set α} (hs : s.Finite)
    (hne : s.Nonempty) (hm : s.ncard ≤ 2) :
    ∃ f : Bool → α, range f = s := by
  classical
  by_cases htwo : s.ncard = 2
  · obtain ⟨a, b, _, rfl⟩ := ncard_eq_two.mp htwo
    exact ⟨fun i ↦ if i then b else a, by simp [Bool.range_eq]⟩
  · obtain h | ⟨a, h⟩ := (ncard_le_one_iff_eq hs).mp (by omega)
    · exact (hne.ne_empty h).elim
    · exact ⟨fun _ ↦ a, by simp [h]⟩

/-- Disjoint refinements can be indexed by the original covers. Compactness then
bounds the number of rows needed to cover the space. -/
private theorem selects_of_disjoint_refinement [CompactSpace X]
    {U : ℕ → Bool → Set X} {V : ℕ → Set (Set X)}
    (hV : ∀ n, (∀ v ∈ V n, IsOpen v ∧ ∃ u ∈ range (U n), v ⊆ u) ∧
        (V n).PairwiseDisjoint id) (hc : ⋃ n, ⋃₀ V n = univ) : Selects U := by
  have key (n : ℕ) (v : V n) : ∃ b, v.val ⊆ U n b := by
    obtain ⟨_, ⟨b, rfl⟩, hsub⟩ := ((hV n).1 _ v.property).2
    exact ⟨b, hsub⟩
  choose label hlabel using key
  let W (n : ℕ) (b : Bool) := ⋃ v : V n, ⋃ _ : label n v = b, v.val
  have hopen (n : ℕ) (b : Bool) : IsOpen (W n b) :=
    isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ ((hV n).1 _ v.property).1
  have hcover (x : X) : x ∈ ⋃ n, ⋃ b, W n b := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ V n)
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp hn
    exact mem_iUnion₂.mpr ⟨n, label n ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun n ↦ ⋃ b, W n b)
    (fun n ↦ isOpen_iUnion (hopen n)) (fun x _ ↦ hcover x)
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  refine ⟨W, N + 1, fun n b ↦ ⟨hopen n b, ?_⟩, ?_, fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hx
    exact hlabel n v hv
  · intro n a b hab
    apply Set.disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hxa
    obtain ⟨w, rfl, hw⟩ := mem_iUnion₂.mp hxb
    exact Set.disjoint_left.mp
      ((hV n).2 v.property w.property (fun h ↦ hab (congrArg (label n) (Subtype.ext h)))) hv hw
  · obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact ⟨n, Nat.lt_succ_of_le (hN hn), mem_iUnion.mp hx⟩

/-- On compact spaces, `m`-C with `m ≥ 2` implies weak infinite-dimensionality. -/
theorem weak_of_opit_mC [CompactSpace X] (hm : 2 ≤ m)
    (h : Opit2Ch57To70.IsMCSpace m X) : IsWeaklyInfiniteDimensional X := by
  classical
  let := h.1
  apply weak_of_binaryTest
  intro U hU
  have hcov (n : ℕ) : ⋃₀ range (U n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, hb⟩ := (hU n).2 x
    exact mem_sUnion.mpr ⟨_, mem_range_self b, hb⟩
  have hcard (n : ℕ) : (range (U n)).ncard ≤ 2 := by
    rw [Bool.range_eq]
    simpa using ncard_insert_le (U n false) {U n true}
  have hex := not_not.mp (h.2.2 (fun n ↦ range (U n)) (fun n ↦
    ⟨by rintro _ ⟨b, rfl⟩; exact (hU n).1 b, hcov n, finite_range _, (hcard n).trans hm⟩))
  obtain ⟨V, hV, hc⟩ := hex
  exact selects_of_disjoint_refinement hV hc

/-- On compact normal `T₁` spaces, weak infinite-dimensionality implies `2`-C. -/
theorem opit_twoC_of_weak [CompactSpace X] [NormalSpace X] [T1Space X]
    (h : IsWeaklyInfiniteDimensional X) : Opit2Ch57To70.IsMCSpace 2 X := by
  classical
  refine ⟨inferInstance, inferInstance, fun U hU hess ↦ hess ?_⟩
  rcases isEmpty_or_nonempty X with hEmpty | hNonempty
  · refine ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
  · have hne (n : ℕ) : (U n).Nonempty := by
      obtain ⟨x⟩ := hNonempty
      obtain ⟨u, hu, _⟩ := mem_sUnion.mp ((hU n).2.1.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
      exact ⟨u, hu⟩
    choose W hW using fun n ↦ exists_range_bool_eq (hU n).2.2.1 (hne n) (hU n).2.2.2
    have hopen : Covers W := by
      intro n
      refine ⟨fun b ↦ (hU n).1 _ (hW n ▸ mem_range_self b), fun x ↦ ?_⟩
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp ((hU n).2.1.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
      obtain ⟨b, rfl⟩ := (show u ∈ range (W n) from (hW n).symm ▸ hu)
      exact ⟨b, hx⟩
    obtain ⟨V, N, hV, hd, hc⟩ := binaryTest_of_weak h W hopen
    refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨b, rfl⟩
      exact ⟨(hV n b).1, W n b, hW n ▸ mem_range_self b, (hV n b).2⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
      exact hd n (fun he ↦ hab (congrArg (V n) he))
    · obtain ⟨n, _, b, hb⟩ := hc x
      exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self b, hb⟩⟩

/-- The `2`-C predicate in OPIT is weak infinite-dimensionality on compact normal
`T₁` spaces. -/
theorem opit_twoC_iff_weak [CompactSpace X] [NormalSpace X] [T1Space X] :
    Opit2Ch57To70.IsMCSpace 2 X ↔ IsWeaklyInfiniteDimensional X :=
  ⟨weak_of_opit_mC le_rfl, opit_twoC_of_weak⟩

/-- The `2`-C predicate in QAGT is weak infinite-dimensionality on compact normal
`T₁` spaces. -/
theorem qagt_twoC_iff_weak [CompactSpace X] [NormalSpace X] [T1Space X] :
    QagtPartQ1.IsMCSpace 2 X ↔ IsWeaklyInfiniteDimensional X :=
  opit_mC_iff_qagt_mC.symm.trans opit_twoC_iff_weak

/-- The two catalogue predicates for property C agree. -/
theorem opit_C_iff : Opit2Ch57To70.IsCSpace X ↔ IsCSpace X := by
  classical
  exact ⟨fun h U hU ↦ not_not.mp (h U hU), fun h U hU hess ↦ hess (h U hU)⟩

/-- A normal `T₁` space with property C satisfies every `m`-C condition. -/
theorem opit_mC_of_propertyC [NormalSpace X] [T1Space X] (h : IsCSpace X) :
    Opit2Ch57To70.IsMCSpace m X :=
  ⟨inferInstance, inferInstance, fun U hU ↦ opit_C_iff.mpr h U fun n ↦ ⟨(hU n).1, (hU n).2.1⟩⟩

/-- TBE-OP-0091 is equivalent to the conjunction of TBE-OP-1643 and TBE-OP-1644. -/
theorem tbe_op_0091_iff_hierarchy :
    WeaklyInfiniteDimCompactMetricIsCSpace ↔
      Opit2Ch57To70.FedorchukCompactMetricCEqOmegaC ∧
      Opit2Ch57To70.FedorchukCompactMetricMCStability := by
  constructor
  · intro h
    constructor
    · intro X t hc hm hmc
      exact opit_C_iff.mpr (h X hc hm (weak_of_opit_mC le_rfl (hmc 2 le_rfl)))
    · intro m hm X t hc hmet hmc
      exact opit_mC_of_propertyC (h X hc hmet (weak_of_opit_mC hm hmc))
  · rintro ⟨heq, hstep⟩ X t hc hm hw
    apply opit_C_iff.mp
    refine heq X hc hm fun m h₂ ↦ ?_
    induction m, h₂ using Nat.le_induction with
    | base => exact opit_twoC_of_weak hw
    | succ m h₂ ih => exact hstep m h₂ X hc hm ih

/-- TBE-OP-0086 and TBE-OP-3651 are equivalent, as the latter includes `m = 2`. -/
theorem tbe_op_0086_iff_tbe_op_3651 :
    ContinuaAndDimension.ProductWeaklyInfiniteDimCompacta ↔
      QagtPartQ1.FedorchukProductMCAndWidCompacta := by
  constructor
  · intro h m X Y tx ty hm hcX hmX hcY hmY hmc hwY
    have hwX := weak_of_opit_mC hm (opit_mC_iff_qagt_mC.mpr hmc)
    exact weak_iff_partitions.mpr
      (h X Y hcX hmX hcY hmY (weak_iff_partitions.mp hwX) (weak_iff_partitions.mp hwY))
  · intro h X Y tx ty hcX hmX hcY hmY hpX hpY
    exact weak_iff_partitions.mp
      (h 2 X Y le_rfl hcX hmX hcY hmY (qagt_twoC_iff_weak.mpr (weak_iff_partitions.mpr hpX))
        (weak_iff_partitions.mpr hpY))

end TopologyByExample.OpenProblems.CoverTests
