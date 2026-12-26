/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CwManifoldKernel
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.CwManifoldCycles
import all TopologyByExample.Theorems.CwManifoldConvex
import all TopologyByExample.Theorems.CwManifoldKernel

/-!
# Point detection of the top homology of a manifold

In and above the dimension, removing a compact set inside a chart gives
an injection on homology. If a class comes from every punctured space,
cover a compact support by finitely many open chart pieces whose closures
the class can avoid. Mayer–Vietoris lets us drop one piece at a time from
the support. Compactness and second countability of the manifold are
unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LocalModels.Fundamental

noncomputable section

universe u

variable {F : Type} [Field F] {X : Type u} [TopologicalSpace X]
  {A B : Set X} {n j : ℕ} {f : E.{u} n → X}

/-- A chart through a given point parametrised by the whole model vector space. -/
public theorem chart_through {x : X} (hx : At x (Fin (n + 1) → ℝ)) :
    ∃ f : ULift.{u} (Fin (n + 1) → ℝ) → X, IsOpenEmbedding f ∧ f 0 = x := by
  obtain ⟨e, he⟩ := hx.change Homeomorph.ulift.{u, 0}.symm
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source he))
  let b := OpenPartialHomeomorph.univBall (e x) r
  let g := b.trans e.symm
  have hg : g.source = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    have hz : z ∈ b.source := by simp only [OpenPartialHomeomorph.univBall_source, mem_univ, b]
    refine ⟨hz, hs ?_⟩
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact b.map_source hz
  refine ⟨g, g.isOpenEmbedding hg, ?_⟩
  change e.symm (b 0) = x
  rw [show b 0 = e x from OpenPartialHomeomorph.univBall_apply_zero _ _, e.left_inv he]

/-- The complement of a compact subset of Euclidean space has no homology
in or above the dimension. -/
public theorem complement_vanish (F : Type) [Field F] (hn : 1 ≤ n) (hj : n < j)
    {K : Set (ULift.{u} (Fin (n + 1) → ℝ))} (hk : IsCompact K) :
    Subsingleton (SingularHomology F (Kᶜ : Set _) j) := by
  refine subsingleton_of_forall_eq 0 fun z ↦ ?_
  have b := convexBasis.{u} F hn
  obtain ⟨L, hL, e, w, hw⟩ := b.approx hk (subset_univ _) z
  have h := hL.drop.higher b.compact b.inter (fun D hD ↦ (b.basic D hD).1) j hj
  rw [← hw, h.elim w 0, map_zero]

variable [T2Space X]

/-- Removing a compact subset of one chart gives an injection in and
above the dimension. No global manifold hypothesis is needed. -/
public theorem complement_injective (F : Type) [Field F] (hn : 1 ≤ n) (hj : n < j)
    {f : ULift.{u} (Fin (n + 1) → ℝ) → X} (hf : IsOpenEmbedding f)
    (ha : IsCompact A) (hs : A ⊆ range f) :
    Function.Injective (singularHomologyMap F (mvInclUToX Aᶜ) j) := by
  have he : f '' (f ⁻¹' A) = A := image_preimage_eq_of_subset hs
  have hk := hf.isEmbedding.isCompact_iff.mpr (he.symm ▸ ha : IsCompact (f '' (f ⁻¹' A)))
  have h : Subsingleton (H F (range f ∩ Aᶜ) j) := by
    have := complement_vanish F hn hj hk
    exact he ▸ (Homeomorph.singularHomologyEquiv F
      (inside hf (f ⁻¹' A)) j).symm.toEquiv.subsingleton
  have hc : range f ∪ Aᶜ = univ := by grind
  rw [injective_iff_map_eq_zero]
  intro z hz
  have hm : mayerVietorisOut F (range f) (Aᶜ : Set X) j (0, z) = 0 := by
    rw [mayerVietorisOut_apply, map_zero, zero_add]
    exact hz
  obtain ⟨w, hw⟩ := (mayerVietoris_exact_mid F hf.isOpen_range ha.isClosed.isOpen_compl
    hc j _).mp hm
  rw [h.elim w 0, map_zero] at hw
  exact congrArg Prod.snd hw.symm

private def Carried (z : SingularHomology F X j) (A : Set X) : Prop :=
  ∃ w, singularHomologyMap F (mvInclUToX A) j w = z

variable {z : SingularHomology F X j}

omit [T2Space X] in
private theorem ambient (h : A ⊆ B) (w : H F A j) :
    singularHomologyMap F (mvInclUToX B) j (push h j w) =
      singularHomologyMap F (mvInclUToX A) j w :=
  congrArg (fun m ↦ m.hom w) (singularHomologyMap_comp F (mvInclUToX B) (incl h) j).symm

omit [T2Space X] in
private theorem Carried.mono (ha : Carried z A) (h : A ⊆ B) : Carried z B := by
  obtain ⟨w, rfl⟩ := ha
  exact ⟨push h j w, ambient _ _⟩

private theorem Carried.inter (hn : 1 ≤ n) (hj : n < j) (hf : IsOpenEmbedding f)
    (ha : IsOpen A) (hb : IsOpen B) (hk : IsCompact (A ∪ B)ᶜ) (hs : (A ∪ B)ᶜ ⊆ range f)
    (a : Carried z A) (b : Carried z B) : Carried z (A ∩ B) := by
  obtain ⟨x, hx⟩ := a
  obtain ⟨y, hy⟩ := b
  have hin := complement_injective F hn hj hf hk hs
  rw [compl_compl] at hin
  obtain ⟨w, hw, -⟩ := glue ha hb x y (hin (by rw [ambient, ambient, hx, hy]))
  exact ⟨w, (ambient inter_subset_left w).symm.trans (by rw [hw, hx])⟩

omit [T2Space X] in
private theorem compact_carrier (z : SingularHomology F X j) :
    ∃ K : Set X, IsCompact K ∧ Carried z K := by
  let e := homotopyEquivSingularHomologyEquiv F (Homeomorph.Set.univ X).toHomotopyEquiv j
  obtain ⟨v, rfl⟩ := e.surjective z
  obtain ⟨K, hk, hs, h⟩ := supported v
  obtain ⟨w, hw⟩ := h K hs (Subset.refl _)
  exact ⟨K, hk, w, (ambient hs w).symm.trans (congrArg e hw)⟩

private def Patch (z : SingularHomology F X j) (n : ℕ) (U : Set X) : Prop :=
  IsOpen U ∧ ∃ (B : Set X) (f : E.{u} n → X),
    U ⊆ B ∧ IsCompact B ∧ IsOpenEmbedding f ∧ B ⊆ range f ∧ Carried z Bᶜ

omit [T2Space X] in
private theorem patches_open (ha : Hull (Patch z n) A) : IsOpen A := by
  induction ha with
  | empty => exact isOpen_empty
  | union _ hb ih => exact ih.union hb.1

private theorem remove_patches (hn : 1 ≤ n) (hj : n < j)
    (ha : Hull (Patch z n) A) (hz : Carried z A) : z = 0 := by
  induction ha with
  | empty =>
    obtain ⟨w, rfl⟩ := hz
    rw [(isEmpty_singularHomology_subsingleton F (X := (∅ : Set X)) j).elim w 0, map_zero]
  | @union A U ha hu ih =>
    have h₀ := (patches_open ha).union hu.1
    obtain ⟨_, B, f, hu, hb, hf, hs, hc⟩ := hu
    have hl : ((A ∪ U) ∪ Bᶜ)ᶜ ⊆ B := by grind
    have hk := hb.of_isClosed_subset (h₀.union hb.isClosed.isOpen_compl).isClosed_compl hl
    have hz' := hz.inter hn hj hf h₀ hb.isClosed.isOpen_compl hk (hl.trans hs) hc
    exact ih (hz'.mono (by grind))

/-- A class in or above the dimension which can be represented away from
each point vanishes. -/
public theorem top_detected (F : Type) [Field F] (hn : 1 ≤ n) (hj : n < j)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) (z : SingularHomology F X j)
    (hz : ∀ x : X, ∃ w, singularHomologyMap F (mvInclUToX ({x}ᶜ : Set X)) j w = z) :
    z = 0 := by
  obtain ⟨K, hk, hs⟩ := compact_carrier z
  have small (x : X) : ∃ U, Patch z n U ∧ x ∈ interior U := by
    obtain ⟨v, hv⟩ := hz x
    obtain ⟨L, hl, hL, hw⟩ := supported v
    obtain ⟨g, hg, hx⟩ := chart_through (h x)
    have ho : range g ∩ Lᶜ ∈ 𝓝 x :=
      (hg.isOpen_range.inter hl.isClosed.isOpen_compl).mem_nhds
        ⟨⟨0, hx⟩, fun e ↦ hL e (mem_singleton x)⟩
    rw [← hx] at ho
    obtain ⟨t, ht, he⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
      (hg.continuous.continuousAt.preimage_mem_nhds ho)
    let B := g '' closedBall 0 t
    have hB : x ∈ interior B := by
      rw [← hx]
      exact interior_maximal (image_mono ball_subset_closedBall) (hg.isOpenMap _ isOpen_ball)
        (mem_image_of_mem g (mem_ball_self ht))
    have i : Bᶜ ⊆ ({x}ᶜ : Set X) :=
      compl_subset_compl.mpr (singleton_subset_iff.mpr (interior_subset hB))
    have j' : L ⊆ Bᶜ := fun _ e a ↦ (image_subset_iff.mpr he a).2 e
    obtain ⟨w, hw'⟩ := hw _ i j'
    refine ⟨interior B, ⟨isOpen_interior, B, g, interior_subset,
      (isCompact_closedBall _ _).image hg.continuous, hg, image_subset_range _ _, w,
      (ambient i w).symm.trans ?_⟩, by rwa [interior_interior]⟩
    exact (congrArg (singularHomologyMap F (mvInclUToX ({x}ᶜ : Set X)) j) hw').trans hv
  obtain ⟨W, hw, he⟩ := cover_hull hk (fun x _ ↦ small x)
  exact remove_patches hn hj hw (hs.mono he)

end
end TopologyByExample.LocalModels.Fundamental
