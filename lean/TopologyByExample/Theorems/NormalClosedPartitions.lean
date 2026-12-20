/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParacompactRelative
public import TopologyByExample.Theorems.PseudocompactMeta
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Topology.UrysohnsLemma

/-!
# Countable closed partitions of normal spaces

Separate each pair of pieces by a continuous real function. In the range
of the combined map, the closures of the images of the pieces are disjoint.
Thus Sierpiński's theorem applies wherever the image has compact connected
closure. Neither the space nor the pieces need to be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NormalClosedPartitions

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- Represent a countable closed partition on a metrizable continuous image.
The closures of the images of distinct pieces are still disjoint. -/
theorem represent (f : X → ℕ) (hf : ∀ n, IsClosed {x | f x = n}) :
    ∃ g : X → ℕ × ℕ → ℝ, Continuous g ∧
      Pairwise (Function.onFun Disjoint fun n ↦
        closure (rangeFactorization g '' {x | f x = n})) := by
  have sep (i j : ℕ) : ∃ u : C(X, ℝ), EqOn u 0 {x | f x = i} ∧
      (i ≠ j → EqOn u 1 {x | f x = j}) := by
    by_cases h : i = j
    · exact ⟨0, fun _ _ ↦ rfl, fun hn ↦ (hn h).elim⟩
    obtain ⟨u, hu, hv, -⟩ := exists_continuous_zero_one_of_isClosed (hf i) (hf j)
      (disjoint_left.mpr fun _ hi hj ↦ h (hi.symm.trans hj))
    exact ⟨u, hu, fun _ ↦ hv⟩
  choose u hu hv using sep
  let g (x : X) (p : ℕ × ℕ) := u p.1 p.2 x
  refine ⟨g, continuous_pi fun p ↦ (u p.1 p.2).continuous, fun i j hij ↦ ?_⟩
  let e (y : range g) := y.val (i, j)
  have he : Continuous e := (continuous_apply _).comp continuous_subtypeVal
  have zero : closure (rangeFactorization g '' {x | f x = i}) ⊆ e ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage he)
    rintro _ ⟨x, hx, rfl⟩
    exact hu i j hx
  have one : closure (rangeFactorization g '' {x | f x = j}) ⊆ e ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage he)
    rintro _ ⟨x, hx, rfl⟩
    exact hv i j hij hx
  exact disjoint_left.mpr fun _ hi hj ↦
    zero_ne_one ((mem_singleton_iff.mp (zero hi)).symm.trans (mem_singleton_iff.mp (one hj)))

omit [NormalSpace X] in
private theorem constant {f : X → ℕ} {g : X → ℕ × ℕ → ℝ} (hg : Continuous g)
    (hd : Pairwise (Function.onFun Disjoint fun n ↦
      closure (rangeFactorization g '' {x | f x = n})))
    {U : Set X} (hU : IsPreconnected U)
    (hc : IsCompact (closure (rangeFactorization g '' U))) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    f x = f y := by
  have ha : Continuous (rangeFactorization g) := hg.subtype_mk _
  have hs := IsPreconnected.subsingleton_setOf_inter_nonempty (fun _ ↦ isClosed_closure) hd
    (hU.image _ ha.continuousOn).closure hc (by
      rintro ⟨z, w, rfl⟩ _
      exact mem_iUnion.mpr ⟨f w, subset_closure (mem_image_of_mem _ rfl)⟩)
  exact hs ⟨_, subset_closure (mem_image_of_mem _ hx), subset_closure (mem_image_of_mem _ rfl)⟩
    ⟨_, subset_closure (mem_image_of_mem _ hy), subset_closure (mem_image_of_mem _ rfl)⟩

variable [PreconnectedSpace X]

/-- A connected pseudocompact normal space is σ-connected. -/
theorem pseudocompact [PseudocompactSpace X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  obtain ⟨g, hg, hd⟩ := represent f hf
  have := PseudocompactSpace.of_surjective (hg.subtype_mk _)
    (rangeFactorization_surjective (f := g))
  have : CompactSpace (range g) := compactSpace_of_pseudocompact_metacompact
  exact constant hg hd isPreconnected_univ isClosed_closure.isCompact (mem_univ x) (mem_univ y)

variable [LocallyConnectedSpace X]

/-- It suffices that each point have a neighbourhood covered by finitely many
members of each open cover of the whole space. -/
theorem local_test (h : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowOpen V univ) :
    RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  obtain ⟨g, hg, hd⟩ := represent f hf
  have ha : Continuous (rangeFactorization g) := hg.subtype_mk _
  have ho : IsOpen {z | f z = f x} := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    obtain ⟨V, hV, hv, hw⟩ := h z
    let U := connectedComponentIn V z
    have hzU : z ∈ U := mem_connectedComponentIn hv
    have hu : WayBelowOpen (rangeFactorization g '' U) univ :=
      (hw.image ha).mono (image_mono (connectedComponentIn_subset _ _)) (subset_univ _)
    refine ⟨U, fun w hw ↦ ?_, hV.connectedComponentIn, hzU⟩
    exact (constant hg hd isPreconnected_connectedComponentIn
      hu.isCompact_closure_of_paracompact hw hzU).trans hz
  have hcl : IsClopen {z | f z = f x} := ⟨hf _, ho⟩
  exact Eq.symm (show y ∈ {z | f z = f x} by rw [hcl.eq_univ ⟨x, rfl⟩]; trivial)

/-- Core-compactness supplies the required neighbourhoods. -/
theorem core [CoreCompactSpace X] : RadialMore.SigmaConnected X :=
  local_test fun x ↦ CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)

/-- Compact neighbourhoods also suffice. -/
theorem weak [WeaklyLocallyCompactSpace X] : RadialMore.SigmaConnected X := by
  apply local_test
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  refine ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    subset_univ _, fun U ho hc ↦ ?_⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image ho
    (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hc)
  exact ⟨F, hf, hfin, interior_subset.trans (by simpa only [sUnion_eq_biUnion] using hcov)⟩

end TopologyByExample.NormalClosedPartitions
