/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Characters
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Lifting cluster points of regular sequences

Starting with a cluster point in the full compact product, recursively
enlarge a countable set of coordinates. At each step take a subsequence
converging on the current coordinates, then include the exceptions to
density for this subsequence. The union captures every finite test on the
early coordinates while leaving all coordinates outside it free.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Set Filter Topology TopologicalSpace Function

variable {G : Type} [AddCommGroup G] {χ : G →+ (OmegaOne → UnitAddCircle)}
  {m : ℕ} {s : ℕ → G}

private abbrev Support := {J : Set OmegaOne // J.Countable}

private theorem extend_support (hd : DenseTails χ) (hs : MixedGroups.Regular m s)
    {y : OmegaOne → UnitAddCircle} (hy : MapClusterPt y atTop (χ ∘ s)) (A : Support) :
    ∃ B : Support, A.val ⊆ B.val ∧
      ∀ F : Finset OmegaOne, (∀ i ∈ F, i ∈ B.val → i ∈ A.val) →
        ∀ z : OmegaOne → UnitAddCircle, (∀ i, m • z i = 0) →
          (∀ i ∈ A.val, z i = y i) →
          ∀ U : OmegaOne → Set UnitAddCircle, (∀ i, U i ∈ 𝓝 (z i)) →
            ∃ᶠ n in atTop, ∀ i ∈ F, χ (s n) i ∈ U i := by
  classical
  have := A.property.to_subtype
  let π : (OmegaOne → UnitAddCircle) → (A.val → UnitAddCircle) := fun x i ↦ x i
  have hπ : Continuous π := continuous_pi fun i ↦ continuous_apply _
  obtain ⟨φ, hφ, ht⟩ := (hy.continuousAt_comp hπ.continuousAt).tendsto_subseq
  have hreg : MixedGroups.Regular m (s ∘ φ) :=
    ⟨hs.inj.comp hφ.injective, fun i ↦ hs.kill _, fun q hq w ↦
      (hs.finite q hq w).preimage hφ.injective.injOn⟩
  obtain ⟨J, hJ, htail⟩ := hd _ hreg
  refine ⟨⟨A.val ∪ J, A.property.union hJ⟩, subset_union_left, ?_⟩
  intro F hF z hz he U hU
  have hearly : ∀ᶠ n in atTop, ∀ i ∈ F, i ∈ A.val → χ (s (φ n)) i ∈ U i := by
    refine (eventually_all_finset F).mpr ?_
    intro i _
    by_cases hi : i ∈ A.val
    · have hUi : U i ∈ 𝓝 (y i) := he i hi ▸ hU i
      exact ((tendsto_pi_nhds.mp ht ⟨i, hi⟩).eventually hUi).mono fun _ h _ ↦ h
    · exact .of_forall fun _ h ↦ (hi h).elim
  have hlate := htail (F.filter (· ∉ A.val)) (by
    intro i hi hij
    obtain ⟨hi, hni⟩ := Finset.mem_filter.mp hi
    exact hni (hF i hi (.inr hij))) z hz U hU
  apply hφ.tendsto_atTop.frequently
  refine (hlate.and_eventually hearly).mono fun n hn i hi ↦ ?_
  by_cases hei : i ∈ A.val
  · exact hn.2 i hi hei
  · exact hn.1 i (Finset.mem_filter.mpr ⟨hi, hei⟩)

/-- Every torsion tuple extending the chosen countable projection of
`χ g` is a cluster point of the sequence of character values. -/
theorem cluster_extension (hr : Rich χ) (hd : DenseTails χ) (hs : MixedGroups.Regular m s) :
    ∃ J : Set OmegaOne, J.Countable ∧ ∃ g : G, m • g = 0 ∧
      ∀ z : OmegaOne → UnitAddCircle, (∀ i, m • z i = 0) →
        (∀ i ∈ J, z i = χ g i) → MapClusterPt z atTop (χ ∘ s) := by
  obtain ⟨y, -, hy⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt (χ ∘ s)
    (.of_forall fun _ ↦ mem_univ _)
  have hy0 : m • y = 0 := by
    have hc : Continuous fun z : OmegaOne → UnitAddCircle ↦ m • z := by fun_prop
    exact (isClosed_eq hc continuous_const).mem_of_mapClusterPt hy
      (.of_forall fun n ↦ show m • χ (s n) = 0 by rw [← map_nsmul, hs.kill, map_zero])
  choose next hsub hstep using extend_support hd hs hy
  let A (k : ℕ) : Support := next^[k] ⟨∅, countable_empty⟩
  have hsucc (k : ℕ) : A (k + 1) = next (A k) := iterate_succ_apply' ..
  have hmono : Monotone fun k ↦ (A k).val := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    change (A k).val ⊆ (A (k + 1)).val
    rw [hsucc]
    exact hsub _
  let J := ⋃ k, (A k).val
  have hJ : J.Countable := countable_iUnion fun k ↦ (A k).property
  obtain ⟨g, hg, he⟩ := hr s hs J hJ y (fun i ↦ congrFun hy0 i)
  refine ⟨J, hJ, g, hg, ?_⟩
  intro z hz heq
  refine mapClusterPt_iff_frequently.mpr ?_
  intro W hW
  rw [nhds_pi] at hW
  obtain ⟨F, U, hU, hw⟩ := Filter.mem_pi'.mp hW
  have h : ∀ᶠ k in atTop, ∀ i ∈ F, i ∈ J → i ∈ (A k).val := by
    refine (eventually_all_finset F).mpr ?_
    intro i _
    by_cases hi : i ∈ J
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hi
      exact (eventually_ge_atTop j).mono fun _ hle _ ↦ hmono hle hj
    · exact .of_forall fun _ hi' ↦ (hi hi').elim
  obtain ⟨k, hk⟩ := h.exists
  refine (hstep (A k) F ?_ z hz ?_ U hU).mono fun _ h ↦ hw h
  · intro i hi ha
    rw [← hsucc] at ha
    exact hk i hi (mem_iUnion_of_mem _ ha)
  · intro i hi
    have hij : i ∈ J := mem_iUnion_of_mem _ hi
    exact (heq i hij).trans (he i hij)

end TopologyByExample.OpenProblems.Resolved.FinalRows
