/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.TinyBundle013
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.MetricSpace.HausdorffDistance
import TopologyByExample.Theorems.ClosedCoverTransfers
import TopologyByExample.Theorems.PairDensity

/-!
# Separable metrizable compressions and density

Label a small dense set in a metric space by distinct reals. Grouping
locally finite refinements of ball covers by basic open sets of labels
gives a countable family of open sets separating the points.
Sampling a sequence of locally finite refinements also gives a small
dense set whenever all closed discrete subsets have size at most continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric
open Cardinal hiding univ

namespace TopologyByExample.SeparableCompression

open Cardinals

private theorem metric_injection {M : Type*} [MetricSpace M] {D : Set M} (hd : Dense D)
    (e : D ↪ ℝ) :
    ∃ f : M → ℕ × countableBasis ℝ → ℝ, Continuous f ∧ Function.Injective f := by
  classical
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  have cover (n : ℕ) : ⋃ i : D, ball i.val (r n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hm⟩ := hd.exists_mem_open isOpen_ball
      (show (ball x (r n)).Nonempty from ⟨x, mem_ball_self (hr n)⟩)
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, mem_ball'.mpr (mem_ball.mp hm)⟩
  choose V ho hc hf hs using fun n ↦
    precise_refinement (fun i : D ↦ ball i.val (r n)) (fun _ ↦ isOpen_ball) (cover n)
  let U (p : ℕ × countableBasis ℝ) := ⋃ i : D, ⋃ (_ : e i ∈ p.2.val), V p.1 i
  have hu (p) : IsOpen (U p) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho p.1 i
  refine ⟨fun x p ↦ infDist x (U p)ᶜ, continuous_pi fun p ↦ continuous_infDist_pt _, ?_⟩
  intro x y h
  by_contra hne
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos (dist_pos.mpr hne))
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V n i from (hc n).symm ▸ mem_univ x)
  have hi' : y ∉ V n i := by
    intro hy
    have hlt := (dist_triangle_right x y i.val).trans_lt
      (add_lt_add (mem_ball.mp (hs n i hi)) (mem_ball.mp (hs n i hy)))
    exact (not_lt_of_ge (by rw [add_halves] : dist x y / 2 + dist x y / 2 ≤ dist x y))
      (hlt.trans (add_lt_add hn hn))
  let A := e '' {j | y ∈ V n j}
  have ha : A.Finite := ((hf n).point_finite y).image e
  obtain ⟨W, hw, hw', hwA⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (show e i ∈ Aᶜ from fun h ↦ hi' (e.injective.mem_set_image.mp h)) ha.isClosed.isOpen_compl
  let p : ℕ × countableBasis ℝ := (n, ⟨W, hw⟩)
  have hx : x ∈ U p := mem_iUnion₂.mpr ⟨i, hw', hi⟩
  have hy : y ∈ (U p)ᶜ := by
    intro hmem
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hmem
    exact hwA hj (mem_image_of_mem e hy)
  have hpos := ((hu p).isClosed_compl.notMem_iff_infDist_pos ⟨y, hy⟩).mp
    (notMem_compl_iff.mpr hx)
  exact hpos.ne' ((congrFun h p).trans (infDist_zero_of_mem hy))

private theorem of_coarser_metric {X : Type*} [τ : TopologicalSpace X]
    {t : TopologicalSpace X} (ht : τ ≤ t) (hm : @MetrizableSpace X t)
    {D : Set X} (hd : @Dense X t D) (hcard : #D ≤ 𝔠) : @SeparableCompression X τ := by
  let := τ
  have he : Nonempty (D ↪ ℝ) := by
    rw [← lift_mk_le', lift_uzero, mk_real, lift_continuum]
    exact hcard
  let d := @metrizableSpaceMetric X t hm
  obtain ⟨f, hf, hi⟩ := @metric_injection X d D hd he.some
  refine ⟨⟨induced f inferInstance, ht.trans (continuous_iff_le_induced.mp hf), ?_⟩⟩
  let : TopologicalSpace X := induced f inferInstance
  have hemb : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := hemb.isInducing.secondCountableTopology
  exact ⟨hemb.metrizableSpace, inferInstance⟩

/-- A small dense set suffices for a separable metrizable compression of a
submetrizable space. -/
theorem of_submetrizable_of_density {X : Type*} [τ : TopologicalSpace X]
    [hm : SubmetrizableSpace X] (hd : density X ≤ 𝔠) : SeparableCompression X := by
  obtain ⟨D, hD, hcard⟩ := (density_le_iff aleph0_le_continuum).mp hd
  obtain ⟨t, ht, hm'⟩ := hm.exists_metrizable_le
  let := τ
  exact @of_coarser_metric X τ t ht hm' D ((@dense_iff_inter_open X t D).mpr
    fun U ho hU ↦ hD.inter_open_nonempty U (ht _ ho) hU) hcard

private theorem small_dense {M : Type*} [MetricSpace M]
    (hs : ∀ S : Set M, IsClosed S → IsDiscrete S → #S ≤ 𝔠) :
    ∃ D : Set M, Dense D ∧ #D ≤ 𝔠 := by
  classical
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  have cover (n : ℕ) : ⋃ x : M, ball x (r n) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_ball_self (hr n)⟩
  choose V _ hc hf hv using fun n ↦
    precise_refinement (fun x : M ↦ ball x (r n)) (fun _ ↦ isOpen_ball) (cover n)
  let J (n : ℕ) := {i : M // (V n i).Nonempty}
  choose f h using fun n (i : J n) ↦ i.property
  have hsmall (n) : #(range (f n)) ≤ 𝔠 := by
    have hl : LocallyFinite (fun i : J n ↦ V n i.val) :=
      (hf n).comp_injective Subtype.val_injective
    suffices IsClosed (range (f n)) ∧ IsDiscrete (range (f n)) from hs _ this.1 this.2
    rw [← compl_mem_codiscrete_iff, Filter.codiscrete,
      codiscreteWithin_iff_locallyFiniteComplementWithin]
    intro x _
    obtain ⟨U, hu, hfin⟩ := hl x
    refine ⟨U, hu, ?_⟩
    rw [← compl_eq_univ_sdiff, compl_compl]
    apply (hfin.image (f n)).subset
    rintro _ ⟨hy, i, rfl⟩
    exact ⟨i, ⟨_, h _ _, hy⟩, rfl⟩
  refine ⟨⋃ n, range (f n), Metric.dense_iff.mpr ?_, ?_⟩
  · intro x ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V n i from (hc n).symm ▸ mem_univ x)
    let j : J n := ⟨i, x, hi⟩
    refine ⟨f n j, mem_ball.mpr ?_, mem_iUnion.mpr ⟨n, mem_range_self j⟩⟩
    exact (dist_triangle_right _ _ i).trans_lt ((add_lt_add (mem_ball.mp (hv n i (h n j)))
      (mem_ball.mp (hv n i hi))).trans ((add_lt_add hn hn).trans_eq (add_halves ε)))
  · have hle := mk_iUnion_le_lift (fun n ↦ range (f n))
    simp only [lift_uzero, mk_nat, lift_aleph0] at hle
    exact hle.trans ((mul_le_mul' le_rfl (ciSup_le hsmall)).trans_eq
      (aleph0_mul_eq aleph0_le_continuum))

/-- In a submetrizable space, absence of large closed discrete sets also
suffices for a separable metrizable compression. -/
theorem of_no_closed_discrete_continuum {X : Type*} [τ : TopologicalSpace X]
    [hm : SubmetrizableSpace X]
    (h : ¬ ∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S) : SeparableCompression X := by
  obtain ⟨t, ht, hm'⟩ := hm.exists_metrizable_le
  let := τ
  have hs : ∀ S : Set X, @IsClosed X t S → @IsDiscrete X t S → #S ≤ 𝔠 := by
    intro S hSc hSd
    refine le_of_not_gt fun hn ↦ h ⟨S, hSc.mono ht, ?_, hn.le⟩
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    obtain ⟨U, hU, he⟩ := (@isDiscrete_iff_forall_mem_exists_isOpen X t S).mp hSd x hx
    exact ⟨U, ht _ hU, he⟩
  obtain ⟨D, hd, hcard⟩ := @small_dense X (@metrizableSpaceMetric X t hm') hs
  exact @of_coarser_metric X τ t ht hm' D hd hcard

private theorem characterization {X : Type*} [TopologicalSpace X] :
    SeparableCompression X ↔ SubmetrizableSpace X ∧ density X ≤ 𝔠 :=
  ⟨fun _ ↦ ⟨submetrizable, SmallDensity.of_card cardinality⟩,
    fun h ↦ of_submetrizable_of_density (hm := h.1) h.2⟩

universe u

/-- A disjoint sum has a separable metrizable compression exactly when both summands do. -/
theorem sum_iff {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    SeparableCompression (X ⊕ Y) ↔ SeparableCompression X ∧ SeparableCompression Y := by
  rw [characterization, Factors.sum_submetric_iff, SmallDensity.sum,
    characterization (X := X), characterization (X := Y)]
  exact and_and_and_comm

end TopologyByExample.SeparableCompression
