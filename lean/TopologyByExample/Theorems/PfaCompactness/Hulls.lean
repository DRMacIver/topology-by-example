/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Small witnesses and countable tightness for countably compact spaces

Closing off under cluster points and failures of finite covers bounds the size of a witness
to noncompactness by the continuum. Separately, the Gδ lemma of Dow and Juhász shows that
a regular countably compact space without an uncountable free sequence is countably tight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every noncompact countably compact set has a countably compact noncompact subset of
cardinality at most the continuum. -/
theorem exists_small_noncompact {A : Set X} (ha : IsCountablyCompact A)
    (hn : ¬IsCompact A) :
    ∃ B ⊆ A, #B ≤ 𝔠 ∧ IsCountablyCompact B ∧ ¬IsCompact B := by
  classical
  obtain ⟨x, hx⟩ : A.Nonempty := by
    by_contra he
    exact hn ((not_nonempty_iff_eq_empty.mp he).symm ▸ isCompact_empty)
  let a : A := ⟨x, hx⟩
  rw [isCompact_iff_finite_subcover] at hn
  push Not at hn
  obtain ⟨ι, U, ho, hcov, hbad⟩ := hn
  choose i hi using fun y : A ↦ mem_iUnion.mp (hcov y.property)
  have hesc (t : Finset A) : ∃ z : A, ∀ y ∈ t, z.val ∉ U (i y) := by
    obtain ⟨z, hz, h⟩ := not_subset.mp (hbad (t.image i))
    exact ⟨⟨z, hz⟩, fun y hy hzy ↦ h (mem_iUnion₂.mpr ⟨i y,
      Finset.mem_image_of_mem _ hy, hzy⟩)⟩
  choose witness hw using hesc
  have hcc : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.mp ha
  choose c _ hc using fun s : ℕ → A ↦ hcc.isCountablyCompact_univ.seq_clusterPt s
    (Eventually.of_forall fun _ ↦ mem_univ _)
  let F (s : ℕ → A) : Set A := insert (c s) (witness '' {t : Finset A | ↑t ⊆ range s})
  have hF (s) : #(F s) ≤ 𝔠 := by
    refine (le_aleph0_iff_set_countable.mpr ?_).trans aleph0_le_continuum
    have h : {t : Finset A | ↑t ⊆ range s}.Countable := by
      refine ((countable_ofPred_finite_subset (countable_range s)).preimage
        (show Function.Injective ((↑) : Finset A → Set A) from Finset.coe_injective)).mono ?_
      exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
    exact (h.image witness).insert _
  obtain ⟨H, haH, hsize, hclosed⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 F hF a
  have hH : IsCountablyCompact H := by
    refine isCountablyCompact_iff_forall_seq_clusterPt.mpr fun s hs ↦ ?_
    exact ⟨c s, hclosed s hs (mem_insert _ _), hc s⟩
  refine ⟨Subtype.val '' H, Subtype.coe_image_subset A H, mk_image_le.trans hsize,
    Subtype.isCountablyCompact_iff.mp hH, ?_⟩
  intro hk
  have hcover : Subtype.val '' H ⊆ ⋃ y : H, U (i y.val) := by
    rintro _ ⟨y, hy, rfl⟩
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hi y⟩
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover _ (fun _ ↦ ho _) hcover
  let T : Finset A := t.image Subtype.val
  obtain ⟨s, hs⟩ := (T.countable_toSet.insert a).exists_eq_range (insert_nonempty _ _)
  have hsH : range s ⊆ H := by
    rw [← hs]
    refine insert_subset haH ?_
    intro y hy
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp (show y ∈ T from hy)
    exact z.property
  have hwH : witness T ∈ H := by
    refine hclosed s (fun n ↦ hsH (mem_range_self n)) (mem_insert_of_mem _
      (mem_image_of_mem witness ?_))
    exact show ↑T ⊆ range s by rw [← hs]; exact subset_insert _ _
  obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ hwH))
  exact hw T y.val (Finset.mem_image_of_mem _ hy) hy'

/-- Countable compactness puts closure points in the Gδ-closure of the union of closures of
countable samples. In the absence of free sequences this union is closed. -/
theorem tight_of_countablyCompact_no_free [CountablyCompactSpace X] [RegularSpace X]
    (hn : ∀ x : OrdinalCombinatorics.OmegaOne → X, ¬IsFreeSeq x) : CountablyTightSpace X := by
  constructor
  intro A p hp
  let H := {y | ∃ D ⊆ A, D.Countable ∧ y ∈ closure D}
  by_contra hbad
  have hout : ∀ S ⊆ H, S.Countable → p ∉ closure S := by
    intro S hs hc hcl
    have : Countable S := hc.to_subtype
    choose D hd hdc hdcl using fun y : S ↦ hs y.property
    apply hbad
    refine ⟨⋃ y, D y, iUnion_subset hd, countable_iUnion hdc, ?_⟩
    refine closure_minimal ?_ isClosed_closure hcl
    exact fun y hy ↦ closure_mono (subset_iUnion D ⟨y, hy⟩) (hdcl ⟨y, hy⟩)
  have hG : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ p ∈ U n) →
      ((⋂ n, U n) ∩ H).Nonempty := by
    intro U hu
    choose V hv hvc hvu using fun n ↦
      exists_mem_nhds_isClosed_subset ((hu n).1.mem_nhds (hu n).2)
    choose s hs hsa using fun n : ℕ ↦ mem_closure_iff_nhds.mp hp (⋂ i ∈ Finset.range n, V i)
      ((biInter_finset_mem _).mpr fun i _ ↦ hv i)
    obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s
      (Eventually.of_forall fun _ ↦ mem_univ _)
    refine ⟨y, mem_iInter.mpr fun i ↦ hvu i ((hvc i).mem_of_mapClusterPt hy ?_),
      range s, range_subset_iff.mpr hsa, countable_range s,
      isClosed_closure.mem_of_mapClusterPt hy (Eventually.of_forall fun n ↦
        subset_closure (mem_range_self n))⟩
    filter_upwards [eventually_gt_atTop i] with n hn
    exact mem_iInter₂.mp (hs n) i (Finset.mem_range.mpr hn)
  obtain ⟨x, _, hx⟩ := exists_freeSeq_of_gDelta hG hout
  exact hn x hx

end TopologyByExample.CompactHausdorff
