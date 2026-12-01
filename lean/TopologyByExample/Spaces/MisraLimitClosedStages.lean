/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraLimitProperties
public import TopologyByExample.Spaces.MisraCountableParacompactness

/-!
# Closed stages in the all-pairs Misra limit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Each composite of finite-stage bonding maps is a closed embedding. -/
theorem isClosedEmbedding_advance {n m : ℕ} (h : n ≤ m) :
    IsClosedEmbedding (advance h) := by
  induction m, h using Nat.le_induction with
  | base =>
    have he : advance (le_refl n) = (id : Stage n → Stage n) := funext (advance_self n)
    rw [he]
    exact IsClosedEmbedding.id
  | succ m h ih =>
    have he : advance (h.trans (Nat.le_succ m)) = step m ∘ advance h :=
      funext (advance_succ h)
    rw [he]
    exact (isClosedEmbedding_step m).comp ih

/-- A stage's image meets a later stage in exactly its finite bonding image. -/
theorem preimage_range_toLimit_of_le {n m : ℕ} (h : n ≤ m) :
    toLimit m ⁻¹' range (toLimit n) = range (advance h) := by
  ext x
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨y, (toLimit_injective m) ?_⟩
    exact (toLimit_advance h y).trans hy
  · rintro ⟨y, rfl⟩
    exact ⟨y, (toLimit_advance h y).symm⟩

/-- Every earlier stage lies in the image of a later stage. -/
theorem preimage_range_toLimit_of_ge {n m : ℕ} (h : m ≤ n) :
    toLimit m ⁻¹' range (toLimit n) = univ := by
  apply eq_univ_of_forall
  intro x
  exact ⟨advance h x, toLimit_advance h x⟩

/-- Every finite stage has closed image in the limit. -/
theorem isClosed_range_toLimit (n : ℕ) : IsClosed (range (toLimit n)) := by
  apply (isQuotientMap_quot_mk (r := Rel)).isClosed_preimage.mp
  apply isClosed_sigma_iff.2
  intro m
  change IsClosed (toLimit m ⁻¹' range (toLimit n))
  rcases le_total n m with h | h
  · rw [preimage_range_toLimit_of_le h]
    exact (isClosedEmbedding_advance h).isClosed_range
  · rw [preimage_range_toLimit_of_ge h]
    exact isClosed_univ

/-- Each finite stage is a closed subspace of the limit. -/
theorem isClosedEmbedding_toLimit (n : ℕ) : IsClosedEmbedding (toLimit n) :=
  ⟨isEmbedding_toLimit n, isClosed_range_toLimit n⟩

/-- The closed initial E₀ obstructs countable paracompactness of the limit. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Limit := by
  intro h
  let := h
  exact MisraE0.not_countablyParacompactSpace
    (isClosedEmbedding_toLimit 0).countablyParacompactSpace

/-- Every neighbourhood of an old point in an all-pairs attachment meets a fresh cell. -/
theorem exists_new_mem {X : Type*} [TopologicalSpace X] (x : X)
    {U : Set (Space (allPairs (X := X)))} (hU : IsOpen U) (hx : base allPairs x ∈ U) :
    ∃ z ∈ U, z ∉ range (base (allPairs (X := X))) := by
  have hV := hU.preimage (continuous_copy allPairs (x, x))
  have ha : MisraE0.apex false ∈ copy allPairs (x, x) ⁻¹' U := by
    change copy allPairs (x, x) (MisraE0.apex false) ∈ U
    simpa only [copy_apex, allPairs, Bool.false_eq_true, ite_false] using hx
  obtain ⟨δ, hδ⟩ := hV.2 false ha
  obtain ⟨α, hα⟩ := exists_gt δ
  obtain ⟨β, hβ, _⟩ := (hδ α hα).exists_mem_inter (hδ α hα)
  refine ⟨copy allPairs (x, x) (MisraE0.cell false α β), hβ, ?_⟩
  rintro ⟨a, ha⟩
  have he := congrArg (oldLabel allPairs) ha
  change (some a : Option X) = none at he
  contradiction

/-- Every finite stage has empty interior in the limit. -/
theorem interior_range_toLimit (n : ℕ) : interior (range (toLimit n)) = ∅ := by
  apply eq_empty_iff_forall_notMem.2
  intro z hz
  obtain ⟨x, rfl⟩ := interior_subset hz
  let U : Set (Stage (n + 1)) := toLimit (n + 1) ⁻¹' interior (range (toLimit n))
  have hU : IsOpen U := isOpen_interior.preimage (continuous_toLimit (n + 1))
  have hx : step n x ∈ U := by
    change toLimit (n + 1) (step n x) ∈ interior (range (toLimit n))
    rwa [← toLimit_step]
  obtain ⟨y, hy, hnew⟩ := exists_new_mem x hU hx
  apply hnew
  have hr : y ∈ toLimit (n + 1) ⁻¹' range (toLimit n) := by
    change toLimit (n + 1) y ∈ range (toLimit n)
    exact interior_subset (show toLimit (n + 1) y ∈ interior (range (toLimit n)) from hy)
  rw [preimage_range_toLimit_of_le (Nat.le_succ n)] at hr
  obtain ⟨a, ha⟩ := hr
  refine ⟨a, ?_⟩
  have he : advance (Nat.le_succ n) a = step n a := by
    rw [advance_succ (le_refl n), advance_self]
  exact he.symm.trans ha

/-- Each finite stage is nowhere dense in the limit. -/
theorem isNowhereDense_range_toLimit (n : ℕ) : IsNowhereDense (range (toLimit n)) := by
  change interior (closure (range (toLimit n))) = ∅
  rw [(isClosed_range_toLimit n).closure_eq]
  exact interior_range_toLimit n

/-- The finite-stage images cover the limit. -/
theorem iUnion_range_toLimit : ⋃ n, range (toLimit n) = (univ : Set Limit) := by
  apply eq_univ_of_forall
  intro z
  induction z using Quot.inductionOn with
  | h p => exact mem_iUnion.2 ⟨p.1, p.2, rfl⟩

/-- The all-pairs limit is meagre, being a countable union of closed nowhere dense stages. -/
theorem isMeagre_univ : IsMeagre (univ : Set Limit) := by
  rw [← iUnion_range_toLimit]
  exact isMeagre_iUnion (fun n ↦ (isNowhereDense_range_toLimit n).isMeagre)

end TopologyByExample.MisraAllPairs
