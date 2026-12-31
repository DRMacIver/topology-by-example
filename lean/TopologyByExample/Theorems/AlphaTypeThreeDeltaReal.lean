/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeDeltaCover
public import TopologyByExample.Theorems.MetricRealcompactness
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.SparseTwin044
import all TopologyByExample.Theorems.AlphaTypeThreeDeltaCover
import all TopologyByExample.Theorems.MetricRealcompactness
import TopologyByExample.Theorems.DeltaSetSpaceCover
import Mathlib.Topology.UrysohnsLemma

/-!
# Realcompactness of normal Δ-spaces

A real-convergent ultrafilter on a normal countably metacompact space
meets every countable open cover. The Δ property gives a countably
complete ultrafilter extending the family of closed sets near the first
one. Below every measurable cardinal the extension contains a singleton,
providing the required limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

/-- A real-convergent ultrafilter on a normal countably metacompact space
contains a member of each countable open cover. -/
theorem meets_cover [NormalSpace X] [CountablyMetacompactSpace X]
    {p : Ultrafilter X} (hp : RealConvergent (p : Filter X)) :
    ¬ ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ U n ∉ p) ∧ (⋃ n, U n) = univ := by
  rintro ⟨U, hu, he⟩
  let F (n : ℕ) := ⋂ i ∈ Iic n, (U i)ᶜ
  have hf (n) : IsClosed (F n) := isClosed_biInter fun i _ ↦ (hu i).1.isClosed_compl
  have hm : Antitone F := fun _ _ h ↦ biInter_subset_biInter_left (Iic_subset_Iic.mpr h)
  have hfp (n) : F n ∈ p := (biInter_mem (finite_Iic n)).mpr fun i _ ↦
    Ultrafilter.compl_mem_iff_notMem.mpr (hu i).2
  have hem : (⋂ n, F n) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    exact mem_iInter₂.mp (mem_iInter.mp hx n) n self_mem_Iic hn
  obtain ⟨V, hv, hfv, hve⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf hm hem
  choose f hf₀ hf₁ _ using fun n ↦ exists_continuous_zero_one_of_isClosed
    (hf n) (hv n).isClosed_compl (disjoint_compl_right_iff_subset.mpr (hfv n))
  let g (x : X) (n : ℕ) := f n x
  have hg : Continuous g := continuous_pi fun n ↦ (f n).continuous
  have ht : Tendsto g (p : Filter X) (𝓝 0) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    exact (show ∀ᶠ x in (p : Filter X), x ∈ F n from hfp n).mono fun _ hx ↦ (hf₀ n hx).symm
  obtain ⟨x, hx⟩ := hp.mem_range_of_tendsto hg ht
  have hxv : x ∉ ⋂ n, V n := by rw [hve]; exact notMem_empty _
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hxv)
  exact one_ne_zero ((hf₁ n hn).symm.trans (congrFun hx n))

omit [TopologicalSpace X] in
/-- Countable completeness can be checked on sequences. -/
private theorem complete_of_sequences {q : Ultrafilter X}
    (h : ∀ S : ℕ → Set X, (∀ n, S n ∈ q) → (⋂ n, S n) ∈ q) :
    CountableInterFilter (q : Filter X) := by
  constructor
  intro S hs hm
  rcases S.eq_empty_or_nonempty with rfl | hne
  · rw [sInter_empty]
    exact univ_mem
  have := hs.to_subtype
  have := hne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat S
  refine mem_of_superset (h (fun n ↦ (e n).val) fun n ↦ hm _ (e n).property)
    fun x hx ↦ mem_sInter.mpr fun A hA ↦ ?_
  obtain ⟨n, hn⟩ := he ⟨A, hA⟩
  rw [← show (e n).val = A from congrArg Subtype.val hn]
  exact mem_iInter.mp hx n

/-- If the extension contains a singleton, the original ultrafilter
converges to the corresponding point. -/
private theorem limit_of_near {p q : Ultrafilter X} (hq : ∀ F, Near p F → F ∈ q)
    {x : X} (hx : {x} ∈ q) : (p : Filter X) ≤ 𝓝 x := by
  refine le_nhds_iff.mpr fun U hxu hu ↦ ?_
  by_contra h
  have hc : Uᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr h
  have hn : Uᶜ ∈ q := hq _ ⟨hu.isClosed_compl, fun _ _ hs ↦ mem_of_superset hc hs⟩
  exact Ultrafilter.compl_mem_iff_notMem.mp hn
    (mem_of_superset hx (singleton_subset_iff.mpr hxu))

/-- A normal T₁ Δ-space below every measurable cardinal is realcompact. -/
theorem realcompact [T1Space X] [NormalSpace X] [BelowMeasurable X] (h : DeltaSetSpace X) :
    RealcompactSpace X := by
  have : T4Space X := ⟨⟩
  have := h.countablyMetacompact
  refine RealcompactSpace.of_real_ultrafilters fun p hp ↦ ?_
  obtain ⟨q, hq⟩ := extend_near p
  have hc : CountableInterFilter (q : Filter X) :=
    complete_of_sequences fun _ hs ↦ all_inter h hq (meets_cover hp) hs
  obtain ⟨x, hx⟩ := BelowMeasurable.out q hc
  exact ⟨x, limit_of_near hq hx⟩

/-- In a completely normal space apply the same argument to all subspaces. -/
theorem hereditarilyRealcompact [T1Space X] [CompletelyNormalSpace X] [hb : BelowMeasurable X]
    (h : DeltaSetSpace X) : HereditarilyRealcompactSpace X := by
  constructor
  intro A
  have : BelowMeasurable A := BelowMeasurable.of_injective Subtype.val_injective hb
  exact realcompact (of_injective continuous_subtypeVal Subtype.val_injective h)

end TopologyByExample.DeltaSetSpace
