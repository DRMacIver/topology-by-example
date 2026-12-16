/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Analysis.Complex.Cardinality
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Ultrafilter
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle02`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.FixedPlanes
section _Consolidated_001

/-!
# Fixed-point-free maps on planes, rays and graphs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem fixedFreeLine {X : Type*} [TopologicalSpace X] {p : X → ℝ} {g : ℝ → X}
    (hp : Continuous p) (hg : Continuous g) (h : ∀ t, p (g t) = t) :
    ¬ FixedPointProperty X := by
  intro hf
  obtain ⟨x, hx⟩ := hf.out _ (hg.comp (hp.add (continuous_const (y := (1 : ℝ)))))
  exact (lt_add_one (p x)).ne' ((h _).symm.trans (congrArg p hx))

/-- Shift one coordinate and return along a continuous line. -/
theorem DeletedDiameter.not_fixedPointProperty : ¬ FixedPointProperty DeletedDiameter := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_line 0 (v := (0, 1)) one_ne_zero)
  intro t
  change 0 + t * 1 = t
  ring

/-- Shift one coordinate and return along a continuous line. -/
theorem DeletedRadius.not_fixedPointProperty : ¬ FixedPointProperty DeletedRadius := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_line 0 (v := (0, 1)) one_ne_zero)
  intro t
  change 0 + t * 1 = t
  ring

/-- Shift one coordinate and return along a continuous line. -/
theorem Niemytzki.not_fixedPointProperty : ¬ FixedPointProperty Niemytzki := by
  apply fixedFreeLine continuous_toPlane.fst (g := fun t ↦ ofPlane (t, 1))
  · exact continuous_iff_continuousAt.mpr fun _ ↦
      (continuousAt_ofPlane (q := (_, 1)) zero_lt_one).comp (f := fun t : ℝ ↦ (t, 1))
        (continuous_id.prodMk continuous_const).continuousAt
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem Butterfly.not_fixedPointProperty : ¬ FixedPointProperty Butterfly := by
  apply fixedFreeLine continuous_toPlane.fst (g := fun t ↦ ofPlane (t, 1))
  · exact continuous_iff_continuousAt.mpr fun _ ↦
      (continuousAt_ofPlane (q := (_, 1)) zero_lt_one).comp (f := fun t : ℝ ↦ (t, 1))
        (continuous_id.prodMk continuous_const).continuousAt
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem RadialPlane.not_fixedPointProperty : ¬ FixedPointProperty RadialPlane := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_vertical 0)
  intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem DoubleOriginPlane.not_fixedPointProperty : ¬ FixedPointProperty DoubleOriginPlane := by
  apply fixedFreeLine continuous_proj.fst (g := fun t ↦ pt (t, 1))
  · exact continuousOn_pt_punctured.comp_continuous
      (continuous_id.prodMk continuous_const) fun t ↦ by simp [punctured]
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem EverywhereDoubledLine.not_fixedPointProperty :
    ¬ FixedPointProperty EverywhereDoubledLine := by
  apply fixedFreeLine continuous_coord continuous_lower
  intro t; rfl

/-- Return to the horizontal axis one unit to the right. -/
theorem NestedAngles.not_fixedPointProperty : ¬ FixedPointProperty NestedAngles := by
  exact fixedFreeLine (continuous_subtypeVal.fst)
    (g := fun t ↦ ⟨(t, 0), Or.inr rfl⟩)
    ((continuous_id.prodMk continuous_const).subtype_mk _) fun _ ↦ rfl

/-- The real part retracts onto a single line. -/
theorem RadialInterval.not_fixedPointProperty : ¬ FixedPointProperty RadialInterval := by
  have h : Continuous fun p : RadialInterval ↦ (toRI.symm p).re := by
    apply continuous_of_lineMap
    intro u _
    change Continuous fun t : ℝ ↦ ((t : ℂ) * u).re
    fun_prop
  exact fixedFreeLine h (continuous_lineMap (u := 1) one_ne_zero)
    fun t ↦ by change ((t : ℂ) * 1).re = t; simp

/-- The real axis is isometric to the ordinary line. -/
theorem RadialMetric.not_fixedPointProperty : ¬ FixedPointProperty RadialMetric := by
  have hi : Isometry (fun t : ℝ ↦ toRad t) := by
    apply Isometry.of_dist_eq
    intro x y
    simp [dist_eq, rdist_of_coll (show Coll x y by simp [Coll]), ← Complex.ofReal_sub,
      Real.dist_eq]
  exact fixedFreeLine (Complex.continuous_re.comp continuous_symm_toRad)
    hi.continuous fun _ ↦ rfl

/-- Retract onto the rim and take the antipode. -/
theorem WheelWithoutHub.not_fixedPointProperty : ¬FixedPointProperty WheelWithoutHub := by
  intro h
  obtain ⟨z, hz⟩ := h.out _ (continuous_rim.comp continuous_direction.neg)
  have he : -direction z = direction z :=
    (direction_radius _ _).symm.trans (congrArg direction hz)
  exact (direction z).coe_ne_zero (neg_eq_self.mp (congrArg (fun y : Circle ↦ (y : ℂ)) he))

/-- The positive half-line has its ordinary topology. -/
theorem DeletedSequenceOfIntervals.not_fixedPointProperty :
    ¬ FixedPointProperty DeletedSequenceOfIntervals := by
  intro h
  let g := fun x : DeletedSequenceOfIntervals ↦ |toReal x| + 1
  have hg : Continuous g := continuous_toReal.abs.add continuous_const
  have hf : Continuous (toReal.symm ∘ g) :=
    continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_toReal_symm (x := g x) (by unfold g; positivity)).comp hg.continuousAt
  obtain ⟨x, hx⟩ := h.out _ hf
  exact ((le_abs_self (toReal x)).trans_lt (lt_add_one _)).ne' (congrArg toReal hx)

namespace InfiniteCage

private def shift (p : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ :=
  (p.1 / (p.1 + 1), p.2.1 + 2, p.2.2 * p.2.1 / ((p.1 + 1) ^ 2 * (p.2.1 + 2)))

private theorem shift_mem (p : InfiniteCage) : shift p ∈ cage := by
  obtain ⟨m, h⟩ := mem_iUnion.mp p.property
  refine mem_iUnion.mpr ⟨m + 1, ?_⟩
  rcases h with (h | h) | h
  · obtain ⟨hx, hy, hy', hz⟩ := mem_segA.mp h
    refine .inl (.inl (mem_segA.mpr ?_))
    simp only [shift, hx, Nat.cast_add, Nat.cast_one, hz, zero_mul, zero_div, and_true]
    refine ⟨?_, by linarith, by linarith⟩
    field_simp
    ring
  · obtain ⟨hx, hy, hy', hz⟩ := mem_segB.mp h
    refine .inl (.inr (mem_segB.mpr ?_))
    simp only [shift, hx, Nat.cast_add, Nat.cast_one, hz, zero_mul, zero_div]
    exact ⟨trivial, by linarith, by linarith, trivial⟩
  obtain ⟨hx, hx', hy, hz⟩ := mem_arcC.mp h
  refine .inr (mem_arcC.mpr ?_)
  simp only [shift, hy, hz, Nat.cast_add, Nat.cast_one]
  refine ⟨by positivity, ?_, by ring, ?_⟩
  · rw [le_div_iff₀ (by positivity)] at hx'
    field_simp
    linarith
  · field_simp
    ring

/-- A single continuous formula moves each piece to the next one. -/
theorem not_fixedPointProperty : ¬ FixedPointProperty InfiniteCage := by
  intro h
  have hn (p : InfiniteCage) : 0 ≤ p.val.1 ∧ 0 ≤ p.val.2.1 := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp p.property
    rcases hm with (hm | hm) | hm
    · obtain ⟨hx, hy, -⟩ := mem_segA.mp hm
      exact ⟨hx.symm ▸ by positivity, hy⟩
    · obtain ⟨hx, hy, -⟩ := mem_segB.mp hm
      exact ⟨hx.ge, by linarith⟩
    obtain ⟨hx, _, hy, _⟩ := mem_arcC.mp hm
    exact ⟨hx, hy.symm ▸ by positivity⟩
  have hc : Continuous fun p : InfiniteCage ↦ shift p.val := by
    unfold shift
    fun_prop (disch := intro p; obtain ⟨hx, hy⟩ := hn p; positivity)
  obtain ⟨p, hp⟩ := h.out _ (hc.subtype_mk shift_mem)
  have he : p.val.2.1 + 2 = p.val.2.1 := congrArg (fun q : InfiniteCage ↦ q.val.2.1) hp
  linarith

end InfiniteCage

/-- Clamp to the first compact interval, then move strictly towards the missing endpoint. -/
theorem OpenLongRay.not_fixedPointProperty : ¬FixedPointProperty OpenLongRay := by
  intro h
  let b := (r 0).val
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (r 0).property
  let a : Icc (⊥ : LongRay) b := ⟨⊥, le_rfl, bot_le⟩
  let p (x : OpenLongRay) : Icc (⊥ : LongRay) b := ⟨min x.val b, bot_le, min_le_right _ _⟩
  have hp : Continuous p := (continuous_subtypeVal.min continuous_const).subtype_mk _
  have hne (x : OpenLongRay) : e (p x) ≠ e a := by
    intro he
    exact (lt_min x.property (r 0).property).ne'
      (congrArg Subtype.val (e.injective he))
  let g (x : OpenLongRay) : unitInterval :=
    ⟨((e (p x)).val + (e a).val) / 2, by
      obtain ⟨h₁, h₂⟩ := (e (p x)).property
      obtain ⟨h₃, h₄⟩ := (e a).property
      constructor <;> linarith⟩
  have hg : Continuous g := by unfold g; fun_prop
  have hpos (x) : ⊥ < (e.symm (g x)).val := by
    apply lt_of_le_of_ne bot_le
    intro he
    have he' : g x = e a := e.symm_apply_eq.mp (Subtype.ext he.symm)
    have ht : ((e (p x)).val + (e a).val) / 2 = (e a).val := congrArg Subtype.val he'
    exact hne x (Subtype.ext (by linarith))
  let F (x) : OpenLongRay := ⟨(e.symm (g x)).val, hpos x⟩
  have hF : Continuous F := (e.symm.continuous.comp hg).subtypeVal.subtype_mk _
  obtain ⟨x, hx⟩ := h.out _ hF
  have he : p (F x) = e.symm (g x) := Subtype.ext (min_eq_left (e.symm (g x)).property.2)
  rw [hx] at he
  have he' := e.eq_symm_apply.mp he
  have ht : (e (p x)).val = ((e (p x)).val + (e a).val) / 2 := congrArg Subtype.val he'
  exact hne x (Subtype.ext (by linarith))

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.LiphamObstructionsWave2
section _Consolidated_002

/-!
# Wave-2 ZFC obstructions for Lipham spaces

Two further ZFC obstruction theorems built on the hyperconnectedness of locally connected
$T_1$ nondegenerate biconnected spaces:

* `separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected`: every locally
  connected, $T_1$, nondegenerate, biconnected space with a countable dispersion set is separable
  (the countable dispersion set must be dense, since any nonempty open subset of its complement
  would be dense, connected, and nondegenerate).
* `not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected`: every separable, locally
  connected, Lindelöf, $T_1$, nondegenerate, biconnected space fails to be countable dense
  homogeneous (dropping the homogeneity hypothesis from the wave-1 result).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every locally connected, $T_1$, nondegenerate, biconnected space with a countable dispersion
set is separable. -/
theorem separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected
    [LocallyConnectedSpace X] [HasCountableDispersionSet X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] : SeparableSpace X := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hDcnt, hDtd⟩ := ‹HasCountableDispersionSet X›
  refine ⟨⟨D, hDcnt, ?_⟩⟩
  rw [dense_iff_closure_eq]
  by_contra hne
  have hUne : (closure D)ᶜ.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hne hemp
  have hUo : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hUdense : Dense (closure D)ᶜ := hUo.dense hUne
  have hUconn : IsPreconnected (closure D)ᶜ := isPreconnected_of_dense_of_preirreducible hUdense
  have hUsub : (closure D)ᶜ ⊆ Dᶜ := compl_subset_compl.mpr subset_closure
  have hUss : (closure D)ᶜ.Subsingleton := hDtd _ hUsub hUconn
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨x, hxU⟩ := hUne
  have hopen_sing : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = (closure D)ᶜ := by
      ext y; exact ⟨fun hy ↦ hy ▸ hxU, fun hy ↦ hUss hy hxU⟩
    exact heq ▸ hUo
  have huniv : ({x} : Set X) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hopen_sing⟩).resolve_left (singleton_nonempty x).ne_empty
  have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
  have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
  exact hab (ha.trans hb.symm)

/-- Every separable, locally connected, Lindelöf, $T_1$, nondegenerate, biconnected space is not
countable dense homogeneous. -/
theorem not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  -- Obtain a nonempty countable open subset `U` (which is automatically dense).
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  have hDc_not_dense : ¬ Dense Dᶜ := fun hDc ↦ by
    have hAc := isPreconnected_of_dense_of_preirreducible hDdense
    have hAcc := isPreconnected_of_dense_of_preirreducible hDc
    rcases BiconnectedSpace.partition_subsingleton D Dᶜ hAc hAcc
        disjoint_compl_right (union_compl_self D) with hDs | hDcs
    · obtain ⟨a, b, hab⟩ := exists_pair_ne X
      obtain ⟨x, hxD⟩ := hDdense.nonempty
      have hDc_eq : Dᶜ = {x}ᶜ := by
        ext y; simp only [mem_compl_iff, mem_singleton_iff]
        exact ⟨fun hy h ↦ hy (h ▸ hxD), fun h hy ↦ h (hDs hy hxD)⟩
      have hopen : IsOpen ({x} : Set X) := by
        -- `D = {x}` is dense in a T1 space, so `{x}ᶜ` is empty, contradicting nontriviality
        have : closure D = {x} := by
          have : D = {x} := by ext y; exact ⟨fun hy ↦ hDs hy hxD, fun hy ↦ hy ▸ hxD⟩
          rw [this, isClosed_singleton.closure_eq]
        rw [hDdense.closure_eq] at this
        have ha : a ∈ ({x} : Set X) := this ▸ trivial
        have hb : b ∈ ({x} : Set X) := this ▸ trivial
        exact (hab (ha.trans hb.symm)).elim
      exact (hab (by
        have huniv := (isClopen_iff.mp ⟨isClosed_singleton, hopen⟩).resolve_left
          (singleton_nonempty x).ne_empty
        have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
        have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
        exact ha.trans hb.symm))
    · obtain ⟨a, b, hab⟩ := exists_pair_ne X
      obtain ⟨x, hxDc⟩ := hDc.nonempty
      have : closure Dᶜ = {x} := by
        have : Dᶜ = {x} := by ext y; exact ⟨fun hy ↦ hDcs hy hxDc, fun hy ↦ hy ▸ hxDc⟩
        rw [this, isClosed_singleton.closure_eq]
      rw [hDc.closure_eq] at this
      have ha : a ∈ ({x} : Set X) := this ▸ trivial
      have hb : b ∈ ({x} : Set X) := this ▸ trivial
      exact hab (ha.trans hb.symm)
  rw [dense_iff_closure_eq] at hDc_not_dense
  let U : Set X := (closure Dᶜ)ᶜ
  have hUo : IsOpen U := isClosed_closure.isOpen_compl
  have hUne : U.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hDc_not_dense hemp
  have hUcnt : U.Countable := hDcnt.mono fun x hx ↦ by by_contra hxD; exact hx (subset_closure hxD)
  have hUdense : Dense U := hUo.dense hUne
  -- For every `x : X`, CDH maps the open set `U` onto `insert x U`, so `insert x U` is open!
  have hopen_ins (x : X) : IsOpen (insert x U) := by
    obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out U (insert x U)
      hUcnt hUdense (hUcnt.insert x) (hUdense.mono (subset_insert x U))
    exact he ▸ e.isOpenMap U hUo
  have hcov : Set.univ ⊆ ⋃ x : X, insert x U := fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_insert x U⟩
  obtain ⟨t, htcnt, htcov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := X)) (fun x ↦ insert x U)
      hopen_ins hcov
  have huniv_cnt : (Set.univ : Set X).Countable :=
    (htcnt.biUnion fun x _ ↦ hUcnt.insert x).mono htcov
  have : Countable X := Set.countable_univ_iff.mp huniv_cnt
  -- A countable crowded T1 space is never CDH (`univ` vs `{x₀}ᶜ`).
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hd_compl : Dense ({x₀}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    by_contra hemp
    have hVsub : V ⊆ {x₀} := fun y hyV ↦ by
      by_contra hne
      exact hemp ⟨y, hyV, hne⟩
    have hVeq : V = {x₀} := by
      obtain ⟨y, hyV⟩ := hVne
      have hy0 : y = x₀ := hVsub hyV
      ext z; exact ⟨fun hz ↦ hVsub hz, fun hz ↦ hz ▸ hy0 ▸ hyV⟩
    have huniv := (isClopen_iff.mp ⟨isClosed_singleton, hVeq ▸ hVo⟩).resolve_left
      (singleton_nonempty x₀).ne_empty
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have ha : a ∈ ({x₀} : Set X) := huniv ▸ trivial
    have hb : b ∈ ({x₀} : Set X) := huniv ▸ trivial
    exact hab (ha.trans hb.symm)
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ ({x₀}ᶜ : Set X)
    (Set.to_countable _) dense_univ (Set.to_countable _) hd_compl
  have : x₀ ∈ ({x₀}ᶜ : Set X) := by
    rw [← he]; exact ⟨e.symm x₀, trivial, e.apply_symm_apply x₀⟩
  exact this rfl

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LiphamObstructionsWave3
section _Consolidated_003

/-!
# Wave-3 ZFC obstructions for Lipham spaces

We prove that every separable, hyperconnected (`PreirreducibleSpace`), countable dense homogeneous
space is homogeneous, and deduce that every separable, locally connected, $T_1$, nondegenerate,
biconnected, countable dense homogeneous space is homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every separable, hyperconnected, countable dense homogeneous space is homogeneous. -/
theorem homogeneousSpace_of_separable_preirreducible_cdh {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] [PreirreducibleSpace X] [CountableDenseHomogeneousSpace X] :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let orbit (p : X) : Set X := {q | ∃ h : X ≃ₜ X, h p = q}
  have horb_not_dense : ∀ p : X, ¬Dense (D \ orbit p) := by
    intro p hdp
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert p (D \ orbit p)) (D \ orbit p)
      ((hDc.mono sdiff_subset).insert p) (hdp.mono (subset_insert _ _))
      (hDc.mono sdiff_subset) hdp
    have hmem : h p ∈ D \ orbit p := hh ▸ mem_image_of_mem h (mem_insert p _)
    exact hmem.2 ⟨h, rfl⟩
  have hex_open : ∀ p : X, ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U ∩ D ⊆ orbit p := by
    intro p
    have hne : (closure (D \ orbit p))ᶜ.Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
      exact horb_not_dense p (dense_iff_closure_eq.mpr hemp)
    refine ⟨(closure (D \ orbit p))ᶜ, isClosed_closure.isOpen_compl, hne, fun z ⟨hzU, hzD⟩ ↦ ?_⟩
    by_contra hnot
    exact hzU (subset_closure ⟨hzD, hnot⟩)
  obtain ⟨U, hUo, hUne, hUsub⟩ := hex_open x
  obtain ⟨V, hVo, hVne, hVsub⟩ := hex_open y
  have hUVne : (U ∩ V).Nonempty := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
    (by simpa using hUne) (by simpa using hVne) |> fun ⟨z, _, hzU, hzV⟩ ↦ ⟨z, hzU, hzV⟩
  obtain ⟨z, hzD, hzU, hzV⟩ := hDd.exists_mem_open (hUo.inter hVo) hUVne
  obtain ⟨h₁, hh₁⟩ := hUsub ⟨hzU, hzD⟩
  obtain ⟨h₂, hh₂⟩ := hVsub ⟨hzV, hzD⟩
  exact ⟨h₁.trans h₂.symm, by simp [hh₁, ← hh₂]⟩

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected, countable dense
homogeneous space is homogeneous. -/
theorem homogeneousSpace_of_separable_locallyConnected_t1_biconnected_cdh {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] [CountableDenseHomogeneousSpace X] : HomogeneousSpace X := by
  have : PreirreducibleSpace X :=
    preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  exact homogeneousSpace_of_separable_preirreducible_cdh

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PlaneRectangle
section _Consolidated_004

/-!
# Thin rectangles joining two open subsets of the plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.PlaneRectangle

/-- Two distinct points in prescribed open sets can be the lower corners of an
embedded thin rectangle contained in a prescribed open convex neighbourhood. -/
theorem exists_rectangle_within {U V O : Set ℂ} (hU : IsOpen U) (hV : IsOpen V)
    (hO : IsOpen O) (hcO : Convex ℝ O)
    {a b : ℂ} (ha : a ∈ U) (hb : b ∈ V) (hab : a ≠ b) (haO : a ∈ O) (hbO : b ∈ O) :
    ∃ p : C(unitInterval × unitInterval, ℂ), Function.Injective p ∧
      (∀ t, p (0, t) ∈ U) ∧ (∀ t, p (1, t) ∈ V) ∧ ∀ z, p z ∈ O := by
  let p : ℝ → unitInterval × unitInterval → ℂ := fun e z ↦
    a + (b - a) * ((z.1 : ℂ) + (e : ℂ) * (z.2 : ℂ) * Complex.I)
  let W : Set (ℝ × (unitInterval × unitInterval)) :=
    {q | p q.1 (0, q.2.2) ∈ U ∧ p q.1 (1, q.2.2) ∈ V ∧ p q.1 q.2 ∈ O}
  have hW : IsOpen W := by
    apply (hU.preimage ?_).inter ((hV.preimage ?_).inter (hO.preimage ?_))
    all_goals dsimp [p]; fun_prop
  have hsub : ({0} : Set ℝ) ×ˢ (univ : Set (unitInterval × unitInterval)) ⊆ W := by
    rintro ⟨e, z⟩ ⟨he, _⟩
    have he0 : e = 0 := he
    subst e
    have hz := hcO.add_smul_sub_mem haO hbO z.1.property
    have hzO : p 0 z ∈ O := by
      simpa [p, Complex.real_smul, mul_comm] using hz
    exact ⟨by simpa [p] using ha, by simpa [p] using hb, hzO⟩
  obtain ⟨A, B, hA, _, h0A, hIB, hAB⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hW hsub
  obtain ⟨d, hd, hdA⟩ := Metric.isOpen_iff.mp hA 0 (h0A (mem_singleton 0))
  have he : 0 < d / 2 := half_pos hd
  have heA : d / 2 ∈ A := hdA (by
    simpa [Metric.mem_ball, Real.dist_eq, abs_of_pos he, abs_of_pos hd] using half_lt_self hd)
  refine ⟨⟨p (d / 2), by dsimp [p]; fun_prop⟩, ?_, ?_, ?_, ?_⟩
  · intro x y hxy
    have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
    have h := mul_left_cancel₀ hba (add_left_cancel hxy)
    have hr := congrArg Complex.re h
    have hi := congrArg Complex.im h
    simp only [Complex.ofReal_div, Complex.ofReal_ofNat, Complex.add_re, Complex.ofReal_re,
      Complex.mul_re, Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.ofReal_im,
      zero_div, mul_zero, sub_zero, Complex.I_re, Complex.mul_im, zero_mul, add_zero,
      Complex.I_im, mul_one, sub_self, Complex.add_im, zero_add, mul_eq_mul_left_iff,
      div_eq_zero_iff, hd.ne', OfNat.ofNat_ne_zero, or_self, or_false] at hr hi
    exact Prod.ext (Subtype.ext hr) (Subtype.ext hi)
  · intro t
    exact (hAB (show (d / 2, (0, t)) ∈ A ×ˢ B from
      ⟨heA, hIB (mem_univ (0, t))⟩)).1
  · intro t
    exact (hAB (show (d / 2, (0, t)) ∈ A ×ˢ B from
      ⟨heA, hIB (mem_univ (0, t))⟩)).2.1
  · intro z
    exact (hAB (show (d / 2, z) ∈ A ×ˢ B from ⟨heA, hIB (mem_univ z)⟩)).2.2

/-- Two disjoint nonempty open sets in the complex plane leave a nondegenerate
compact connected set outside their union, inside an open convex neighbourhood. -/
theorem exists_compact_connected_outside_complex_within {U V O : Set ℂ}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) (hO : IsOpen O) (hcO : Convex ℝ O)
    (hUO : U ⊆ O) (hVO : V ⊆ O) :
    ∃ K : Set ℂ, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ K ⊆ (U ∪ V)ᶜ ∧ K ⊆ O := by
  obtain ⟨f, hfU, hfV, hf0⟩ :=
    PlaneSeparation.exists_signed_separator hU hV hUn hVn hd
  obtain ⟨a, ha⟩ := hVn
  obtain ⟨b, hb⟩ := hUn
  have hab : a ≠ b := by
    intro he
    exact Set.disjoint_left.mp hd (he ▸ hb) ha
  obtain ⟨p, hp, hpV, hpU, hpO⟩ :=
    exists_rectangle_within hV hU hO hcO ha hb hab (hVO ha) (hUO hb)
  obtain ⟨K, hK, hc, hnt, hzero⟩ := RectangleIVT.exists_compact_connected_zeros (f.comp p)
    (fun t ↦ hfV _ (hpV t)) (fun t ↦ hfU _ (hpU t))
  refine ⟨p '' K, hK.image p.continuous, hc.image p p.continuous.continuousOn,
    hnt.image hp, ?_, ?_⟩
  · rintro z ⟨x, hx, rfl⟩
    exact (hf0 (p x)).mp (hzero x hx)
  · rintro z ⟨x, _, rfl⟩
    exact hpO x

/-- Two disjoint nonempty open sets in the real plane leave a nondegenerate
compact connected set outside their union, inside an open convex neighbourhood. -/
theorem exists_compact_connected_outside_within {U V O : Set (ℝ × ℝ)}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) (hO : IsOpen O) (hcO : Convex ℝ O)
    (hUO : U ⊆ O) (hVO : V ⊆ O) :
    ∃ K : Set (ℝ × ℝ), IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧
      K ⊆ (U ∪ V)ᶜ ∧ K ⊆ O := by
  let e := Complex.equivRealProdCLM.toHomeomorph
  have hUn' : (e ⁻¹' U).Nonempty := by
    obtain ⟨x, hx⟩ := hUn
    exact ⟨e.symm x, by simpa using hx⟩
  have hVn' : (e ⁻¹' V).Nonempty := by
    obtain ⟨x, hx⟩ := hVn
    exact ⟨e.symm x, by simpa using hx⟩
  obtain ⟨K, hK, hc, hnt, hsub, hKO⟩ := exists_compact_connected_outside_complex_within
    (hU.preimage e.continuous) (hV.preimage e.continuous) hUn' hVn' (hd.preimage e)
    (hO.preimage e.continuous) (hcO.linear_preimage Complex.equivRealProdCLM.toLinearMap)
    (fun _ hx ↦ hUO hx) (fun _ hx ↦ hVO hx)
  refine ⟨e '' K, hK.image e.continuous, hc.image e e.continuous.continuousOn,
    hnt.image e.injective, ?_, ?_⟩
  · rintro z ⟨x, hx, rfl⟩
    exact hsub hx
  · rintro z ⟨x, hx, rfl⟩
    exact hKO hx

/-- Two distinct points in prescribed open sets can be the lower corners of an
embedded thin rectangle whose end edges stay in those sets. -/
theorem exists_rectangle {U V : Set ℂ} (hU : IsOpen U) (hV : IsOpen V)
    {a b : ℂ} (ha : a ∈ U) (hb : b ∈ V) (hab : a ≠ b) :
    ∃ p : C(unitInterval × unitInterval, ℂ), Function.Injective p ∧
      (∀ t, p (0, t) ∈ U) ∧ ∀ t, p (1, t) ∈ V := by
  obtain ⟨p, hp, hU', hV', _⟩ := exists_rectangle_within hU hV isOpen_univ
    convex_univ ha hb hab (mem_univ a) (mem_univ b)
  exact ⟨p, hp, hU', hV'⟩

/-- Two disjoint nonempty open sets in the complex plane leave a nondegenerate
compact connected set outside their union. -/
theorem exists_compact_connected_outside_complex {U V : Set ℂ}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) :
    ∃ K : Set ℂ, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ K ⊆ (U ∪ V)ᶜ := by
  obtain ⟨K, hK, hc, hn, hsub, _⟩ := exists_compact_connected_outside_complex_within
    hU hV hUn hVn hd isOpen_univ convex_univ (subset_univ _) (subset_univ _)
  exact ⟨K, hK, hc, hn, hsub⟩

/-- Two disjoint nonempty open sets in the real plane leave a nondegenerate
compact connected set outside their union. -/
theorem exists_compact_connected_outside {U V : Set (ℝ × ℝ)}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) :
    ∃ K : Set (ℝ × ℝ), IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧
      K ⊆ (U ∪ V)ᶜ := by
  obtain ⟨K, hK, hc, hn, hsub, _⟩ := exists_compact_connected_outside_within
    hU hV hUn hVn hd isOpen_univ convex_univ (subset_univ _) (subset_univ _)
  exact ⟨K, hK, hc, hn, hsub⟩

end TopologyByExample.PlaneRectangle

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.RealCardinalities
section _Consolidated_005

/-!
# Cardinalities of real lines and planes with different topologies

Changing the topology on the reals or adjoining finitely many points preserves their
cardinality. The real plane has the same cardinality as the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RealCardinalities

/-- The real numbers with any specified topology have continuum cardinality. -/
theorem withTopology_real {t : TopologicalSpace ℝ} : CardinalityContinuum (WithTopology ℝ t) :=
  (mk_congr (WithTopology.equiv _ _)).trans mk_real

/-- Adjoining a single point preserves continuum cardinality. -/
theorem option {X : Type*} (h : CardinalityContinuum X) : CardinalityContinuum (Option X) := by
  change #(Option X) = 𝔠
  rw [mk_option, show #X = 𝔠 from h]
  exact continuum_add_nat 1

/-- Adjoining two points preserves continuum cardinality. -/
theorem sum_bool {X : Type} (h : CardinalityContinuum X) : CardinalityContinuum (X ⊕ Bool) := by
  change #(X ⊕ Bool) = 𝔠
  rw [mk_sum, lift_id, lift_id, mk_bool, show #X = 𝔠 from h]
  exact continuum_add_ofNat

/-- The Cartesian plane has continuum cardinality. -/
theorem real_plane : CardinalityContinuum (ℝ × ℝ) := by
  change #(ℝ × ℝ) = 𝔠
  rw [mk_prod, lift_id, mk_real, continuum_mul_self]

end TopologyByExample.RealCardinalities

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.RealIntervalOperations
section _Consolidated_006

/-!
# Interval operations in the real-line examples

Exact interval and closure/interior comparisons for Example 32, items 4--6.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.BookIntervals

/-- The shrinking intervals, indexed from zero. -/
def shrinking (n : ℕ) : Set ℝ := Ioo (1 - 1 / (n + 1 : ℝ)) (1 + 1 / (n + 1 : ℝ))

/-- Each shrinking interval is homeomorphic to the real line. -/
def shrinkingHomeomorph (n : ℕ) : shrinking n ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal _ _ (by
    have h : 0 < (1 : ℝ) / (n + 1) := by positivity
    linarith)

/-- The intervals have precisely their common centre in the intersection. -/
theorem iInter_shrinking : ⋂ n, shrinking n = {1} := by
  ext x
  simp only [mem_iInter, mem_singleton_iff]
  constructor
  · intro hx
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hlt)
      have h := (hx n).1
      change 1 - 1 / (n + 1 : ℝ) < x at h
      linarith
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hgt)
      have h := (hx n).2
      change x < 1 + 1 / (n + 1 : ℝ) at h
      linarith
  · rintro rfl n
    have h : 0 < (1 : ℝ) / (n + 1) := by positivity
    constructor <;> linarith

/-- Taking interiors after the intersection removes the common centre. -/
theorem interior_iInter_shrinking : interior (⋂ n, shrinking n) = ∅ := by
  rw [iInter_shrinking, interior_singleton]

/-- Taking the interiors first leaves the same nonempty intersection. -/
theorem iInter_interior_shrinking : ⋂ n, interior (shrinking n) = {1} := by
  simp only [show ∀ n, interior (shrinking n) = shrinking n from
    fun _ ↦ isOpen_Ioo.interior_eq, iInter_shrinking]

/-- The left interval in the punctured unit interval. -/
def leftOpen : Set ℝ := Ioo 0 (1 / 2)

/-- The right interval in the punctured unit interval. -/
def rightOpen : Set ℝ := Ioo (1 / 2) 1

/-- The punctured interval is open. -/
theorem isOpen_punctured : IsOpen PuncturedInterval.subset := isOpen_Ioo.union isOpen_Ioo

/-- Closing the punctured interval fills its midpoint and both endpoints. -/
theorem closure_punctured : closure PuncturedInterval.subset = Icc (0 : ℝ) 1 := by
  rw [PuncturedInterval.subset, closure_union, closure_Ioo (by norm_num : (0 : ℝ) ≠ 1 / 2),
    closure_Ioo (by norm_num : (1 / 2 : ℝ) ≠ 1)]
  exact Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)

/-- The interior of its closure is the unpunctured open interval. -/
theorem interior_closure_punctured : interior (closure PuncturedInterval.subset) =
    Ioo (0 : ℝ) 1 := by rw [closure_punctured, interior_Icc]

/-- The two component intervals are individually regular open. -/
theorem component_interiors_closures :
    interior (closure leftOpen) = leftOpen ∧ interior (closure rightOpen) = rightOpen := by
  constructor <;> simp [leftOpen, rightOpen, closure_Ioo, interior_Icc]

/-- Their open union fails to be regular open. -/
theorem punctured_ne_interior_closure :
    PuncturedInterval.subset ≠ interior (closure PuncturedInterval.subset) := by
  intro h
  have hm : (1 / 2 : ℝ) ∈ interior (closure PuncturedInterval.subset) := by
    rw [interior_closure_punctured]
    constructor <;> norm_num
  rw [← h] at hm
  norm_num [PuncturedInterval.subset] at hm

/-- The two open intervals are disjoint. -/
theorem open_intersection : leftOpen ∩ rightOpen = ∅ := by
  ext x
  simp only [leftOpen, rightOpen, mem_inter_iff, mem_Ioo, mem_empty_iff_false, iff_false]
  rintro ⟨⟨_, hx⟩, ⟨hy, _⟩⟩
  exact lt_asymm hx hy

/-- Their closures instead intersect in the midpoint. -/
theorem closed_intersection : Icc (0 : ℝ) (1 / 2) ∩ Icc (1 / 2) 1 = {1 / 2} := by
  ext x
  simp only [mem_inter_iff, mem_Icc, mem_singleton_iff]
  constructor
  · rintro ⟨⟨_, hx⟩, ⟨hy, _⟩⟩
    exact le_antisymm hx hy
  · rintro rfl
    norm_num

/-- Closing the intersection and intersecting the closures give different sets. -/
theorem closure_intersection_comparison :
    closure (leftOpen ∩ rightOpen) = ∅ ∧
      closure leftOpen ∩ closure rightOpen = {1 / 2} := by
  constructor
  · simp [open_intersection]
  · simpa [leftOpen, rightOpen, closure_Ioo] using closed_intersection

/-- Each of the two adjoining closed intervals is regular closed. -/
theorem component_closures_interiors :
    closure (interior (Icc (0 : ℝ) (1 / 2))) = Icc 0 (1 / 2) ∧
      closure (interior (Icc (1 / 2 : ℝ) 1)) = Icc (1 / 2) 1 := by
  constructor <;> simp [interior_Icc, closure_Ioo]

/-- Their singleton intersection is not regular closed. -/
theorem singleton_not_regularClosed :
    closure (interior ({1 / 2} : Set ℝ)) ≠ {1 / 2} := by simp

/-- The interiors of the two closed intervals omit their common midpoint. -/
theorem interiors_union :
    interior (Icc (0 : ℝ) (1 / 2)) ∪ interior (Icc (1 / 2) 1) =
      PuncturedInterval.subset := by simp only [interior_Icc, PuncturedInterval.subset]

/-- The interior of their union includes the midpoint. -/
theorem interior_union :
    interior (Icc (0 : ℝ) (1 / 2) ∪ Icc (1 / 2) 1) = Ioo 0 1 := by
  rw [Icc_union_Icc_eq_Icc (by norm_num) (by norm_num), interior_Icc]

/-- The two open components have the real-line topological type. -/
def leftOpenHomeomorph : leftOpen ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal 0 (1 / 2) (by norm_num)

/-- The right component has the real-line topological type. -/
def rightOpenHomeomorph : rightOpen ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal (1 / 2) 1 (by norm_num)

/-- The left closed half is a closed unit interval. -/
def leftClosedHomeomorph : Icc (0 : ℝ) (1 / 2) ≃ₜ unitInterval :=
  iccHomeoI 0 (1 / 2) (by norm_num)

/-- The right closed half is a closed unit interval. -/
def rightClosedHomeomorph : Icc (1 / 2 : ℝ) 1 ≃ₜ unitInterval :=
  iccHomeoI (1 / 2) 1 (by norm_num)

/-- The iterated interior and closure operations from the punctured-interval example. -/
theorem punctured_operation_table :
    interior PuncturedInterval.subset = PuncturedInterval.subset ∧
    interior (closure (interior PuncturedInterval.subset)) = Ioo (0 : ℝ) 1 ∧
    interior (closure PuncturedInterval.subset) = Ioo (0 : ℝ) 1 ∧
    closure (interior PuncturedInterval.subset) = Icc (0 : ℝ) 1 ∧
    closure (interior (closure PuncturedInterval.subset)) = Icc (0 : ℝ) 1 ∧
    closure PuncturedInterval.subset = Icc (0 : ℝ) 1 := by
  simp only [isOpen_punctured.interior_eq, closure_punctured, interior_Icc,
    closure_Ioo (by norm_num : (0 : ℝ) ≠ 1)]
  trivial

/-- Applying exterior twice fills the missing midpoint but not the two endpoints. -/
theorem exterior_exterior_punctured :
    interior (interior PuncturedInterval.subsetᶜ)ᶜ = Ioo (0 : ℝ) 1 := by
  have h : interior PuncturedInterval.subsetᶜ = (closure PuncturedInterval.subset)ᶜ :=
    interior_compl
  rw [h, compl_compl, interior_closure_punctured]

end TopologyByExample.BookIntervals

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.RealSubspaceEmbeddings
section _Consolidated_007

/-!
# Embeddings of intervals and ambient inequivalence of finite arrangements

The open and closed unit intervals embed into one another without being
homeomorphic. The two interval-and-two-point arrangements are homeomorphic
as subspaces, but no homeomorphism of the ambient real line identifies them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.BookEmbeddings

/-- The inclusion of the open unit interval in the closed unit interval. -/
def openToClosed : Ioo (0 : ℝ) 1 → Icc (0 : ℝ) 1 :=
  inclusion Ioo_subset_Icc_self

/-- The inclusion is a topological embedding. -/
theorem isEmbedding_openToClosed : IsEmbedding openToClosed :=
  IsEmbedding.subtypeVal.codRestrict _ _

/-- Affine compression embeds the closed interval into the open one. -/
def closedToOpen (x : Icc (0 : ℝ) 1) : Ioo (0 : ℝ) 1 :=
  ⟨x.val / 2 + 1 / 4, by constructor <;> linarith [x.property.1, x.property.2]⟩

/-- The affine compression is an embedding. -/
theorem isEmbedding_closedToOpen : IsEmbedding closedToOpen := by
  have hc : Continuous closedToOpen :=
    (continuous_subtypeVal.div_const 2 |>.add_const (1 / 4 : ℝ)).subtype_mk _
  apply hc.isClosedEmbedding ?_ |>.isEmbedding
  intro x y h
  apply Subtype.ext
  have hh := congrArg Subtype.val h
  change x.val / 2 + 1 / 4 = y.val / 2 + 1 / 4 at hh
  linarith

/-- The image of the affine embedding is exactly the middle closed half. -/
theorem range_closedToOpen_val :
    range (fun x ↦ (closedToOpen x).val) = Icc (1 / 4 : ℝ) (3 / 4) := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    change 1 / 4 ≤ x.val / 2 + 1 / 4 ∧ x.val / 2 + 1 / 4 ≤ 3 / 4
    constructor <;> linarith [x.property.1, x.property.2]
  · intro hy
    refine ⟨⟨2 * y - 1 / 2, ?_⟩, ?_⟩
    · constructor <;> linarith [hy.1, hy.2]
    · change (2 * y - 1 / 2) / 2 + 1 / 4 = y
      ring

/-- The two intervals nevertheless are not homeomorphic. -/
theorem not_homeomorphic_intervals : IsEmpty (Ioo (0 : ℝ) 1 ≃ₜ Icc (0 : ℝ) 1) := by
  refine ⟨fun e ↦ ?_⟩
  let h : Icc (0 : ℝ) 1 ≃ₜ ℝ := e.symm.trans (SeparatedRealSubsets.intervalReal 0 1 (by norm_num))
  exact RealLine.not_compactSpace (h.surjective.compactSpace h.continuous)

open IntervalTwoPoints

private theorem first_bounds {x : ℝ} (hx : x ∈ firstSet) : 0 ≤ x ∧ x ≤ 3 := by
  rcases hx with (hx | hx) | hx
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num
  · constructor <;> linarith [hx.1, hx.2]
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num

private theorem second_nonneg {x : ℝ} (hx : x ∈ secondSet) : 0 ≤ x := by
  rcases hx with (hx | hx) | hx
  · exact hx.1
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num
  · simp only [mem_singleton_iff] at hx
    subst x
    norm_num

/-- An increasing map cannot carry the first arrangement onto the second. -/
theorem no_strictMono_image {f : ℝ → ℝ} (hf : StrictMono f) :
    f '' firstSet ≠ secondSet := by
  intro he
  have hzero : (0 : ℝ) ∈ firstSet := by simp [firstSet]
  have hmin : f 0 = 0 := by
    have hlo := second_nonneg (he ▸ mem_image_of_mem f hzero)
    obtain ⟨x, hx, hfx⟩ := he.symm ▸ (show (0 : ℝ) ∈ secondSet by simp [secondSet])
    have hhi := hf.monotone (first_bounds hx).1
    rw [hfx] at hhi
    exact le_antisymm hhi hlo
  have hpos : 0 < f 1 := by simpa [hmin] using hf (show (0 : ℝ) < 1 by norm_num)
  let y : ℝ := min (f 1) 1 / 2
  have hypos : 0 < y := by dsimp [y]; positivity
  have hylt : y < f 1 := by dsimp [y]; linarith [min_le_left (f 1) 1]
  have hyone : y ≤ 1 := by dsimp [y]; linarith [min_le_right (f 1) 1]
  have hy : y ∈ secondSet := Or.inl (Or.inl ⟨hypos.le, hyone⟩)
  obtain ⟨x, hx, hfx⟩ := he.symm ▸ hy
  have hxpos : 0 < x := hf.lt_iff_lt.mp (by rw [hfx, hmin]; exact hypos)
  have hxlt : x < 1 := hf.lt_iff_lt.mp (by rw [hfx]; exact hylt)
  rcases hx with (hx | hx) | hx
  · simp only [mem_singleton_iff] at hx
    linarith
  · linarith [hx.1]
  · simp only [mem_singleton_iff] at hx
    linarith

/-- A decreasing map cannot carry the first arrangement onto the second. -/
theorem no_strictAnti_image {f : ℝ → ℝ} (hf : StrictAnti f) :
    f '' firstSet ≠ secondSet := by
  intro he
  have hthree : (3 : ℝ) ∈ firstSet := by simp [firstSet]
  have hmin : f 3 = 0 := by
    have hlo := second_nonneg (he ▸ mem_image_of_mem f hthree)
    obtain ⟨x, hx, hfx⟩ := he.symm ▸ (show (0 : ℝ) ∈ secondSet by simp [secondSet])
    have hhi := hf.antitone (first_bounds hx).2
    rw [hfx] at hhi
    exact le_antisymm hhi hlo
  have hpos : 0 < f 2 := by simpa [hmin] using hf (show (2 : ℝ) < 3 by norm_num)
  let y : ℝ := min (f 2) 1 / 2
  have hypos : 0 < y := by dsimp [y]; positivity
  have hylt : y < f 2 := by dsimp [y]; linarith [min_le_left (f 2) 1]
  have hyone : y ≤ 1 := by dsimp [y]; linarith [min_le_right (f 2) 1]
  have hy : y ∈ secondSet := Or.inl (Or.inl ⟨hypos.le, hyone⟩)
  obtain ⟨x, hx, hfx⟩ := he.symm ▸ hy
  have hxlt : x < 3 := hf.lt_iff_gt.mp (by rw [hfx, hmin]; exact hypos)
  have hxgt : 2 < x := hf.lt_iff_gt.mp (by rw [hfx]; exact hylt)
  rcases hx with (hx | hx) | hx
  · simp only [mem_singleton_iff] at hx
    linarith
  · linarith [hx.2]
  · simp only [mem_singleton_iff] at hx
    linarith

/-- No ambient real-line homeomorphism identifies the two homeomorphic subspaces. -/
theorem no_ambient_homeomorph : ¬∃ h : ℝ ≃ₜ ℝ, h '' firstSet = secondSet := by
  rintro ⟨h, he⟩
  rcases h.continuous.strictMono_of_inj h.injective with hm | ha
  · exact no_strictMono_image hm he
  · exact no_strictAnti_image ha he

end TopologyByExample.BookEmbeddings

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.RealUltrafilters
section _Consolidated_008

/-!
# Real-convergent ultrafilters and countable clopen intersections

An ultrafilter whose images under all continuous real functions converge is
countably complete on clopen subsets of a P-space. If every such ultrafilter
converges, the real evaluation embedding has closed image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every continuous real-valued function has a finite real limit along the filter. -/
def RealConvergent (F : Filter X) : Prop :=
  ∀ f : C(X, ℝ), ∃ r : ℝ, Tendsto f F (𝓝 r)

/-- The first failed set of a countable family, with zero used if none fails. -/
def firstClopenFailure (s : ℕ → Set X) (x : X) : ℕ := by
  classical
  exact if h : ∃ n, x ∉ s n then Nat.find h else 0

/-- For a countable clopen family on a P-space, the first-failure function is locally constant. -/
theorem isLocallyConstant_firstClopenFailure [PSpace X] (s : ℕ → Set X)
    (hs : ∀ n, IsClopen (s n)) : IsLocallyConstant (firstClopenFailure s) := by
  classical
  rw [IsLocallyConstant.iff_exists_open]
  intro x
  by_cases hx : ∃ n, x ∉ s n
  · let k := Nat.find hx
    let U : Set X := (s k)ᶜ ∩ ⋂ n : Fin k, s n.val
    have hU : IsOpen U := (hs k).isClosed.isOpen_compl.inter
      (isOpen_iInter_of_finite fun n ↦ (hs n.val).isOpen)
    refine ⟨U, hU, ⟨Nat.find_spec hx, mem_iInter.2 ?_⟩, ?_⟩
    · intro n
      exact not_not.1 (Nat.find_min hx n.isLt)
    · intro y hy
      have hybad : ∃ n, y ∉ s n := ⟨k, hy.1⟩
      simp only [firstClopenFailure, dite_eq_left hx, dite_eq_left hybad]
      apply (Nat.find_eq_iff hybad).2
      refine ⟨hy.1, fun n hn ↦ ?_⟩
      exact not_not.2 (mem_iInter.1 hy.2 ⟨n, hn⟩)
  · have hxall : ∀ n, x ∈ s n := by simpa using hx
    refine ⟨⋂ n, s n, PSpace.isOpen_iInter _ (fun n ↦ (hs n).isOpen),
      mem_iInter.2 hxall, ?_⟩
    intro y hy
    have hynone : ¬∃ n, y ∉ s n := by simpa using mem_iInter.1 hy
    simp only [firstClopenFailure, dite_eq_right hx, dite_eq_right hynone]

/-- Real convergence forces closure under countable intersections of clopen members. -/
theorem RealConvergent.iInter_mem [PSpace X] {F : Ultrafilter X}
    (hF : RealConvergent (F : Filter X)) (s : ℕ → Set X)
    (hs : ∀ n, IsClopen (s n)) (hmem : ∀ n, s n ∈ F) : (⋂ n, s n) ∈ F := by
  classical
  by_contra hbad
  have hc : (⋂ n, s n)ᶜ ∈ F := Ultrafilter.compl_mem_iff_notMem.2 hbad
  have ht : Tendsto (firstClopenFailure s) (F : Filter X) atTop := by
    refine tendsto_atTop.2 fun n ↦ ?_
    have hm : (⋂ k : Fin n, s k.val) ∈ F := Filter.iInter_mem.2 (fun k ↦ hmem k.val)
    filter_upwards [hc, hm] with x hx hxs
    have hex : ∃ k, x ∉ s k := by simpa using hx
    simp only [firstClopenFailure, dite_eq_left hex]
    by_contra hn
    exact Nat.find_spec hex (mem_iInter.1 hxs ⟨Nat.find hex, Nat.lt_of_not_ge hn⟩)
  let f : C(X, ℝ) := ⟨fun x ↦ (firstClopenFailure s x : ℝ),
    continuous_of_discreteTopology.comp (isLocallyConstant_firstClopenFailure s hs).continuous⟩
  obtain ⟨r, hr⟩ := hF f
  have hat : Tendsto f (F : Filter X) atTop := tendsto_natCast_atTop_atTop.comp ht
  exact not_tendsto_atTop_of_tendsto_nhds hr hat

/-- An evaluation-closure point is approached by an ultrafilter on the original space. -/
theorem exists_real_ultrafilter_of_mem_evaluation_closure
    {z : C(X, ℝ) → ℝ} (hz : z ∈ closure (range (realEvaluation (X := X)))) :
    ∃ F : Ultrafilter X, Tendsto realEvaluation (F : Filter X) (𝓝 z) := by
  have hn : NeBot (comap (realEvaluation (X := X)) (𝓝 z)) := by
    apply comap_neBot
    intro U hU
    obtain ⟨y, hyU, x, rfl⟩ := (mem_closure_iff_nhds.1 hz U hU)
    exact ⟨x, hyU⟩
  let := hn
  exact ⟨Ultrafilter.of (comap realEvaluation (𝓝 z)),
    tendsto_iff_comap.2 (Ultrafilter.of_le _)⟩

/-- If every real-convergent ultrafilter converges, a Tychonoff space is realcompact. -/
theorem RealcompactSpace.of_real_ultrafilters [T35Space X]
    (h : ∀ F : Ultrafilter X, RealConvergent (F : Filter X) →
      ∃ x : X, (F : Filter X) ≤ 𝓝 x) : RealcompactSpace X := by
  refine ⟨⟨isEmbedding_realEvaluation, isClosed_of_closure_subset ?_⟩⟩
  intro z hz
  obtain ⟨F, hF⟩ := exists_real_ultrafilter_of_mem_evaluation_closure hz
  have hr : RealConvergent (F : Filter X) := by
    intro f
    exact ⟨z f, (continuous_apply f).continuousAt.tendsto.comp hF⟩
  obtain ⟨x, hx⟩ := h F hr
  have he : realEvaluation x = z := tendsto_nhds_unique
    (continuous_realEvaluation.continuousAt.tendsto.mono_left hx) hF
  exact ⟨x, he⟩

end TopologyByExample

end

end _Consolidated_008
