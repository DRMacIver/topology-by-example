/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Leaves
public import TopologyByExample.OpenProblems.Resolved.TightModel.Ideal
public import TopologyByExample.OpenProblems.Resolved.TightModel.Expansion

/-!
# Stationary thinning in Fréchet compacta

We apply the P₂₂ method of Dow and Tall on the stationary domain itself. Compactness
and the Fréchet property give an infinite orthogonal set inside every stationary
subset. The resulting discrete family is suitable for sequence separation.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Filter CardinalCharacteristics Forcing.TailSplit

variable {X Y I : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem countable_shrinking [RegularSpace X] {U : Set X} (ho : IsOpen U)
    (hl : IsLindelof U) : ∃ C : Set (Set X), C.Countable ∧
      (∀ K ∈ C, IsClosed K ∧ K ⊆ U) ∧ U ⊆ ⋃ K ∈ C, interior K := by
  let B := {K : Set X | IsClosed K ∧ K ⊆ U}
  have h : U ⊆ ⋃ K ∈ B, interior K := by
    intro x hx
    obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
    exact mem_iUnion₂.mpr ⟨K, ⟨hc, hs⟩, mem_interior_iff_mem_nhds.mpr hk⟩
  obtain ⟨C, hc, hcc, hcov⟩ := hl.elim_countable_subcover_image
    (b := B) (c := interior) (fun _ _ ↦ isOpen_interior) h
  exact ⟨C, hcc, fun _ hk ↦ hc hk, hcov⟩

private theorem escape [CompactSpace X] [T2Space X] [FrechetUrysohnSpace X]
    {S : Set Idx} {y : Idx → X} {U : I → Set X}
    (ho : ∀ i, IsOpen (U i)) (hm : ∀ a ∈ S, y a ∈ ⋃ i, U i)
    (hc : ∀ i, {a ∈ S | y a ∈ U i}.Countable)
    (D : Set Idx) (hd : D ⊆ S) (hst : IsStationary D) :
    ∃ A ⊆ D, A.Infinite ∧ ∀ K : Set X, IsClosed K → K ⊆ ⋃ i, U i →
      {a ∈ A | y a ∈ K}.Finite := by
  classical
  have hn : ¬ closure (y '' D) ⊆ ⋃ i, U i := by
    intro h
    obtain ⟨t, ht⟩ := isClosed_closure.isCompact.elim_finite_subcover U ho h
    apply not_countable_of_isStationary hst
    refine (t.finite_toSet.countable.biUnion
      (t := fun i _ ↦ {a ∈ S | y a ∈ U i}) fun i _ ↦ hc i).mono ?_
    intro a ha
    obtain ⟨i, hi, hia⟩ := mem_iUnion₂.mp (ht (subset_closure (mem_image_of_mem y ha)))
    exact mem_iUnion₂.mpr ⟨i, hi, hd ha, hia⟩
  obtain ⟨x, hx, hxu⟩ := not_subset.mp hn
  obtain ⟨z, hz, ht⟩ := mem_closure_iff_seq_limit.mp hx
  choose a ha he using hz
  have ht' : Tendsto (y ∘ a) atTop (𝓝 x) := by
    rwa [show y ∘ a = z from funext he]
  refine ⟨range a, range_subset_iff.mpr ha, ?_, ?_⟩
  · intro hf
    have hx' := (hf.image y).isClosed.mem_of_tendsto ht'
      (Eventually.of_forall fun n ↦ mem_image_of_mem y (mem_range_self n))
    obtain ⟨_, ⟨n, rfl⟩, rfl⟩ := hx'
    exact hxu (hm _ (hd (ha n)))
  · intro K hk hku
    obtain ⟨m, hm'⟩ := tendsto_atTop'.mp ht' _
      (hk.isOpen_compl.mem_nhds (show x ∉ K from fun h ↦ hxu (hku h)))
    refine ((finite_Iio m).image a).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hm' n h hn, rfl⟩

/-- In a compact Hausdorff Fréchet space, a stationary family covered by at
most ℵ₁ open Lindelöf sets with countable traces has a stationary subfamily
locally finite throughout their union. -/
theorem stationary_thinning [CompactSpace X] [T2Space X] [FrechetUrysohnSpace X]
    (hp : P22) (hb : ℵ₁ < boundingNumber) (hi : #I ≤ ℵ₁)
    {S : Set Idx} (hs : IsStationary S) {y : Idx → X} {U : I → Set X}
    (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i))
    (hm : ∀ a ∈ S, y a ∈ ⋃ i, U i) (hc : ∀ i, {a ∈ S | y a ∈ U i}.Countable) :
    ∃ E ⊆ S, IsStationary E ∧ ∀ x ∈ ⋃ i, U i, ∃ V : Set X,
      IsOpen V ∧ x ∈ V ∧ {a ∈ E | y a ∈ V}.Finite := by
  choose C hcc hk hcov using fun i ↦ countable_shrinking (ho i) (hl i)
  let J := Σ i, C i
  have hj : #J ≤ ℵ₁ := by
    unfold J
    rw [Cardinal.mk_sigma]
    refine (sum_le_sum _ (fun _ ↦ ℵ₀) (fun i ↦ le_aleph0_iff_set_countable.mpr
      (hcc i))).trans ?_
    rw [sum_const']
    exact (mul_le_mul' hi le_rfl).trans_eq (mul_aleph0_eq aleph0_lt_aleph_one.le)
  let T (j : J) := {a ∈ S | y a ∈ j.2.val}
  have ht (j : J) : (T j).Countable := by
    refine (hc j.1).mono ?_
    exact fun _ h ↦ ⟨h.1, (hk _ _ j.2.property).2 h.2⟩
  have horth (D : Set Idx) (hd : D ⊆ S) (hst : IsStationary D) :
      ∃ A ⊆ D, A.Infinite ∧ ∀ j, (A ∩ T j).Finite := by
    obtain ⟨A, ha, hA, hf⟩ := escape ho hm hc D hd hst
    refine ⟨A, ha, hA, fun j ↦ ?_⟩
    have h := hk _ _ j.2.property
    exact (hf _ h.1 (h.2.trans (subset_iUnion U j.1))).subset fun _ ht ↦ ⟨ht.1, ht.2.2⟩
  obtain ⟨E, he, hE, hf⟩ := stationary_orthogonal hp hb hj hs T ht horth
  refine ⟨E, he, hE, ?_⟩
  intro x hx
  obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
  obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.mp (hcov i hxi)
  refine ⟨_, isOpen_interior, hxK, (hf ⟨i, K, hK⟩).subset ?_⟩
  exact fun _ h ↦ ⟨h.1, he h.1, interior_subset h.2⟩

/-- The tree and P-ideal assumptions yield selection for every open Lindelöf
cover in an open subspace of a Fréchet compactum. -/
theorem selection_of_frechet [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [FrechetUrysohnSpace X]
    (hp : P22) (hb : ℵ₁ < boundingNumber) (ht : TailSeparation)
    (Y : Set X) (hy : IsOpen Y) (U : I → Set Y)
    (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i)) : Selection U := by
  let e := (Subtype.val : Y → X)
  have he : IsOpenEmbedding e := hy.isOpenEmbedding_subtypeVal
  apply selection_of_finite ht he hl
  intro B hB S hs y _ hm hc
  let V (i : B) := e '' U i.val
  have hsub (x : Y) (hx : x ∈ part U B) : e x ∈ ⋃ i, V i := by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, mem_image_of_mem _ hxi⟩
  have hct (i : B) : {a ∈ S | e (y a) ∈ V i}.Countable := by
    refine (hc _ i.property).mono ?_
    rintro a ⟨ha, z, hz, heq⟩
    exact ⟨ha, he.isEmbedding.injective heq ▸ hz⟩
  obtain ⟨E, hes, hE, hfin⟩ := stationary_thinning hp hb hB hs (U := V) (y := e ∘ y)
    (fun i ↦ he.isOpenMap _ (ho _)) (fun i ↦ (hl _).image he.continuous)
    (fun a ha ↦ hsub _ (hm _ ha)) hct
  refine ⟨E, hes, hE, ?_⟩
  intro x hx
  obtain ⟨W, hw, hxw, hf⟩ := hfin _ (hsub _ hx)
  exact ⟨_, hw.preimage he.continuous, hxw, hf⟩

/-- The stationary P-ideal and sequence hypotheses replace the discrete
expansion principles in the reflection argument. -/
theorem hereditary_of_frechet [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    [CompletelyNormalSpace X] [FrechetUrysohnSpace X]
    (hr : Reflection) (hp : P22) (hb : ℵ₁ < boundingNumber) (ht : TailSeparation) :
    HereditarilyParacompactSpace X := by
  apply hereditary_of_selection hr
  intro Y hy U ho hl
  exact selection_of_frechet hp hb ht Y hy U ho hl

end TopologyByExample.TightReflection
