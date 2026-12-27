/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.LocallyFinite
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.NyikosExtensions.Bases

/-!
# Locally finite neighbourhoods of escaping sequences

An escaping sequence eventually misses every compact set. In a locally
compact Hausdorff first countable space of weight below the bounding
number, simultaneous shrinking gives a locally finite family of compact
neighbourhoods along the sequence. A locally finite sum of continuous
bump functions separates the sequence from the outside of this family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos.Local

open CardinalCharacteristics OpenProblems

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] [LocallyCompactSpace Y]
variable {v : ℕ → Y}

/-- A locally finite family of compact neighbourhoods for a sequence
with no cluster point. -/
theorem exists_neighbourhoods [FirstCountableTopology Y]
    (hw : topWeight Y < boundingNumber) (hn : ∀ y, ¬ MapClusterPt y atTop v) :
    ∃ K : ℕ → Set Y, LocallyFinite K ∧ (∀ n, IsCompact (K n)) ∧ ∀ n, K n ∈ 𝓝 (v n) := by
  obtain ⟨B, hB, hc⟩ := exists_basis Y
  choose U hU using fun n ↦ (𝓝 (v n)).exists_antitone_basis
  let P (b : B) (n k : ℕ) := IsCompact (closure b.val) → Disjoint (U n k) (closure b.val)
  have he (b : B) : ∀ᶠ n in atTop, ∀ᶠ k in atTop, P b n k := by
    by_cases h : IsCompact (closure b.val)
    · have hv : ∀ᶠ n in atTop, v n ∉ closure b.val := by
        by_contra hc'
        obtain ⟨y, -, φ, hφ, hy⟩ := h.tendsto_subseq' (show ∃ᶠ n in atTop, v n ∈ closure b.val
          from hc')
        exact hn y (hy.mapClusterPt.of_comp hφ.tendsto_atTop)
      refine hv.mono fun n hnv ↦ ?_
      obtain ⟨j, hj⟩ := (hU n).mem_iff.mp (isClosed_closure.isOpen_compl.mem_nhds hnv)
      exact eventually_atTop.mpr ⟨j, fun k hk _ ↦
        disjoint_left.mpr fun _ hx ↦ hj ((hU n).antitone hk hx)⟩
    exact Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ hp ↦ (h hp).elim
  obtain ⟨f, hf⟩ := eventual_choice (hc.trans_lt hw) P he
  have hfin : LocallyFinite (fun n ↦ U n (f n)) := by
    intro y
    obtain ⟨C, hC, hy⟩ := exists_compact_mem_nhds y
    obtain ⟨W, hw, hyw, hwc⟩ := hB.mem_nhds_iff.mp hy
    have hk : IsCompact (closure W) := hC.of_isClosed_subset isClosed_closure
      (closure_minimal hwc hC.isClosed)
    obtain ⟨k, h⟩ := eventually_atTop.mp (hf ⟨W, hw⟩)
    refine ⟨W, (hB.isOpen hw).mem_nhds hyw, (finite_Iio k).subset ?_⟩
    rintro n ⟨x, hx, hxw⟩
    exact lt_of_not_ge fun hnk ↦ disjoint_left.mp (h n hnk hk) hx (subset_closure hxw)
  choose C hC hcv using fun n ↦ exists_compact_mem_nhds (v n)
  refine ⟨fun n ↦ closure (U n (f n)) ∩ C n,
    hfin.closure.subset (fun _ ↦ inter_subset_left), ?_, ?_⟩
  · exact fun n ↦ (hC n).inter_left isClosed_closure
  exact fun n ↦ inter_mem (mem_of_superset ((hU n).mem _) subset_closure) (hcv n)

/-- A continuous function equal to one along the sequence and zero
outside the union of the chosen neighbourhoods. -/
theorem exists_peak {K : ℕ → Set Y} (hK : LocallyFinite K) (hk : ∀ n, K n ∈ 𝓝 (v n)) :
    ∃ f : Y → ℝ, Continuous f ∧ (∀ n, f (v n) = 1) ∧ Function.support f ⊆ ⋃ n, K n := by
  choose g hg hzero _ hbound using fun n ↦ exists_continuous_one_zero_of_isCompact
    (isCompact_singleton (x := v n)) (isOpen_interior (s := K n)).isClosed_compl
    (disjoint_compl_right_iff_subset.mpr
      (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr (hk n))))
  have hfin : LocallyFinite fun n ↦ Function.support (g n) :=
    hK.subset fun n _ hx ↦ by_contra fun h ↦ hx (hzero n (fun h' ↦ h (interior_subset h')))
  let F (x : Y) := ∑ᶠ n, g n x
  have hF : Continuous F := continuous_finsum (fun n ↦ (g n).continuous) hfin
  refine ⟨fun x ↦ min (F x) 1, hF.min continuous_const, fun n ↦ min_eq_right ?_, ?_⟩
  · have hn : g n (v n) = 1 := hg n rfl
    exact hn.ge.trans (single_le_finsum n (hfin.point_finite (v n))
      fun j ↦ (hbound j (v n)).1)
  · intro x hx
    by_contra hn
    have h (n : ℕ) : g n x = 0 :=
      hzero n (fun h ↦ hn (mem_iUnion.mpr ⟨n, interior_subset h⟩))
    apply hx
    simp [F, h]

end TopologyByExample.Nyikos.Local
