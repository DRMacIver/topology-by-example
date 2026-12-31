/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoradialFan
public import TopologyByExample.Theorems.FiniteDimensionalFilterLimits
public import TopologyByExample.Theorems.HereditaryCompactTests
import all TopologyByExample.Theorems.PseudoradialFan
import all TopologyByExample.Theorems.HereditaryCompactTests
import Mathlib.Tactic.TypeStar

/-!
# Fréchet convergence from finite sets of filter limits

In a pseudoradial space with countable fan tightness we can approximate an
ultrafilter limit by limits of sequences that are also limits of the same
ultrafilter, provided the relevant complementary set is Lindelöf. Finite
dimension and symmetric specialisation allow us to isolate the required
limit up to indistinguishability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] {A U : Set X} {x : X}

/-- A countable family of open sets outside the ultrafilter covering
the points of the closure where it does not converge. -/
private theorem cover_nonlimits {p : Ultrafilter X}
    (hl : IsLindelof {y ∈ closure A | ¬ (p : Filter X) ≤ 𝓝 y}) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ V n ∉ p) ∧
      {y ∈ closure A | ¬ (p : Filter X) ≤ 𝓝 y} ⊆ ⋃ n, V n := by
  let W := {V : Set X | IsOpen V ∧ V ∉ p}
  have hc : {y ∈ closure A | ¬ (p : Filter X) ≤ 𝓝 y} ⊆ ⋃ V ∈ W, V := by
    intro y hy
    by_contra hn
    apply hy.2
    intro B hb
    obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hb
    exact mem_of_superset (show V ∈ p from by_contra fun h ↦
      hn (mem_biUnion ⟨ho, h⟩ hv)) hs
  obtain ⟨S, hs, hsc, hcov⟩ := hl.elim_countable_subcover_image
    (b := W) (c := id) (fun _ h ↦ h.1) hc
  have hem : ∅ ∈ W := ⟨isOpen_empty, Filter.empty_notMem (p : Filter X)⟩
  obtain ⟨V, he⟩ := (hsc.insert ∅).exists_eq_range (insert_nonempty ..)
  refine ⟨V, fun n ↦ insert_subset hem hs ?_, fun y hy ↦ ?_⟩
  · rw [he]
    exact mem_range_self n
  obtain ⟨Z, hz, hyz⟩ := mem_iUnion₂.mp (hcov hy)
  obtain ⟨n, rfl⟩ : Z ∈ range V := he ▸ mem_insert_of_mem _ hz
  exact mem_iUnion.mpr ⟨n, hyz⟩

/-- Isolate one limit of a proper filter among its limits, up to
indistinguishability. -/
private theorem isolate_limit [FiniteDimensionalSpace X] [R0Space X]
    (F : Filter X) [F.NeBot] (x : X) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, F ≤ 𝓝 y → 𝓝 y ≤ 𝓝 x := by
  let M := {Z : Set X | x ∉ Z ∧ ∃ y, F ≤ 𝓝 y ∧ Z = closure ({y} : Set X)}
  have hd : M.PairwiseDisjoint id := by
    rintro B ⟨-, y, -, rfl⟩ C ⟨-, z, -, rfl⟩ hn
    refine disjoint_left.mpr fun w hy hz ↦ hn ?_
    have h := (specializes_iff_mem_closure.mpr hy).trans
      (specializes_iff_mem_closure.mpr hz).symm
    exact Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr h.symm.mem_closure) isClosed_closure)
      (closure_minimal (singleton_subset_iff.mpr h.mem_closure) isClosed_closure)
  have hfin := TailDimension.disjoint_finite (F := F) (M := M) (fun _ h ↦ h.2) hd
  have hc : IsClosed (⋃₀ M) := hfin.isClosed_sUnion fun Z h ↦ by
    obtain ⟨y, -, rfl⟩ := h.2
    exact isClosed_closure
  refine ⟨_, hc.isOpen_compl, fun ⟨_, h, hx⟩ ↦ h.1 hx, fun y hy hf ↦ ?_⟩
  apply Specializes.nhds_le_nhds
  refine specializes_iff_mem_closure.mpr (by_contra fun h ↦ hy ?_)
  exact ⟨_, ⟨h, y, hf, rfl⟩, subset_closure rfl⟩

variable [RadialMore.Pseudo X]

/-- A sequence from an ultrafilter member can converge to an ultrafilter
limit in any prescribed open neighbourhood of a limit. -/
theorem sequence_at_filter_limit (h : FanTightness .fin X)
    {p : Ultrafilter X} (ha : A ∈ p) (hx : (p : Filter X) ≤ 𝓝 x)
    (hl : IsLindelof {y ∈ closure A | ¬ (p : Filter X) ≤ 𝓝 y})
    (ho : IsOpen U) (hxu : x ∈ U) :
    ∃ y ∈ U, (p : Filter X) ≤ 𝓝 y ∧ y ∈ seqClosure A := by
  by_cases hs : ∃ z ∈ A, x ∈ closure ({z} : Set X)
  · obtain ⟨z, hz, hzx⟩ := hs
    exact ⟨x, hxu, hx, fun _ ↦ z, fun _ ↦ hz, tendsto_const_nhds.mono_right
      (specializes_iff_mem_closure.mpr hzx).nhds_le_nhds⟩
  obtain ⟨V, hv, hcov⟩ := cover_nonlimits hl
  let P (n : ℕ) := A ∩ ⋂ i ≤ n, (V i)ᶜ
  have hp (n) : x ∈ closure (P n) := by
    apply mem_closure_iff_ultrafilter.mpr
    refine ⟨p, inter_mem ha ?_, hx⟩
    exact (biInter_mem (finite_Iic n)).mpr fun i _ ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (hv i).2
  obtain ⟨B, hb, hfin, hcl⟩ := h.out x P hp
  obtain ⟨u, r, hu, hr, hcluster⟩ := enumerate hfin hcl (by
    intro z hz hxz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact hs ⟨z, (hb i hi).1, hxz⟩)
  obtain ⟨y, hy, φ, hφ, ht⟩ :=
    RadialMore.Pseudo.subsequence_in_open ho hxu hcluster
  have hA : y ∈ seqClosure A := ⟨u ∘ φ, fun n ↦ (hb _ (hu (φ n))).1, ht⟩
  refine ⟨y, hy, ?_, hA⟩
  by_contra hn
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ⟨seqClosure_subset_closure hA, hn⟩)
  refine (show y ∈ (V i)ᶜ from (hv i).1.isClosed_compl.mem_of_tendsto ht ?_) hi
  filter_upwards [(hr.comp hφ.tendsto_atTop).eventually (eventually_ge_atTop i)] with n hn
  exact mem_iInter₂.mp (hb _ (hu (φ n))).2 i hn

variable [FiniteDimensionalSpace X] [R0Space X]

private theorem sequence_of_hl_closure (h : FanTightness .fin X)
    (hA : HereditarilyLindelofSpace (closure A)) (hx : x ∈ closure A) :
    x ∈ seqClosure A := by
  obtain ⟨p, ha, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  obtain ⟨V, hv, hxv, hsub⟩ := isolate_limit (p : Filter X) x
  let D := {y ∈ closure A | ¬ (p : Filter X) ≤ 𝓝 y}
  have hl : IsLindelof D := by
    have hl' := (HereditarilyLindelofSpace.isLindelof
      (Subtype.val ⁻¹' D : Set (closure A))).image continuous_subtypeVal
    rwa [image_preimage_eq_inter_range, Subtype.range_coe,
      inter_eq_self_of_subset_left (show D ⊆ closure A from sep_subset _ _)] at hl'
  obtain ⟨y, hy, ht, u, hu, hlim⟩ := h.sequence_at_filter_limit ha hp hl hv hxv
  exact ⟨u, hu, hlim.mono_right (hsub y hy ht)⟩

/-- Finite dimension with symmetric specialisation turns the fan selections
into convergent sequences in a hereditarily Lindelöf space. -/
theorem frechet_dimensional [HereditarilyLindelofSpace X] (h : FanTightness .fin X) :
    FrechetUrysohnSpace X :=
  ⟨fun _ _ hx ↦ sequence_of_hl_closure h inferInstance hx⟩

/-- Under hereditary paracompactness it suffices to work in the closure of
a countable witness to adherence. -/
theorem frechet_dimensional_hp [HereditarilyParacompactSpace X] (h : FanTightness .fin X) :
    FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have := h.countablyTight
  obtain ⟨S, hs, hc, hxs⟩ := CountablyTightSpace.out A x hx
  obtain ⟨u, hu, ht⟩ := sequence_of_hl_closure h (CompactRadialLayers.hl_closure hc) hxs
  exact ⟨u, fun n ↦ hs (hu n), ht⟩

end TopologyByExample.FanTightness
