/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.FeebleDenseSets
import all TopologyByExample.Theorems.Consolidated.GeneralLayer032
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Tactic

/-!
# The completion of a locally pseudocompact group

A pseudocompact subspace of a complete Hausdorff uniform space
has compact closure and meets every nonempty relative Gδ there.
Apply this to an identity neighbourhood in the two-sided completion,
using the group structure constructed for TBE-OP-0117.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open scoped Uniformity
open UniformSpace

variable {Y Z : Type} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem compact_range [UniformSpace Z] [CompleteSpace Z] {f : Y → Z}
    (hf : Continuous f) : IsCompact (closure (range f)) := by
  classical
  refine isCompact_iff_totallyBounded_isComplete.mpr ⟨TotallyBounded.closure ?_,
    isClosed_closure.isComplete⟩
  intro d hd
  by_contra h
  obtain ⟨u, hu, hdu⟩ := comp_mem_uniformity_sets hd
  obtain ⟨v, hv, hsv, hvu⟩ := comp_symm_mem_uniformity_sets hu
  have hex (s : Finset Y) : ∃ y, ∀ x ∈ s, (f y, f x) ∉ d := by
    by_contra! he
    apply h
    refine ⟨_, s.finite_toSet.image f, ?_⟩
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, hx, hy⟩ := he y
    exact mem_iUnion₂.mpr ⟨f x, mem_image_of_mem f hx, hy⟩
  obtain ⟨a, -, ha⟩ := exists_seq_of_forall_finset_exists (fun _ : Y ↦ True)
    (fun x y ↦ (f y, f x) ∉ d) (fun s _ ↦ (hex s).imp fun _ hy ↦ ⟨trivial, hy⟩)
  let U (x : Y) := interior (f ⁻¹' SetRel.ball v (f x))
  have hU (x : Y) : U x ∈ 𝓝 x :=
    interior_mem_nhds.mpr (hf.continuousAt (SetRel.ball_mem_nhds _ hv))
  obtain ⟨b, hb⟩ := FeeblyCompactSpace.of_completelyRegular (fun n ↦ U (a n))
    (fun _ ↦ isOpen_interior) (fun _ ↦ nonempty_of_mem (hU _))
  have hab (n : ℕ) (hn : (U b ∩ U (a n)).Nonempty) :
      (f b, f (a n)) ∈ u ∧ (f (a n), f b) ∈ u := by
    obtain ⟨y, hy, hz⟩ := hn
    have h1 : (f y, f b) ∈ v :=
      (show y ∈ f ⁻¹' SetRel.ball v (f b) from interior_subset hy)
    have h2 : (f y, f (a n)) ∈ v :=
      (show y ∈ f ⁻¹' SetRel.ball v (f (a n)) from interior_subset hz)
    exact ⟨hvu ⟨_, hsv.symm _ _ h1, h2⟩, hvu ⟨_, hsv.symm _ _ h2, h1⟩⟩
  obtain ⟨m, hm⟩ := (hb _ (hU _)).exists
  obtain ⟨n, hn, hmn⟩ := ((hb _ (hU _)).and_eventually (eventually_gt_atTop m)).exists
  exact ha m n hmn (hdu ⟨_, (hab n hn).2, (hab m hm).1⟩)

theorem meets [TopologicalSpace Z] [RegularSpace Z] {f : Y → Z} (hf : Continuous f)
    {z : Z} (hz : z ∈ closure (range f)) (U : ℕ → Set Z) (hu : ∀ n, U n ∈ 𝓝 z) :
    ∃ y : Y, ∀ n, f y ∈ U n := by
  choose V hv hsub using fun n ↦ exists_mem_nhds_isClosed_subset (hu n)
  let W (k : ℕ) := ⋂ n ∈ Finset.range (k + 1), interior (V n)
  have hw (n : ℕ) : W n ∈ 𝓝 z :=
    (biInter_mem (Finset.finite_toSet _)).mpr fun i _ ↦ interior_mem_nhds.mpr (hv i)
  have hw' (n : ℕ) : (f ⁻¹' W n).Nonempty := by
    obtain ⟨_, ha, y, rfl⟩ := mem_closure_iff_nhds.mp hz _ (hw n)
    exact ⟨y, ha⟩
  obtain ⟨y, hy⟩ := FeeblyCompactSpace.of_completelyRegular (fun n ↦ f ⁻¹' W n)
    (fun n ↦ (isOpen_biInter_finset fun _ _ ↦ isOpen_interior).preimage hf) hw'
  refine ⟨y, fun n ↦ (hsub n).2 ?_⟩
  by_contra hn
  obtain ⟨k, ⟨w, h1, h2⟩, hk⟩ :=
    ((hy _ (hf.continuousAt ((hsub n).1.isOpen_compl.mem_nhds hn))).and_eventually
      (eventually_ge_atTop n)).exists
  exact h1 (interior_subset (mem_iInter₂.mp h2 n (Finset.mem_range.mpr (by omega))))

/-- Every countable family of neighbourhoods of any point meets the image. -/
def Thick {G H : Type} [TopologicalSpace H] (j : G → H) : Prop :=
  ∀ h : H, ∀ V : ℕ → Set H, (∀ n, V n ∈ 𝓝 h) → ∃ x, ∀ n, j x ∈ V n

theorem thick_of_local {G H : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    (j : G →* H) (hd : IsDenseInducing j) (S : Set G) (hs : S ∈ 𝓝 (1 : G))
    [PseudocompactSpace S] : Thick j := by
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  intro h V hV
  let f : S → H := fun x ↦ j x
  have he : range f = j '' S := by
    change range (j ∘ (Subtype.val : S → G)) = _
    rw [range_comp, Subtype.range_val]
  have hc : closure (range f) ∈ 𝓝 (1 : H) := by
    rw [he, ← j.map_one]
    exact hd.closure_image_mem_nhds hs
  have ht : ∀ᶠ y in 𝓝 h, y⁻¹ * h ∈ closure (range f) :=
    ((continuous_inv.mul continuous_const).tendsto h).eventually
      (show ∀ᶠ z in 𝓝 (h⁻¹ * h), z ∈ closure (range f) by simpa using hc)
  obtain ⟨_, hy, a, rfl⟩ := mem_closure_iff_nhds.mp (hd.dense h) _ ht
  have hw (n : ℕ) : (fun z ↦ j a * z) ⁻¹' V n ∈ 𝓝 ((j a)⁻¹ * h) :=
    (continuous_const.mul continuous_id).continuousAt (by simpa using hV n)
  obtain ⟨x, hx⟩ := meets (hd.continuous.comp continuous_subtypeVal) hy _ hw
  exact ⟨a * x.val, fun n ↦ by rw [map_mul]; exact hx n⟩

open Solutions.Projective

theorem hull (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (S : Set G) (hs : S ∈ 𝓝 (1 : G)) [PseudocompactSpace S] :
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (j : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ LocallyCompactSpace H ∧
      IsEmbedding j ∧ Thick j := by
  let _ := both G
  obtain ⟨grp, top, hm⟩ := group_structure (G := G)
  let j : G →* Completion G := MonoidHom.mk' (fun g ↦ ↑g) hm
  have hd : IsDenseInducing j := Completion.isDenseInducing_coe
  have hk : IsCompact (closure (j '' S)) := by
    rw [← Subtype.range_val (s := S), ← range_comp]
    exact compact_range (hd.continuous.comp continuous_subtypeVal)
  exact ⟨Completion G, grp, inferInstance, j, top, inferInstance,
    hk.locallyCompactSpace_of_mem_nhds_of_group (hd.closure_image_mem_nhds hs),
    ⟨hd.isInducing, Completion.coe_injective _⟩, thick_of_local j hd S hs⟩

end TopologyByExample.OpenProblems.Resolved.HaarAction
