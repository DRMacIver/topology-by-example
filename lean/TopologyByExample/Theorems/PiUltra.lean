/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.NormalParacompactScattered
public import TopologyByExample.Theorems.Sapirovskii.PiCharacterTightness
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.ShrinkingLemma

/-!
# Local π-bases and disjoint open refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Apply the countable tightness bound on π-character to the Kolmogorov quotient. -/
theorem pi_of_compact_r1 [R1Space X] [CompactSpace X] [CountablyTightSpace X] :
    CountablePiCharacter X := by
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  have : CountablyTightSpace (SeparationQuotient X) := by
    constructor
    intro A q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    obtain ⟨S, hs, hc, hx⟩ := CountablyTightSpace.out (mk ⁻¹' A) x
      (by rw [← preimage_mk_closure]; exact hq)
    exact ⟨mk '' S, image_subset_iff.mpr hs, hc.image _,
      image_closure_subset_closure_image continuous_mk (mem_image_of_mem _ hx)⟩
  constructor
  intro x
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ :=
    Sapirovskii.exists_countable_isLocalPiBase_of_countablyTightSpace (mk x)
  refine ⟨Set.preimage mk '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨(ho V hv).1.preimage continuous_mk, (ho V hv).2.preimage surjective_mk⟩
  · intro U hu hx
    obtain ⟨V, hv, hs⟩ := hr _ (isOpenMap_mk _ hu) (mem_image_of_mem _ hx)
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hs).trans (preimage_image_mk_open hu).subset⟩

/-- In paracompact scattered Hausdorff spaces disjoint closed sets have a clopen separator. -/
theorem ultra_of_scattered [T2Space X] [ParacompactSpace X] [ScatteredSpace X] :
    UltranormalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨U, hu, hs, he⟩ :=
    exists_isClopen_separator_of_normalSpace_of_paracompactSpace_of_scatteredSpace ha hb hd
  exact ⟨U, hu, hs, disjoint_left.mp he.symm⟩

/-- A locally finite clopen cover partitions the space into open sets of equal membership. -/
theorem ultraparacompact_of_ultranormal [ParacompactSpace X] [UltranormalSpace X] :
    UltraparacompactSpace X := by
  have : NormalSpace X := normal_of_ultranormal
  constructor
  intro U ho hc
  obtain ⟨ι, V, hv, hcov, hl, hs⟩ := ParacompactSpace.locallyFinite_refinement U
    (fun u ↦ u.val) (fun u ↦ ho _ u.property) (by simpa only [sUnion_eq_iUnion] using hc)
  obtain ⟨C, he, hclosed, hsub⟩ := exists_iUnion_eq_closed_subset hv hl.point_finite hcov
  choose W hw ha hb using fun i ↦ UltranormalSpace.out _ _ (hclosed i)
    (hv i).isClosed_compl (disjoint_compl_right.mono_left (hsub i))
  have hwv (i : ι) : W i ⊆ V i := by simpa using compl_subset_compl.mp (hb i)
  have hlf := hl.subset hwv
  let A (x : X) := {i | x ∈ W i}
  let D (x : X) := {y | A y = A x}
  refine ⟨fun _ ↦ range D, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    let J := {i | x ∉ W i}
    have hcl : IsClosed (⋃ i : J, W i) :=
      (hlf.comp_injective (Subtype.val_injective (p := fun i ↦ x ∉ W i))).isClosed_iUnion
        fun i ↦ (hw i).1
    have eq : D x = (⋂ i ∈ A x, W i) \ ⋃ i : J, W i := by
      ext z
      constructor
      · intro h
        change A z = A x at h
        refine ⟨mem_iInter₂.mpr fun i hi ↦ (show i ∈ A z by rwa [h]), ?_⟩
        intro hz
        obtain ⟨i, hi⟩ := mem_iUnion.mp hz
        exact i.property (show i.val ∈ A x by rw [← h]; exact hi)
      · rintro ⟨hp, hn⟩
        apply Set.ext
        intro i
        exact ⟨fun hi ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨⟨i, h⟩, hi⟩),
          fun h ↦ mem_iInter₂.mp hp i h⟩
    rw [eq]
    exact ((hlf.point_finite x).isOpen_biInter fun i _ ↦ (hw i).2).sdiff hcl
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨D x, mem_range_self x, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, C i)
    obtain ⟨u, hu⟩ := hs i
    exact ⟨u, u.property, fun y (hy : A y = A x) ↦ hu (hwv i (show i ∈ A y by
      rw [hy]; exact ha i hi))⟩
  · rintro x _ ⟨⟨y, rfl⟩, hxy⟩ _ ⟨⟨z, rfl⟩, hxz⟩
    exact Set.ext fun w ↦ (show A w = A y ↔ A w = A z by
      rw [← show A x = A y from hxy, ← show A x = A z from hxz])

private theorem ultra_metric {Y : Type*} [MetricSpace Y] [h : UltraparacompactSpace Y] :
    UltrametrizableSpace Y := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have step (n : ℕ) : ∃ B : Y → Set Y, (∀ x, IsOpen (B x)) ∧ (∀ x, x ∈ B x) ∧
      (∀ x y, y ∈ B x → B y = B x) ∧ ∀ x y, y ∈ B x → dist y x < r n := by
    let U := range fun x : Y ↦ Metric.ball x (r n / 2)
    have hr : 0 < r n / 2 := by unfold r; positivity
    have ho : ∀ s ∈ U, IsOpen s := by rintro _ ⟨x, rfl⟩; exact Metric.isOpen_ball
    have hc : ⋃₀ U = univ := eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, mem_range_self x, Metric.mem_ball_self hr⟩
    obtain ⟨V, hv, hd⟩ := h.refineCover U ho hc
    choose B hb hx using fun x : Y ↦ mem_sUnion.mp
      (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; trivial)
    refine ⟨B, fun x ↦ (hv 0).isOpen _ (hb x), hx,
      fun x y hy ↦ hd y ⟨hb y, hx y⟩ ⟨hb x, hy⟩, ?_⟩
    intro x y hy
    obtain ⟨_, ⟨z, rfl⟩, hs⟩ := (hv 0).refines _ (hb x)
    have ht := dist_triangle_right y x z
    linarith [Metric.mem_ball.mp (hs hy), Metric.mem_ball.mp (hs (hx x))]
  choose B ho hx he hs using step
  let f (x : Y) (n : ℕ) := (WithTopology.equiv (Set Y) ⊥).symm (B n x)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_const_nhds.congr'
    filter_upwards [(ho n x).mem_nhds (hx n x)] with y hy
    exact congrArg _ (he n x y hy).symm
  have hi : IsInducing f := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (tendsto_iff_comap.mp hf.continuousAt) ?_
    intro U hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hop := (isOpen_discrete ({f x n} : Set _)).preimage
      (continuous_apply (A := fun _ : ℕ ↦ WithTopology (Set Y) ⊥) n)
    refine mem_comap.mpr ⟨_, hop.mem_nhds (show f x n = f x n from rfl), ?_⟩
    intro y hy
    have eq := (WithTopology.equiv (Set Y) ⊥).symm.injective (show f y n = f x n from hy)
    exact hsub (Metric.mem_ball.mpr ((hs n x y (eq ▸ hx n y)).trans hn))
  have : UltrametrizableSpace (ℕ → WithTopology (Set Y) ⊥) := ultrametrizable_nat_power
  exact UltrametrizableSpace.of_embedding hi.isEmbedding

/-- Disjoint refinements of small balls encode points by sequences of partition cells. -/
theorem ultrametrizable_of_ultraparacompact [MetrizableSpace X] [UltraparacompactSpace X] :
    UltrametrizableSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact ultra_metric

end TopologyByExample
