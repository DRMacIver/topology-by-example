/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Scattered open-bicompact images under diamond for stationary systems and GCH

A scattered space with a development is a countable union of closed discrete sets. Under
Fleissner's diamond for stationary systems and GCH, normality then gives a σ-discrete base.
Applying this to each stage of a chain of open-bicompact maps shows that every space in
`MOBI₄(scattered)` is metrizable under these hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function Metric
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Resolved.ScatteredMobi

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- At each marked point the corresponding star consists entirely of marked points,
none of the other points in the star having this same mark. -/
private def Good (C : Development X) (R : Set (X × ℕ)) : Prop :=
  ∀ x n, (x, n) ∈ R → ∀ V ∈ C.cover n, x ∈ V → ∀ y ∈ V, y ≠ x →
    (y, n) ∉ R ∧ ∃ m, (y, m) ∈ R

private theorem layers [T1Space X] [ScatteredSpace X] (C : Development X) :
    ∃ S : ℕ → Set X, (∀ n, IsClosed (S n) ∧ IsDiscrete (S n)) ∧ ∀ x, ∃ n, x ∈ S n := by
  classical
  obtain ⟨R, hR⟩ := zorn_subset {R | Good C R} (fun c hc hch ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro x n ⟨A, ha, hx⟩ V hv hxv y hyv hyx
    obtain ⟨hne, m, hm⟩ := (show Good C A from hc ha) x n hx V hv hxv y hyv hyx
    refine ⟨?_, m, mem_sUnion_of_mem hm ha⟩
    rintro ⟨B, hb, hy⟩
    rcases hch.total ha hb with hab | hba
    · exact ((show Good C B from hc hb) x n (hab hx) V hv hxv y hyv hyx).1 hy
    · exact hne (hba hy))
  have hg : Good C R := hR.1
  let S (n : ℕ) : Set X := {x | (x, n) ∈ R}
  refine ⟨S, fun n ↦ ?_, ?_⟩
  · have small (V : Set X) (hv : V ∈ C.cover n) : (V ∩ S n).Subsingleton := by
      rintro x ⟨hx, hs⟩ y ⟨hy, ht⟩
      by_contra hne
      exact (hg y n ht V hv hy x hx hne).1 hs
    constructor
    · rw [← closure_subset_iff_isClosed]
      intro x hx
      obtain ⟨V, hv, hxv⟩ := C.exists_mem n x
      have hc := (small V hv).finite.isClosed
      rw [inter_comm] at hc
      exact (hc.closure_subset ((C.isOpen n V hv).closure_inter ⟨hx, hxv⟩)).1
    · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
      obtain ⟨V, hv, hxv⟩ := C.exists_mem n x
      exact ⟨V, C.isOpen n V hv, (small V hv).eq_singleton_of_mem ⟨hxv, hx⟩⟩
  · let U : Set X := {x | ¬ ∃ n, (x, n) ∈ R}
    intro z
    by_contra hz
    obtain ⟨x, hx, V, hv, hV⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› U ⟨z, hz⟩
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hv
    obtain ⟨n, hn⟩ := C.refines x W ho hxw
    have hi : Good C (insert (x, n) R) := by
      rintro a i (h | ha) B hb hab y hy hya
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
        have hyu : y ∉ U := fun h' ↦ hya (hV ⟨hw (hn B hb hab hy), h'⟩)
        obtain ⟨m, hm⟩ := not_not.mp hyu
        refine ⟨?_, m, mem_insert_of_mem _ hm⟩
        rintro (h' | hyi)
        · exact hya (Prod.mk.inj h').1
        · exact hx (hg y i hyi B hb hy a hab hya.symm).2
      obtain ⟨hne, m, hm⟩ := hg a i ha B hb hab y hy hya
      refine ⟨?_, m, mem_insert_of_mem _ hm⟩
      rintro (h' | h')
      · exact hx ⟨m, (Prod.mk.inj h').1 ▸ hm⟩
      · exact hne h'
    exact hx ⟨n, hR.2 hi (subset_insert _ _) (mem_insert _ _)⟩

private theorem expansion [NormalSpace X] {S : Set X} (hs : IsClosed S)
    (hsep : FirstCountableCwh.IsPointSeparated S)
    (W : X → Set X) (ho : ∀ x, IsOpen (W x)) (hw : ∀ x, x ∈ W x) :
    ∃ B : S → Set X, (∀ x, IsOpen (B x) ∧ x.val ∈ B x ∧ B x ⊆ W x) ∧
      TopologyByExample.IsDiscreteFamily B := by
  obtain ⟨U, hu, hd⟩ := hsep
  obtain ⟨V, hv, hsub, hcl⟩ := normal_exists_closure_subset hs
    (isOpen_iUnion fun x : S ↦ (hu _ x.property).1)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (hu x hx).2⟩)
  refine ⟨fun x ↦ U x ∩ V ∩ W x, fun x ↦ ⟨((hu x x.property).1.inter hv).inter (ho _),
    ⟨⟨(hu x x.property).2, hsub x.property⟩, hw _⟩, inter_subset_right⟩, fun y ↦ ?_⟩
  by_cases hy : y ∈ closure V
  · obtain ⟨x, hx⟩ := mem_iUnion.mp (hcl hy)
    have he (i : S) (z : X) (hz : z ∈ U x) (hi : z ∈ U i) : i = x :=
      Subtype.ext (by_contra fun h ↦ disjoint_left.mp (hd i.property x.property h) hi hz)
    refine ⟨U x, (hu _ x.property).1, hx, ?_⟩
    rintro i j ⟨z, hz, ⟨hi, -⟩, -⟩ ⟨w, hw, ⟨hj, -⟩, -⟩
    exact (he i z hz hi).trans (he j w hw hj).symm
  refine ⟨(closure V)ᶜ, isClosed_closure.isOpen_compl, hy, ?_⟩
  rintro i j ⟨z, hz, ⟨-, hvz⟩, -⟩
  exact (hz (subset_closure hvz)).elim

private theorem metrizable [NormalSpace X] [T1Space X] [FirstCountableTopology X]
    [ScatteredSpace X] (C : Development X)
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    MetrizableSpace X := by
  classical
  obtain ⟨S, hs, hc⟩ := layers C
  choose W hw hx using C.exists_mem
  have hex (n m : ℕ) := expansion (hs n).1
    (FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch h.1 h.2 (hs n).1 (hs n).2)
    (W m) (fun x ↦ C.isOpen m _ (hw m x)) (hx m)
  choose B hb hd using hex
  let L (k : ℕ) := range (B (Nat.unpair k).1 (Nat.unpair k).2)
  apply metrizableSpace_iff_sigmaDiscreteBase.mpr
  refine ⟨⟨L, ?_, fun k ↦ (hd _ _).on_range⟩⟩
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro V hv
    obtain ⟨k, x, rfl⟩ := mem_iUnion.mp hv
    exact (hb _ _ x).1
  intro x U hxu hu
  obtain ⟨n, hn⟩ := hc x
  obtain ⟨m, hm⟩ := C.refines x U hu hxu
  obtain ⟨-, hxb, hsub⟩ := hb n m ⟨x, hn⟩
  refine ⟨B n m ⟨x, hn⟩, mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, hxb,
    hsub.trans (hm _ (hw _ _) (hx _ _))⟩
  unfold L
  rw [Nat.unpair_pair]
  exact mem_range_self _

private theorem scattered_image [ScatteredSpace X] {f : X → Y} (ho : IsOpenMap f)
    (hs : Surjective f) : ScatteredSpace Y := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hn ↦ ?_
  obtain ⟨x, hx, V, hv, hV⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› (f ⁻¹' S)
    (hn.preimage hs)
  obtain ⟨U, hu, hopen, hxu⟩ := mem_nhds_iff.mp hv
  refine ⟨f x, hx, f '' U, (ho _ hopen).mem_nhds (mem_image_of_mem _ hxu), ?_⟩
  rintro _ ⟨⟨y, hy, rfl⟩, hy'⟩
  exact congrArg f (show y = x from hV ⟨hu hy, hy'⟩)

private theorem develop [MetrizableSpace X] {f : X → Y} (hf : IsOpenBicompactMap f) :
    Nonempty (Development Y) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  refine ⟨⟨fun n ↦ range (fun x ↦ f '' ball x (r n)), ?_, ?_, ?_⟩⟩
  · rintro n _ ⟨x, rfl⟩
    exact hf.2.1 _ isOpen_ball
  · intro n
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hf.2.2.1 y
    exact mem_sUnion.mpr ⟨_, mem_range_self x,
      mem_image_of_mem _ (mem_ball_self (by unfold r; positivity))⟩
  intro y U hu hy
  obtain ⟨ε, he, hs⟩ := (hf.2.2.2 y).1.exists_thickening_subset_open (hu.preimage hf.1)
    (preimage_mono (singleton_subset_iff.mpr hy))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos he)
  refine ⟨n, ?_⟩
  rintro _ ⟨x, rfl⟩ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  refine hs (mem_thickening_iff.mpr ⟨a, rfl, ?_⟩)
  have hax := mem_ball.mp ha
  have hbx := mem_ball.mp hb
  change r n < ε / 2 at hn
  rw [dist_comm] at hax
  linarith [dist_triangle b x a]

private theorem step [MetrizableSpace X] [ScatteredSpace X] [NormalSpace Y] [T1Space Y]
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0})
    {f : X → Y} (hg : IsOpenBicompactMap f) : MetrizableSpace Y ∧ ScatteredSpace Y := by
  have : FirstCountableTopology Y := by
    constructor
    intro z
    obtain ⟨x, rfl⟩ := hg.2.2.1 z
    rw [← hg.2.1.map_nhds_eq hg.1.continuousAt]
    infer_instance
  have hsc := scattered_image hg.2.1 hg.2.2.1
  exact ⟨metrizable (develop hg).some h, hsc⟩

private theorem transfer {Z : Type} [TopologicalSpace Z] (e : Z ≃ₜ Y)
    (hz : MetrizableSpace Z ∧ ScatteredSpace Z) : MetrizableSpace Y ∧ ScatteredSpace Y := by
  obtain ⟨hm, hs⟩ := hz
  exact ⟨e.symm.isEmbedding.metrizableSpace, scattered_image e.isOpenMap e.surjective⟩

private theorem collapse (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0})
    (hY : InMobi @IsT4Class @IsScatteredClass @AnyFiberClass Y) :
    MetrizableSpace Y ∧ ScatteredSpace Y := by
  obtain ⟨k, Z, t, hm, hs, ht, hf, ⟨e⟩⟩ := hY
  have aux (j : Fin (k + 1 + 1)) : MetrizableSpace (Z j) ∧ ScatteredSpace (Z j) := by
    induction j using Fin.induction with
    | zero => exact ⟨hm, hs⟩
    | succ i ih =>
      obtain ⟨f, hg, -⟩ := hf i
      obtain ⟨hn, h1⟩ := ht i.succ (Nat.succ_ne_zero _)
      exact @step _ _ _ _ ih.1 ih.2 hn h1 h f hg
  exact transfer e (aux (Fin.last _))

/-- TBE-OP-3059 holds under diamond for stationary systems and GCH. -/
public theorem op3059 (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    Mobi4ScatteredMetacompact := by
  intro Y t hy
  have := (collapse h hy).1
  let := TopologicalSpace.metrizableSpaceMetric Y
  infer_instance

/-- TBE-OP-4315 holds under diamond for stationary systems and GCH. -/
public theorem op4315 (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    Mobi4ScatteredEqualsFirstGen := by
  intro Y t hy
  obtain ⟨hm, hs⟩ := collapse h hy
  refine ⟨fun _ ↦ Y, fun _ ↦ t, hm, hs, fun _ _ ↦ ⟨inferInstance, inferInstance⟩,
    fun _ ↦ ⟨id, ⟨continuous_id, (Homeomorph.refl Y).isOpenMap, surjective_id, ?_⟩,
      fun _ ↦ trivial⟩, ⟨Homeomorph.refl _⟩⟩
  exact fun y ↦ ⟨isCompact_singleton, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ScatteredMobi
