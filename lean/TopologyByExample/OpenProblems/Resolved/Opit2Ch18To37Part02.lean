/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Tactic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Analysis.Complex.Circle
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Algebra.Module.ModuleTopology
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.DendroidTrees.Retractions
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer015
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
import TopologyByExample.Theorems.ContractibleCurveFixedPoints
public import TopologyByExample.Theorems.SubcontinuumMaps
public import TopologyByExample.OpenProblems.Resolved.Helpers.UniformlyPathConnected
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02`

Consolidated from 21 open-problem solution modules. The tree approximation argument
is now in the main library.

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0088/Selection.lean
section _Consolidated_002

/-!
# Continuous selections in a vertical strip

Over a hereditarily indecomposable continuum, every open neighborhood of a
connected compact set projecting onto the base contains the graph of a
continuous function. The order principle yields a downward cut in the closed
complement. A partition of unity then interpolates strictly between its sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088


open Vertical

private abbrev J := Icc (-1 : ℝ) 2

private def botJ : J := ⟨-1, by norm_num⟩
private def topJ : J := ⟨2, by norm_num⟩

variable {X P : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [ConnectedSpace X] [TopologicalSpace P] [T2Space P] [CompactSpace P] [ConnectedSpace P]

private def height (p : X × J) : ℝ := p.2.val

omit [T2Space X] [CompactSpace X] [ConnectedSpace X] in
private theorem height_continuous : Continuous (height (X := X)) :=
  continuous_subtypeVal.comp continuous_snd

private theorem exists_cut (hi : HasNestedSubcontinua X)
    {p : P → X} (cp : Continuous p) (sp : Surjective p)
    {k : P → ℝ} (ck : Continuous k) (hk : ∀ y, k y ∈ Icc 0 1)
    {S : Set (X × J)} (cs : IsClosed S)
    (hb : ∀ x, (x, botJ) ∈ S) (ht : ∀ x, (x, topJ) ∈ S)
    (hne : ∀ a ∈ S, ∀ y, a.1 = p y → height a ≠ k y) :
    ∃ C, Cut Prod.fst height S C ∧ (∀ x, (x, botJ) ∈ C) ∧ (∀ x, (x, topJ) ∉ C) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have aux : ∃ C, Cut Prod.fst height S C ∧ (x, botJ) ∈ C ∧ (x, topJ) ∉ C := by
    by_contra! hn
    have he : ∀ C, Cut Prod.fst height S C → ((x, botJ) ∈ C ↔ (x, topJ) ∈ C) :=
      fun C u ↦ ⟨hn C u, fun h ↦ u.down h (hb x) rfl (by change (-1 : ℝ) ≤ 2; norm_num)⟩
    obtain ⟨T, hts, st, h0, h1⟩ := exists_strong continuous_fst height_continuous
      cs (hb x) (ht x) he
    obtain ⟨y, hy⟩ := sp x
    have cK := st.c.isCompact.image continuous_fst
    have hK := st.image continuous_fst height_continuous ⟨_, h0⟩
    have sub : Prod.fst '' T ⊆ p '' univ := by rw [image_univ, sp.range_eq]; exact subset_univ _
    have hym : p y ∈ Prod.fst '' T := ⟨(x, botJ), h0, hy.symm⟩
    obtain ⟨V, _, cv, pv, hyv, ev⟩ := lift_through hi cp isClosed_univ isPreconnected_univ
      sub cK hK (mem_univ y) hym
    have hlt : height (x, botJ) < k y :=
      lt_of_lt_of_le (by change (-1 : ℝ) < 0; norm_num) (hk y).1
    have hlt' := st.order hi continuous_fst cp height_continuous ck cv pv ev.symm
      (fun a ha b _ ↦ hne a (hts ha) b) h0 hyv hy.symm hlt _ h1 y hyv hy.symm
    exact hlt'.not_ge ((hk y).2.trans (by change (1 : ℝ) ≤ 2; norm_num))
  obtain ⟨C, u, hc, hd⟩ := aux
  have side (j : J) (hj : ∀ y, (y, j) ∈ S) : (∀ y, (y, j) ∈ C) ∨ (∀ y, (y, j) ∉ C) := by
    let D := range (fun y : X ↦ (y, j))
    have cf : Continuous (fun y : X ↦ (y, j)) := continuous_id.prodMk continuous_const
    have cov : D ⊆ C ∪ S \ C := by
      rintro _ ⟨y, rfl⟩
      exact (em ((y, j) ∈ C)).imp_right (fun h ↦ ⟨hj y, h⟩)
    have dj : Disjoint C (S \ C) := disjoint_left.mpr fun _ h k ↦ k.2 h
    have or := (isPreconnected_iff_subset_of_fully_disjoint_closed (isCompact_range cf).isClosed).mp
      (isPreconnected_range cf) C _ u.c u.d cov dj
    exact or.imp (fun h y ↦ h (mem_range_self y)) (fun h y ↦ (h (mem_range_self y)).2)
  exact ⟨C, u, (side botJ hb).resolve_right fun h ↦ h x hc,
    (side topJ ht).resolve_left fun h ↦ hd (h x)⟩

omit [ConnectedSpace X] in
private theorem interpolate {C D : Set (X × J)} (cc : IsClosed C) (cd : IsClosed D)
    (hb : ∀ x, (x, botJ) ∈ C) (ht : ∀ x, (x, topJ) ∈ D)
    (hsep : ∀ a ∈ C, ∀ b ∈ D, a.1 = b.1 → height a < height b) :
    ∃ r : X → J, Continuous r ∧ ∀ x, (x, r x) ∉ C ∪ D := by
  let T : X → Set ℝ := fun x ↦ {t | (∀ a ∈ C, a.1 = x → height a < t) ∧
    (∀ b ∈ D, b.1 = x → t < height b)}
  have cv : ∀ x, Convex ℝ (T x) := by
    intro x a ha b hb u v hu hv huv
    exact ⟨fun z hz e ↦ convex_Ioi (𝕜 := ℝ) (height z) (ha.1 z hz e) (hb.1 z hz e) hu hv huv,
      fun z hz e ↦ convex_Iio (𝕜 := ℝ) (height z) (ha.2 z hz e) (hb.2 z hz e) hu hv huv⟩
  have ch : Continuous (height (X := X)) := height_continuous
  have loc (x : X) : ∃ t, ∀ᶠ y in 𝓝 x, t ∈ T y := by
    have cx := isClosed_singleton (x := x) |>.preimage (continuous_fst (Y := J))
    obtain ⟨a, ⟨ha, ax⟩, hm⟩ := (cc.inter cx).isCompact.exists_isMaxOn
      ⟨(x, botJ), hb x, rfl⟩ ch.continuousOn
    obtain ⟨b, ⟨hb, bx⟩, hn⟩ := (cd.inter cx).isCompact.exists_isMinOn
      ⟨(x, topJ), ht x, rfl⟩ ch.continuousOn
    change a.1 = x at ax
    change b.1 = x at bx
    obtain ⟨t, hl, hu⟩ := exists_between (hsep _ ha _ hb (ax.trans bx.symm))
    let L := Prod.fst '' (C ∩ {a | t ≤ height a})
    let U := Prod.fst '' (D ∩ {b | height b ≤ t})
    have cl : IsClosed L :=
      continuous_fst.isClosedMap _ (cc.inter (isClosed_le continuous_const ch))
    have cu : IsClosed U :=
      continuous_fst.isClosedMap _ (cd.inter (isClosed_le ch continuous_const))
    have xl : x ∉ L := by
      rintro ⟨z, ⟨hz, he⟩, ez⟩
      exact hl.not_ge (le_trans he (hm ⟨hz, ez⟩))
    have xu : x ∉ U := by
      rintro ⟨z, ⟨hz, he⟩, ez⟩
      exact hu.not_ge (le_trans (hn ⟨hz, ez⟩) he)
    refine ⟨t, ?_⟩
    filter_upwards [cl.isOpen_compl.mem_nhds xl, cu.isOpen_compl.mem_nhds xu] with y hyl hyu
    exact ⟨fun z hz ez ↦ lt_of_not_ge fun h ↦ hyl ⟨z, ⟨hz, h⟩, ez⟩,
      fun z hz ez ↦ lt_of_not_ge fun h ↦ hyu ⟨z, ⟨hz, h⟩, ez⟩⟩
  obtain ⟨r, hr⟩ := exists_continuous_forall_mem_convex_of_local_const cv loc
  let q : X → J := fun x ↦ ⟨r x, ((hr x).1 _ (hb x) rfl).le, ((hr x).2 _ (ht x) rfl).le⟩
  refine ⟨q, r.continuous.subtype_mk _, fun x hx ↦ ?_⟩
  exact hx.elim (fun h ↦ lt_irrefl (r x) ((hr x).1 _ h rfl))
    (fun h ↦ lt_irrefl (r x) ((hr x).2 _ h rfl))


/-- Given a map from a continuum onto a space with nested subcontinua, any open
neighborhood of the joint image of that map and an interval-valued function
contains the graph of a continuous selection. -/
theorem approximate_selection (hi : HasNestedSubcontinua X)
    {p : P → X} (cp : Continuous p) (sp : Surjective p)
    {k : P → unitInterval} (ck : Continuous k)
    {U : Set (X × unitInterval)} (hu : IsOpen U) (hm : ∀ y, (p y, k y) ∈ U) :
    ∃ r : X → unitInterval, Continuous r ∧ ∀ x, (x, r x) ∈ U := by
  let v : J → unitInterval := fun t ↦ projIcc 0 1 zero_le_one (t : ℝ)
  have cv : Continuous v := continuous_projIcc.comp continuous_subtypeVal
  let w : X × J → X × unitInterval := fun a ↦ (a.1, v a.2)
  have cw : Continuous w := continuous_fst.prodMk (cv.comp continuous_snd)
  let S := (w ⁻¹' U)ᶜ ∪ (Prod.snd ⁻¹' {botJ, topJ})
  have cs : IsClosed S :=
    (hu.preimage cw).isClosed_compl.union (
      ((finite_singleton topJ).insert botJ).isClosed.preimage continuous_snd)
  have hb (x : X) : (x, botJ) ∈ S := Or.inr (Or.inl rfl)
  have ht (x : X) : (x, topJ) ∈ S := Or.inr (Or.inr rfl)
  have hne (a : X × J) (ha : a ∈ S) (y : P) (e : a.1 = p y) :
      height a ≠ (k y).val := by
    intro he
    rcases ha with hn | (hb | ht)
    · have eq : w a = (p y, k y) := Prod.ext e (by
        change projIcc (0 : ℝ) 1 zero_le_one (height a) = k y
        rw [he, projIcc_val])
      exact hn (show w a ∈ U from eq.symm ▸ hm y)
    · have hx : height a = -1 := congrArg Subtype.val (show a.2 = botJ from hb)
      linarith [(k y).property.1]
    · have hx : height a = 2 := congrArg Subtype.val (show a.2 = topJ from ht)
      linarith [(k y).property.2]
  obtain ⟨C, u, h0, h1⟩ := exists_cut hi cp sp (continuous_subtypeVal.comp ck)
    (fun y ↦ (k y).property) cs hb ht hne
  obtain ⟨r, cr, hr⟩ := interpolate u.c u.d h0 (fun x ↦ ⟨ht x, h1 x⟩)
    (fun a ha b hb he ↦ lt_of_not_ge fun h ↦ hb.2 (u.down ha hb.1 he h))
  refine ⟨fun x ↦ v (r x), cv.comp cr, ?_⟩
  intro x
  by_contra hn
  have hs : (x, r x) ∈ S := Or.inl hn
  exact hr x ((em ((x, r x) ∈ C)).imp_right (fun h ↦ ⟨hs, h⟩))


section Chainable

variable {Y : Type} [MetricSpace Y] [CompactSpace Y] [ConnectedSpace Y]

private theorem small_fibers (hi : HasNestedSubcontinua Y)
    {Q : Type} [MetricSpace Q] (hq : IsChainableContinuum Q)
    {p : Q → Y} (cp : Continuous p) (sp : Surjective p)
    {ε : ℝ} (he : 0 < ε) :
    ∃ r : Y → unitInterval, Continuous r ∧ ∀ x y, r x = r y → dist x y < ε := by
  have : CompactSpace Q := hq.1.1.2.1
  have : ConnectedSpace Q := hq.1.1.2.2.1
  obtain ⟨δ, hd, ud⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous cp) (ε / 2) (half_pos he)
  obtain ⟨k, ck, sk, hk⟩ := hq.2 δ hd
  let F := {a : (Y × unitInterval) × Q | a.1.2 = k a.2} ∩
    {a | ε / 2 ≤ dist a.1.1 (p a.2)}
  have cF : IsClosed F :=
    (isClosed_eq (continuous_snd.comp continuous_fst) (ck.comp continuous_snd)).inter
      (isClosed_le continuous_const
        ((continuous_fst.comp continuous_fst).dist (cp.comp continuous_snd)))
  let U := (Prod.fst '' F)ᶜ
  have hu : IsOpen U := (continuous_fst.isClosedMap _ cF).isOpen_compl
  have hm (x : Q) : (p x, k x) ∈ U := by
    rintro ⟨⟨a, y⟩, ⟨he, hle⟩, e⟩
    change a = (p x, k x) at e
    subst a
    exact (ud (hk _ x y he rfl)).not_ge hle
  obtain ⟨r, cr, hr⟩ := approximate_selection hi cp sp ck hu hm
  have hclose (x : Y) (y : Q) (e : r x = k y) : dist x (p y) < ε / 2 :=
    lt_of_not_ge fun h ↦ hr x ⟨((x, r x), y), ⟨e, h⟩, rfl⟩
  refine ⟨r, cr, fun x y e ↦ ?_⟩
  obtain ⟨z, hz⟩ := sk (r x)
  have hx := hclose x z hz.symm
  have hy := hclose y z (hz.trans e).symm
  linarith [dist_triangle_right x y (p z)]

private theorem normalize {r : Y → unitInterval} (cr : Continuous r)
    {a b : Y} (hne : r a ≠ r b) :
    ∃ g : Y → unitInterval, Continuous g ∧ Surjective g ∧ ∀ x y, g x = g y → r x = r y := by
  let f : Y → ℝ := fun x ↦ (r x).val
  have cf : Continuous f := continuous_subtypeVal.comp cr
  obtain ⟨p, hp, hlo⟩ := isCompact_univ.exists_isMinOn ⟨a, mem_univ _⟩ cf.continuousOn
  obtain ⟨q, hq, hhi⟩ := isCompact_univ.exists_isMaxOn ⟨b, mem_univ _⟩ cf.continuousOn
  have hlt : f p < f q := by
    by_contra! h
    exact hne (Subtype.ext (le_antisymm ((hhi (mem_univ a)).trans
      (h.trans (hlo (mem_univ b)))) ((hhi (mem_univ b)).trans (h.trans (hlo (mem_univ a))))))
  have hd := sub_pos.mpr hlt
  let g : Y → unitInterval := fun x ↦ ⟨(f x - f p) / (f q - f p),
    div_nonneg (sub_nonneg.mpr (hlo (mem_univ x))) hd.le,
    (div_le_one hd).mpr (sub_le_sub (hhi (mem_univ x)) le_rfl)⟩
  have cg : Continuous g := ((cf.sub continuous_const).div_const _).subtype_mk _
  refine ⟨g, cg, ?_, ?_⟩
  · have gp : (g p).val = 0 := by simp only [sub_self, zero_div, g]
    have gq : (g q).val = 1 := by simp only [ne_eq, hd.ne', not_false_eq_true, div_self, g]
    intro t
    have ht : t.val ∈ Icc (g p).val (g q).val := by rw [gp, gq]; exact t.property
    obtain ⟨z, _, hz⟩ := isPreconnected_univ.intermediate_value hp hq
      (continuous_subtypeVal.comp cg).continuousOn ht
    exact ⟨z, Subtype.ext hz⟩
  · intro x y e
    have he : (f x - f p) / (f q - f p) = (f y - f p) / (f q - f p) :=
      congrArg Subtype.val e
    exact Subtype.ext (sub_left_inj.mp ((div_left_inj₀ hd.ne').mp he))

omit [CompactSpace Y] [ConnectedSpace Y] in
/-- A weakly chainable hereditarily indecomposable metric continuum is chainable. -/
theorem chainable (hi : IsHereditarilyIndecomposable Y) (hw : IsWeaklyChainableContinuum Y) :
    IsChainableContinuum Y := by
  have : CompactSpace Y := hi.1.2.1
  have : ConnectedSpace Y := hi.1.2.2.1
  have : Nontrivial Y := hi.1.1
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨hm, Q, d, p, hq, cp, sp⟩ := hw
  refine ⟨hm, ?_⟩
  intro ε he
  obtain ⟨r, cr, hsmall⟩ := small_fibers (nested_of_hi hi) hq cp sp
    (lt_min he (dist_pos.mpr hab))
  have hn : r a ≠ r b := fun h ↦
    (hsmall a b h).not_ge (min_le_right _ _)
  obtain ⟨g, cg, sg, hg⟩ := normalize cr hn
  exact ⟨g, cg, sg, fun _ x y hx hy ↦ (hsmall x y (hg x y (hx.trans hy.symm))).trans_le
    (min_le_left _ _)⟩

end Chainable

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_002

-- Source: TbeOp0710.lean
section _Consolidated_003

/-!
# TBE-OP-0710: path connected homogeneous continua are uniformly path connected

Problem TBE-OP-0710 (Prajs, in *Open Problems in Topology II*, Ch. 37, Question 4) asks whether
every path connected homogeneous metric continuum is uniformly path connected; Prajs's 2016
paper below attributes the question to D. P. Bellamy (*Short paths in homogeneous continua*,
Topology Appl. 26 (1987) 287–291, not read). The answer is yes:

* J. R. Prajs, *Uniformly path connected homogeneous continua*, Topology Proc. 48 (2016)
  299–308, Theorem 2.7 (read in full).

The proof is `UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`; the module docstring
of `UniformlyPathConnected.Main` lists which steps follow the paper and which are the agents'
own replacements. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0710

/-- Every path connected homogeneous metric continuum is uniformly path connected. -/
theorem proved : Opit2Ch18To37.PrajsPathConnectedHomogeneousUniformlyPathConnected := by
  intro X _ hX hhom _
  obtain ⟨⟨hnt, hcpt, -, -⟩, -⟩ := hX
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  exact UniformlyPathConnected.uniformlyPathConnected_of_homogeneous hhom

end TopologyByExample.OpenProblems.Solutions.TbeOp0710

end
end _Consolidated_003

-- Source: TbeOp0932.lean
section _Consolidated_004

/-!
# TBE-OP-0932: a metric on the pseudo-arc for which diameter is a Whitney map

We disprove `Opit2Ch18To37.IllanesDiameterWhitneyMapImpliesArc`, Illanes's question (*Open
Problems in Topology II*, Chapter 32, Problem 1) whether the arc is the only continuum admitting
a metric for which the diameter map on the hyperspace `C(X)` of subcontinua is a Whitney map.

The pseudo-arc admits such a metric. Since it is hereditarily indecomposable, intersecting
subcontinua are nested. A Whitney size on it (`WhitneySize`) gives, for each intermediate level
`t`, a continuous decomposition `x ↦ q x` into the subcontinua of size `t` (`Levels`). The
compatible metrics dominating a fixed one, with the uniform distance, form a complete metric
space (`MetricCone`). Adding to such a metric a small multiple of the Hausdorff distance between
the pieces `q x`, `q y` makes diameters increase strictly from every subcontinuum inside one piece
to every subcontinuum meeting several pieces (`Perturb`). For each pair of rational levels the
metrics with strictly increasing diameter on the corresponding compact family of nested pairs
form an open dense set, and the Baire category theorem gives one metric in all of them
(`exists_strict_parameter`). The pseudo-arc is not an arc.

The argument works for any nondegenerate hereditarily indecomposable metric continuum with the
nested-subcontinua property; only the pseudo-arc is used. The question as printed was read only
through a summary of the page. No published source recording this answer was found. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

private theorem realized_diameter {X Y : Type} [MetricSpace X] [MetricSpace Y]
    (d : MetricKernel X) (e : X ≃ₜ Y) (he : ∀ x y, dist (e x) (e y) = d.val (x, y))
    (K : NonemptyCompacts Y) :
    Metric.diam (K : Set Y) = kernelDiam d (K.map e.symm e.symm.continuous) := by
  let L := K.map e.symm e.symm.continuous
  have hs (x y : Y) : dist x y = d.val (e.symm x, e.symm y) := by
    simpa only [Homeomorph.apply_symm_apply] using he (e.symm x) (e.symm y)
  apply le_antisymm
  · apply Metric.diam_le_of_forall_dist_le_of_nonempty K.nonempty
    intro x hx y hy
    rw [hs]
    exact le_kernelDiam d L (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  · obtain ⟨x, ⟨a, ha, rfl⟩, y, ⟨b, hb, rfl⟩, h⟩ := kernelDiam_attained d L
    exact h.symm.trans_le ((hs a b).symm.trans_le (Metric.dist_le_diam_of_mem
      K.isCompact.isBounded ha hb))

/-- A compatible metric on the nondegenerate pseudo-arc has strictly increasing diameter on
each pair of properly nested subcontinua. The pseudo-arc is not homeomorphic to an arc. -/
theorem disproved : ¬ IllanesDiameterWhitneyMapImpliesArc := by
  obtain ⟨d, hd⟩ := exists_strict_parameter PseudoArcConstruction.hasNestedSubcontinua
    kernelDiam continuous_kernelDiam improve_kernel
  obtain ⟨Y, mY, e, he⟩ := kernel_realization d
  exact disproved_of_model e (kernelDiam d)
    (continuous_kernelDiam.comp (continuous_const.prodMk continuous_id))
    (realized_diameter d e he) hd

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_004

-- Source: TbeOp0088.lean
section _Consolidated_007

/-!
# Weakly chainable hereditarily indecomposable continua

For Lewis's question, a vertical selection argument transfers arbitrarily fine
interval maps to the image. The resulting chainability gives the identification
with the pseudo-arc by Bing's chain argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

open Opit2Ch18To37

/-- A weakly chainable hereditarily indecomposable continuum is homeomorphic to
the pseudo-arc. -/
theorem lewis : LewisHereditarilyIndecomposableWeaklyChainableIsPseudoArc := by
  intro X _ hi hw
  have : TopologicalSpace.MetrizableSpace X := hw.1.2
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact bing hi (chainable hi hw)

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_007

-- Source: TbeOp2900.lean
section _Consolidated_008

/-!
# An open diameter map on every sphere of dimension at least two

Problem TBE-OP-2900 (W. J. Charatonik and A. Samulewicz; A. Illanes, *Hyperspaces of
continua*, Open Problems in Topology II, Ch. 32, Problem 3) asks whether, for every `n ≥ 2`, the
sphere `Sⁿ` admits a compatible metric for which the diameter map from the hyperspace of nonempty
closed sets onto `[0, diam Sⁿ]` is open. It does. The metrics are built by repeated suspension
inside a sup-metric cube, with the suspension of a model `X` embedded by the coordinates
`t ± λ min(t, 1 - t) xⱼ` for a small weight `λ` chosen at each stage. By induction on the
dimension, every finite configuration of diameter `D` can be moved, each point by at most `C h`,
to one of diameter at most `D - h`; every submaximal configuration can be enlarged by moving
points apart in height. Approximating a closed set by a finite net, these two perturbations show
that diameter takes all nearby values on every connected neighbourhood in the hyperspace.

This settles the case of spheres asked about in the catalogue statement; the question for more
general suspensions is not addressed.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private noncomputable def weight (C : ℝ) := 1 / (128 * (C + 1))

private theorem weight_spec {C : ℝ} (h : 0 ≤ C) :
    0 < weight C ∧ weight C < 1 ∧ weight C * (C + 1) ≤ 1 / 128 := by
  dsimp only [weight]
  have hp : 0 < 128 * (C + 1) := by positivity
  refine ⟨by positivity, (div_lt_one hp).2 (by linarith), ?_⟩
  rw [div_mul_eq_mul_div, div_le_div_iff₀ hp (by norm_num)]
  linarith

private theorem model_exists (n : ℕ) :
    ∃ (J : Type) (_ : Fintype J) (_ : Nonempty J) (S : Set (J → ℝ)) (C : ℝ),
      0 ≤ C ∧ BoundedCoords S ∧ Shrinks S C ∧ Nonempty (S ≃ₜ OnePoint (Fin (n + 1) → ℝ)) := by
  induction n with
  | zero =>
    have hb : BoundedCoords base := by
      intro x hx j
      cases j
      rcases hx with h | h <;> simp [h]
    exact ⟨Bool × Unit, inferInstance, inferInstance, susp circleWeight base, 257, by norm_num,
      bounded_susp hb (by norm_num [circleWeight]) (by norm_num [circleWeight]), circle_shrinks,
      ⟨suspHomeo (by norm_num [circleWeight]) baseHomeo⟩⟩
  | succ n ih =>
    obtain ⟨J, _, _, S, C, hC, hb, hg, ⟨e⟩⟩ := ih
    obtain ⟨hl, hl', hs⟩ := weight_spec hC
    refine ⟨Bool × J, inferInstance, inferInstance, susp (weight C) S, _, ?_,
      bounded_susp hb hl.le hl'.le, shrinks_susp hC hb hg hl hs, ⟨suspHomeo hl e⟩⟩
    dsimp only [motionBound]
    positivity

/-- Every sphere of dimension at least two admits a compatible metric whose diameter map on
the hyperspace of nonempty closed subsets is open. -/
theorem proved : Opit2Ch18To37.CharatonikSamulewiczSphereOpenDiameterMap := by
  intro n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨J, _, _, S, C, hC, hb, hg, ⟨e⟩⟩ := model_exists k
  obtain ⟨hl, hl', hs⟩ := weight_spec hC
  let E := suspHomeo hl e
  have := sphereConnected (k + 1)
  have := sphereLocallyConnected ((k + 1) + 1)
  have := E.symm.compactSpace
  have := E.symm.surjective.connectedSpace E.symm.continuous
  have := E.isOpenEmbedding.locallyConnectedSpace
  rw [show 2 + k = k + 1 + 1 by omega]
  exact ⟨susp (weight C) S, inferInstance, ⟨E⟩, open_diameter_susp hl hl' hb
    (shrinks_susp hC hb hg hl hs)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_008

-- Source: TbeOp0939.lean
section _Consolidated_009

/-!
# TBE-OP-0939: path connected homogeneous continua are weakly chainable

Problem TBE-OP-0939 (J. R. Prajs, in *Open Problems in Topology II*, Ch. 37, Question 5) asks
whether every path connected homogeneous metric continuum is weakly chainable, that is, a
continuous image of a chainable continuum. The answer is yes:

* J. R. Prajs, *Pseudo-path connected homogeneous continua*, Adv. Math. 273 (2015) 271–286 (not
  read); the result is attributed to this paper in J. R. Prajs, *Uniformly path connected
  homogeneous continua*, Topology Proc. 48 (2016) 299–308 (read in full).

The chapter notes that uniformly path connected continua are weakly chainable, so that a positive
answer to its Question 4 (Prajs 2016, Theorem 2.7, formalized as
`UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`) gives one to Question 5. The proof
here does not follow the 2015 paper. It takes the compact family of pairs of paths built in the
proof of the 2016 theorem and maps the bucket handle (a chainable continuum) onto the space
(`UniformlyPathConnected.exists_surjective_of_homogeneous`); that step is the agents' own argument.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0939

open UniformlyPathConnected

/-- Every path connected homogeneous metric continuum is weakly chainable. -/
theorem proved : Opit2Ch18To37.PrajsPathConnectedHomogeneousWeaklyChainable := by
  intro X _ hX hhom _
  obtain ⟨⟨hnt, hcpt, -, -⟩, hmet⟩ := id hX
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  obtain ⟨f, hf, hfs⟩ := exists_surjective_of_homogeneous hhom
  exact ⟨hX, BucketHandle.Space, bucketHandleMetric, f, bucketHandle_chainable, hf, hfs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0939

end
end _Consolidated_009

-- Source: TbeOp0172/Circle.lean
section _Consolidated_012

/-!
# The adjacency quotient cannot be circle-like

An arbitrarily fine map to the circle would distinguish the disjoint compact
cylinders of any two nonadjacent test vertices. Use a point over the second
cycle as the cut for a real argument on the first. The first-gap argument
forces two nonadjacent neighbors to have overlapping images. No cofinality
assumption on the covering tower is needed for this obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit2Ch18To37

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {X : Type} [MetricSpace X]

/-- A circle-like adjacency quotient admits a map to the circle separating the
vertex cylinders for each nonadjacent pair in any one test graph. -/
theorem sheet_separation {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)
    (q : C.seq.Point → X) (hq : Continuous q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (hc : IsCircleLikeContinuum X) :
    ∃ g : C.seq.Point → Circle, Continuous g ∧
      (∀ x y, C.seq.Adj x y → g x = g y) ∧
      ∀ i j, ∀ x ∈ C.sheet f i, ∀ y ∈ C.sheet f j, g x = g y → B.adj i j := by
  have sep (p : B.V × B.V) : ∃ δ : ℝ, 0 < δ ∧
      ∀ x ∈ C.sheet f p.1, ∀ y ∈ C.sheet f p.2, dist (q x) (q y) < δ → B.adj p.1 p.2 := by
    by_cases h : B.adj p.1 p.2
    · exact ⟨1, zero_lt_one, fun _ _ _ _ _ ↦ h⟩
    have hk := (C.sheet_clopen f p.1).isClosed.isCompact.prod
      (C.sheet_clopen f p.2).isClosed.isCompact
    have hd : Continuous (fun z : C.seq.Point × C.seq.Point ↦ dist (q z.1) (q z.2)) :=
      (hq.comp continuous_fst).dist (hq.comp continuous_snd)
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hmin⟩ := hk.exists_isMinOn
      ((C.sheet_nonempty f _).prod (C.sheet_nonempty f _)) hd.continuousOn
    have hn : q u ≠ q v := fun h' ↦ h (C.sheet_adj f hu hv ((he u v).mp h'))
    exact ⟨_, dist_pos.mpr hn, fun x hx y hy hlt ↦
      (hlt.not_ge (hmin (show (x, y) ∈ _ from ⟨hx, hy⟩))).elim⟩
  choose δ hδ hsep using sep
  obtain ⟨p, hp⟩ := Finite.exists_min δ
  obtain ⟨g, hg, -, hg'⟩ := hc.2 _ (hδ p)
  refine ⟨g ∘ q, hg.comp hq, fun x y h ↦ congrArg g ((he x y).mpr h), ?_⟩
  intro i j x hx y hy hxy
  exact hsep (i, j) x hx y hy ((hg' _ _ _ hxy rfl).trans_le (hp _))

/-- On one cycle every real argument respecting adjacency identifies points
lying over a nonadjacent pair. -/
theorem sheet_angle {n : ℕ} (f : CEpi (T.obj n) Test.graph)
    (a : C.seq.Point → ℝ) (ha : ∀ x y, C.seq.Adj x y → a x = a y)
    (hcont : ∀ i, ∀ x ∈ C.sheet f (Test.node false i), ContinuousAt a x) :
    ∃ i j, ¬Test.graph.adj (Test.node false i) (Test.node false j) ∧
      ∃ x ∈ C.sheet f (Test.node false i), ∃ y ∈ C.sheet f (Test.node false j), a x = a y := by
  let U (i : Fin 8) := C.sheet f (Test.node false i)
  let A (i : Fin 8) := a '' U i
  let E (i j : Fin 8) := Test.graph.adj (Test.node false i) (Test.node false j)
  have hA (i : Fin 8) : IsCompact (A i) :=
    (C.sheet_clopen f _).isClosed.isCompact.image_of_continuousOn
      (fun x hx ↦ (hcont i x hx).continuousWithinAt)
  have hn (i : Fin 8) : (A i).Nonempty := (C.sheet_nonempty f _).image _
  have ht : ∀ i j, E i j → ∀ t, t ∉ A i → (∃ z ∈ A i, z < t) → ∃ w ∈ A j, w < t := by
    rintro i j hij t hmiss ⟨_, ⟨x, hx, rfl⟩, hlt⟩
    have hu : IsClopen (U i ∩ a ⁻¹' Iio t) :=
      Angle.clopen_sublevel (C.sheet_clopen f _) (hcont i) hmiss
    have hs (u : C.seq.Point) (h : u ∈ U i) (v : C.seq.Point) (h' : v ∈ U i)
        (hadj : C.seq.Adj u v) :
        u ∈ U i ∩ a ⁻¹' Iio t ↔ v ∈ U i ∩ a ⁻¹' Iio t := by
      simp only [mem_inter_iff, h, h', mem_preimage, ha u v hadj]
    obtain ⟨u, -, hu', v, hv, huv⟩ := C.sheet_hit f hij hu ⟨x, hx, hx, hlt⟩ hs
    exact ⟨_, ⟨v, hv, rfl⟩, by rw [← ha u v huv]; exact hu'.2⟩
  obtain ⟨i, t, hi⟩ := Angle.common_value E A hA hn ht
  obtain ⟨j, k, hj, hk, hjk⟩ := Test.neighbors false i
  obtain ⟨x, hx, hx'⟩ := hi j hj
  obtain ⟨y, hy, hy'⟩ := hi k hk
  exact ⟨j, k, hjk, x, hx, y, hy, hx'.trans hy'.symm⟩

/-- Any metric model of the adjacency quotient over a generic base fails
the circle-like approximation condition. -/
theorem not_circleLike (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : Continuous q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) :
    ¬IsCircleLikeContinuum X := by
  intro hc
  obtain ⟨n, ⟨f⟩⟩ := Tower.test_graph hT h0 Test.graph
  obtain ⟨g, hg, hadj, hsep⟩ := C.sheet_separation f q hq he hc
  obtain ⟨p, hp⟩ := C.sheet_nonempty f (Test.node true 0)
  let a := Angle.cut (g p) ∘ g
  have hcont (i : Fin 8) (x : C.seq.Point) (hx : x ∈ C.sheet f (Test.node false i)) :
      ContinuousAt a x := by
    have h : g x ≠ g p := fun e ↦ Test.across i 0 (hsep _ _ x hx p hp e)
    exact (Angle.continuousAt_cut h).comp hg.continuousAt
  obtain ⟨i, j, hne, x, hx, y, hy, heq⟩ := C.sheet_angle f a
    (fun x y h ↦ congrArg (Angle.cut (g p)) (hadj x y h)) hcont
  exact hne (hsep _ _ x hx y hy (Angle.injective_cut _ heq))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_012

-- Source: TbeOp0250.lean
section _Consolidated_016

/-!
# Self-maps of tree-like continua and indecomposable subcontinua

Roman Mańka, *Results and Problems in Fixed Point Theory for Tree-Like Continua*,
Topology Proceedings 39 (2012), 113–130, Theorem 1.4, states the contrapositive
and identifies it as Bellamy's Conjecture 1. Mańka indicates a modification
of his earlier argument in *Association and fixed points* (1976). We give
a self-contained proof using maximal rooted continua and minimal continua
meeting their images. Only hereditary unicoherence is needed after the
tree-nerve argument.

The catalogue treats a fixed point separately because its indecomposable
continua are nondegenerate. An intersection with the image does not assert
invariance of the subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X]

/-- A fixed-point-free self-map of a hereditarily unicoherent continuum
maps some point of a nondegenerate indecomposable subcontinuum back into it. -/
public theorem hit_or_fixed (hu : IsHereditarilyUnicoherent X) {f : X → X} (hf : Continuous f) :
    (∃ x : X, f x = x) ∨
    ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ IsIndecomposableContinuum ↥W ∧
      (f '' W ∩ W).Nonempty := by
  have : CompactSpace X := hu.1.2.1
  have : ConnectedSpace X := hu.1.2.2.1
  have : T2Space X := hu.1.2.2.2
  have hu' : HereditarilyUnicoherentSpace X := by
    intro A B ha hca hb hcb
    rcases A.eq_empty_or_nonempty with rfl | hA
    · simpa using isPreconnected_empty
    rcases B.eq_empty_or_nonempty with rfl | hB
    · simpa using isPreconnected_empty
    exact hu.2 A B ⟨ha, hA, hca⟩ ⟨hb, hB, hcb⟩
  refine (SubcontinuumMaps.exists_fixed_or_indecomposable hu' hf).imp_right ?_
  rintro ⟨W, hw, hc, hne, hi, hh⟩
  refine ⟨W, hw, hc, ⟨⟨hne.coe_sort, isCompact_iff_compactSpace.mp hw,
    isConnected_iff_connectedSpace.mp hc, inferInstance⟩, ?_⟩, hh⟩
  rintro ⟨_, A, B, ha, hca, hna, hb, hcb, hnb, he⟩
  exact (hi A B ha hca.isPreconnected hb hcb.isPreconnected he).elim hna hnb

/-- TBE-OP-0250, Bellamy's conjecture for tree-like metric continua. -/
public theorem proved : Opit2Ch18To37.BellamyTreeLikeMapHitsIndecomposableSubcontinuum :=
  fun _ _ ht _ hf ↦ hit_or_fixed (hereditary ht) hf

end TopologyByExample.OpenProblems.Solutions.TbeOp0250

end _Consolidated_016

-- Source: TbeOp0172/Example.lean
section _Consolidated_018

/-!
# A homogeneous indecomposable metric continuum that is not circle-like

Take a generic sequence of finite graphs with connected bonding maps, construct
a pointed cofinal tower of finite covers, and identify adjacent threads.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit2Ch18To37

/-- A pointed cofinal tower exists over a generic tower with trivial initial stage. -/
theorem exists_towers :
    ∃ T : Tower, T.Generic ∧ Subsingleton (T.obj 0).V ∧ ∃ C : CoverTower T, C.Cofinal := by
  obtain ⟨T,hT,h0⟩ := Tower.exists_generic
  exact ⟨T,hT,h0,CoverTower.exists_cofinal T⟩

/-- Counterexample to circle-likeness in Lewis's Question 10. -/
theorem disproved : ¬ LewisHomogeneousIndecomposableIsCircleLike := by
  intro h
  obtain ⟨T,hT,h0,C,hc⟩ := exists_towers
  let ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z :=
    C.adj_trans hT
  let X := C.seq.Space ht
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hi := CoverTower.indecomp hT hc ht
  exact C.not_circleLike hT h0 (C.seq.q ht) (C.seq.continuous_q ht)
    (fun _ _ => C.seq.q_eq_iff ht) (h X ⟨hi.1,inferInstance⟩ (C.homogeneous hT h0 hc) hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_018

-- Source: TbeOp0058.lean
section _Consolidated_019

/-!
# Knaster's small-retraction problem for dendroids

Start from a fine finite closed cover of order two with covering interiors.
The components form a compact tree graph. A finite graph retraction respecting
the member of the cover regroups these components into sets with compatible
connected cores. A finite hull inside the dendroid and a constrained extension
onto the hull give a retraction with small fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

/-- Every metric dendroid admits an ε-retraction onto a finite subtree
for every positive ε. -/
theorem knaster : KnasterDendroidEpsilonRetractionOntoSubtree :=
  fun _ _ hX ↦ DendroidTrees.small_retraction hX

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_019

-- Source: TbeOp0508/Products.lean
section _Consolidated_020

/-!
# Finite subsets with the Hausdorff metric

Use tuples with repetitions for compactness. An open cover of order two gives
a Vietoris cover whose members have multiplicity at most `2 ^ (n * 2)`,
since a set with at most `n` points can meet at most `n * 2` members of the
original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

/-- Nonempty finite sets with the metric induced from the Hausdorff metric. -/
abbrev FiniteSets (X : Type) [MetricSpace X] (n : ℕ) :=
  {A : NonemptyCompacts X // (A : Set X).Finite ∧ (A : Set X).ncard ≤ n}

namespace FiniteSets

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {n : ℕ}

/-- Forget both subtype wrappers. -/
abbrev pts (A : FiniteSets X n) : Set X := A.val

/-- Equality is determined by the underlying sets of points. -/
theorem eq_of_pts {A B : FiniteSets X n} (h : pts A = pts B) : A = B :=
  Subtype.ext (NonemptyCompacts.ext h)

/-- The catalogue's symmetric product with its Vietoris topology. -/
noncomputable def homeomorph (X : Type) [MetricSpace X] [CompactSpace X] (n : ℕ) :
    SymmetricProductSpace X n ≃ₜ FiniteSets X n :=
  (vietoris X).subtype fun _ ↦ Iff.rfl

/-- Every finite set of size at most `n` is represented by the range of an `n`-tuple. -/
theorem tuple (A : FiniteSets X n) : ∃ p : Fin n → X, range p = pts A := by
  let : Fintype ↥(pts A) := A.property.1.fintype
  let : Nonempty ↥(pts A) := A.val.nonempty.to_subtype
  have h : Fintype.card ↥(pts A) ≤ Fintype.card (Fin n) := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq, Fintype.card_fin]
    exact A.property.2
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
  refine ⟨fun i ↦ (Function.invFun e i).val, Subset.antisymm
    (range_subset_iff.mpr fun i ↦ (Function.invFun e i).property) ?_⟩
  intro x hx
  exact ⟨e ⟨x, hx⟩, congrArg Subtype.val (Function.leftInverse_invFun e.injective ⟨x, hx⟩)⟩

private def ofTuple (hn : 1 ≤ n) (p : Fin n → X) : FiniteSets X n :=
  ⟨⟨⟨range p, (finite_range p).isCompact⟩, ⟨_, mem_range_self (⟨0, hn⟩ : Fin n)⟩⟩,
    finite_range p, by
      change (range p).ncard ≤ n
      rw [← image_univ]
      exact (ncard_image_le (f := p)).trans_eq ((ncard_univ _).trans (Nat.card_fin n))⟩

/-- A positive symmetric product of a nonempty space is nonempty. -/
theorem inhabited [Nonempty X] (hn : 1 ≤ n) : Nonempty (FiniteSets X n) :=
  ⟨ofTuple hn (fun _ ↦ Classical.arbitrary X)⟩

/-- Compactness follows by continuously mapping the compact space of tuples onto
the symmetric product. -/
theorem compact [CompactSpace X] (hn : 1 ≤ n) : CompactSpace (FiniteSets X n) := by
  have hc : Continuous (ofTuple (X := X) hn) := by
    apply continuous_induced_rng.mpr
    apply continuous_induced_rng.mpr
    exact TopologicalSpace.vietoris.continuous_range_of_finite
  have hs : Function.Surjective (ofTuple (X := X) hn) := by
    intro A
    obtain ⟨p, hp⟩ := tuple A
    exact ⟨p, eq_of_pts hp⟩
  exact ⟨hs.range_eq ▸ isCompact_range hc⟩

/-- Direct image of a finite subset under a continuous map. -/
def push (f : X → Y) (hf : Continuous f) (A : FiniteSets X n) : FiniteSets Y n :=
  ⟨A.val.map f hf, A.property.1.image _, (ncard_image_le A.property.1).trans A.property.2⟩

/-- Continuity of direct image. -/
theorem continuous_push {f : X → Y} (hf : Continuous f) :
    Continuous (push (n := n) f hf) :=
  (hf.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

/-- The homotopy induced on finite sets by a homotopy of points. -/
def lift (H : I × X → X) (hc : Continuous H) (p : I × FiniteSets X n) : FiniteSets X n :=
  push (fun x ↦ H (p.1, x)) (hc.comp (continuous_const.prodMk continuous_id)) p.2

/-- Continuity of an induced homotopy, including the time parameter. -/
theorem continuous_lift {H : I × X → X} (hc : Continuous H) :
    Continuous (lift (n := n) H hc) := by
  have h : Continuous (fun p : I × FiniteSets X n ↦ p.2.val) :=
    continuous_snd.subtypeVal
  exact (h.nonemptyCompacts_map' (g := fun p x ↦ H (p.1, x))
    (hc.comp (continuous_fst.fst.prodMk continuous_snd))).subtype_mk _

/-- The Vietoris neighborhood given by a family of subsets. -/
def basic {ι : Type} (V : ι → Set X) : Set (FiniteSets X n) :=
  {A | pts A ⊆ ⋃ i, V i} ∩ ⋂ i, {A | (pts A ∩ V i).Nonempty}

/-- A finite family of open sets gives an open Vietoris neighborhood. -/
theorem isOpen_basic {ι : Type} [Finite ι] {V : ι → Set X} (ho : ∀ i, IsOpen (V i)) :
    IsOpen (basic (n := n) V) :=
  ((NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_iUnion ho)).preimage
    continuous_subtypeVal).inter (isOpen_iInter_of_finite fun i ↦
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (ho i)).preimage continuous_subtypeVal)

private theorem close {ι : Type} {V : ι → Set X} {η : ℝ}
    (hd : ∀ i, ∀ x ∈ V i, ∀ y ∈ V i, dist x y ≤ η)
    {A B : FiniteSets X n} (ha : A ∈ basic V) (hb : B ∈ basic V) :
    ∀ x ∈ pts A, ∃ y ∈ pts B, dist x y ≤ η := by
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha.1 hx)
  obtain ⟨y, hy, hy'⟩ := mem_iInter.mp hb.2 i
  exact ⟨y, hy, hd i _ hi _ hy'⟩

private theorem fine_of_orderTwo {η : ℝ} (hη : 0 < η) {ι : Type} [Finite ι]
    (V : ι → Set X) (ho : ∀ i, IsOpen (V i)) (hc : ∀ x, ∃ i, x ∈ V i)
    (hd : ∀ i, ∀ x ∈ V i, ∀ y ∈ V i, dist x y ≤ η) (ht : DendroidTrees.OrderTwo V) :
    ∃ (J : Type) (_ : Finite J) (U : J → Set (FiniteSets X n)),
      (∀ j, IsOpen (U j)) ∧ (∀ A, ∃ j, A ∈ U j) ∧
      (∀ j, ∀ A ∈ U j, ∀ B ∈ U j, dist A B ≤ η) ∧
      ∀ s : Finset J, ∀ A, (∀ j ∈ s, A ∈ U j) → s.card ≤ 2 ^ (n * 2) := by
  classical
  let : Fintype ι := Fintype.ofFinite _
  let U (s : Finset ι) := basic (n := n) fun i : s ↦ V i.val
  refine ⟨Finset ι, inferInstance, U, fun _ ↦ isOpen_basic fun _ ↦ ho _, ?_, ?_, ?_⟩
  · intro A
    let s := Finset.univ.filter fun i ↦ (pts A ∩ V i).Nonempty
    refine ⟨s, ?_, mem_iInter.mpr fun i ↦ (Finset.mem_filter.mp i.property).2⟩
    intro x hx
    obtain ⟨i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, x, hx, hi⟩⟩, hi⟩
  · intro s A ha B hb
    exact hausdorffDist_le_of_mem_dist hη.le
      (close (fun i : s ↦ hd i.val) ha hb) (close (fun i : s ↦ hd i.val) hb ha)
  · intro s A hs
    obtain ⟨p, hp⟩ := tuple A
    let F (k : Fin n) := Finset.univ.filter fun i ↦ p k ∈ V i
    have htwo (k : Fin n) : (F k).card ≤ 2 := by
      by_contra! h
      obtain ⟨a, ha, b, hb, c, hc, hab, hac, hbc⟩ := Finset.two_lt_card.mp h
      exact hbc (ht _ _ _ _ (Finset.mem_filter.mp ha).2 (Finset.mem_filter.mp hb).2
        (Finset.mem_filter.mp hc).2 hab hac)
    let t := Finset.univ.biUnion F
    have ht : t.card ≤ n * 2 := by
      calc
        t.card ≤ ∑ k, (F k).card := Finset.card_biUnion_le
        _ ≤ ∑ _k : Fin n, 2 := Finset.sum_le_sum fun _ _ ↦ htwo _
        _ = n * 2 := by simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin,
            Nat.nsmul_eq_mul]
    have hsub : s ⊆ t.powerset := by
      intro J hJ
      apply Finset.mem_powerset.mpr
      intro i hi
      obtain ⟨x, hx, hv⟩ := mem_iInter.mp (hs J hJ).2 (⟨i, hi⟩ : J)
      obtain ⟨k, rfl⟩ := (hp.symm ▸ hx : x ∈ range p)
      exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, hv⟩⟩
    exact (Finset.card_le_card hsub).trans
      ((Finset.card_powerset _).le.trans (Nat.pow_le_pow_right (by decide) ht))

/-- On a subspace of a dendroid the symmetric product admits arbitrarily fine
covers with a uniform bound on multiplicity. -/
theorem fine (hX : IsDendroid X) (T : Set X) (n : ℕ) :
    Fine (FiniteSets T n) (2 ^ (n * 2)) := by
  intro η hη
  obtain ⟨ι, _, F, _, hcov, hd, ht⟩ := DendroidTrees.fine_orderTwo hX hη
  refine fine_of_orderTwo hη (fun i ↦ Subtype.val ⁻¹' interior (F i))
    (fun _ ↦ isOpen_interior.preimage continuous_subtypeVal) (fun x ↦ hcov x.val)
    (fun i x hx y hy ↦ (hd i _ (interior_subset hx) _ (interior_subset hy)).le) ?_
  exact fun x i j k hi hj hk ↦ ht x.val i j k (interior_subset hi)
    (interior_subset hj) (interior_subset hk)

end FiniteSets

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_020

-- Source: TbeOp0718/Prescribed.lean
section _Consolidated_021

/-!
# Covers of dendroids with prescribed points in the connected cores

This adapts the component graph argument of TBE-OP-0058, in particular its
OrderTwo and Components modules. We keep the path information in the
construction so that the finite graph retraction can fix every vertex on
the paths from the root to a prescribed finite collection of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.DendroidTrees

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X ι : Type} [MetricSpace X] {F : ι → Set X}

private theorem piece_order (h : OrderTwo F) (x : X) (v w u : Vertices F)
    (hv : x ∈ piece F v) (hw : x ∈ piece F w) (hu : x ∈ piece F u)
    (hn : v ≠ w) (hn' : v ≠ u) : w = u := by
  obtain ⟨⟨i, a, ha⟩, hv', ea⟩ := hv
  obtain ⟨⟨j, b, hb⟩, hw', eb⟩ := hw
  obtain ⟨⟨k, c, hc⟩, hu', ec⟩ := hu
  change a = x at ea
  change b = x at eb
  change c = x at ec
  subst a b c
  change ConnectedComponents.mk _ = v at hv'
  change ConnectedComponents.mk _ = w at hw'
  change ConnectedComponents.mk _ = u at hu'
  have hij : i ≠ j := by rintro rfl; exact hn (hv'.symm.trans hw')
  have hik : i ≠ k := by rintro rfl; exact hn' (hv'.symm.trans hu')
  obtain rfl := h x i j k ha hb hc hij hik
  exact hw'.symm.trans hu'

private theorem finite_path_cover (hcov : ∀ x, ∃ i, x ∈ interior (F i))
    (p : I → X) (hp : Continuous p) :
    ∃ A : Set (Vertices F), A.Finite ∧ range p ⊆ ⋃ v ∈ A, piece F v := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have h (t : I) : ∃ (U : Set I) (v : Vertices F),
      IsOpen U ∧ t ∈ U ∧ ∀ s ∈ U, p s ∈ piece F v := by
    obtain ⟨i, hi⟩ := hcov (p t)
    obtain ⟨U, ⟨hu, ht, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis t).mem_iff.mp
      ((isOpen_interior.preimage hp).mem_nhds hi)
    let q : U → Pieces F := fun u ↦ ⟨i, p u, interior_subset (hs u.property)⟩
    have hq : Continuous q :=
      continuous_sigmaMk.comp ((hp.comp continuous_subtypeVal).subtype_mk _)
    let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
    let a : U := ⟨t, ht⟩
    refine ⟨U, ConnectedComponents.mk (q a), hu, ht, ?_⟩
    intro s hsu
    let b : U := ⟨s, hsu⟩
    refine ⟨q b, ?_, rfl⟩
    apply ConnectedComponents.coe_eq_coe'.mpr
    exact (isConnected_range hq).subset_connectedComponent (mem_range_self a) (mem_range_self b)
  choose U v hu ht hs using h
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
  refine ⟨v '' s, s.finite_toSet.image _, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨u, hu', htu⟩ := mem_iUnion₂.mp (hsub (mem_univ t))
  exact mem_iUnion₂.mpr ⟨v u, ⟨u, hu', rfl⟩, hs u t htu⟩

variable [CompactSpace X] [Finite ι]

/-- The contact graph of the components of a closed cover with no triple
intersections, whose interiors cover the dendroid, has the required geometry. -/
private theorem graph_of_orderTwo (hX : IsDendroid X) (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ interior (F i)) (h : OrderTwo F) :
    ∃ G : RootedGraph (Vertices F), G.adj = touch F ∧ G.Paths ∧ Nonempty G.Geometry := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  let : SecondCountableTopology (Vertices F) :=
    secondCountable_of_compact_surjection ConnectedComponents.continuous_coe
      ConnectedComponents.surjective_coe
  have hclosed : IsClosed {p : Vertices F × X | p.2 ∈ piece F p.1} := by
    let q : Pieces F → Vertices F × X := fun a ↦ (ConnectedComponents.mk a, point F a)
    have hq : Continuous q := ConnectedComponents.continuous_coe.prodMk (continuous_point F)
    have he : {p : Vertices F × X | p.2 ∈ piece F p.1} = range q := by
      ext ⟨v, x⟩
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨a, Prod.ext ha hx⟩
      · rintro ⟨a, e⟩
        exact ⟨a, congrArg Prod.fst e, congrArg Prod.snd e⟩
    rw [he]
    exact (isCompact_range hq).isClosed
  let d : Family X (Vertices F) :=
    ⟨piece F, hclosed, connected_piece F, piece_order h, finite_path_cover hcov⟩
  obtain ⟨x, _, _⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨i, hi⟩ := hcov x
  let o : Vertices F := ConnectedComponents.mk (α := Pieces F) ⟨i, x, interior_subset hi⟩
  exact ⟨d.graph o, rfl, d.paths hX o, ⟨(d.paths hX o).geometry (d.cuts hX o) (d.no_ray hX o)⟩⟩

omit [Finite ι] in
/-- Fixing all ancestors of finitely many chosen vertices preserves them in
the image of a color-preserving retraction. -/
private theorem selected_retraction {V : Type} [TopologicalSpace V] [CompactSpace V]
    [TotallySeparatedSpace V] [ZeroDimensionalSpace V] {G : RootedGraph V}
    (t : G.Paths) (g : G.Geometry) {c : V → ι} (hc : IsLocallyConstant c)
    {A : Set V} (ha : A.Finite) :
    ∃ f, G.Good c ({G.root} ∪ ⋃ v ∈ A, {w | G.ancestor w v}) univ f ∧
      (∀ x, f (f x) = f x) ∧ A ⊆ range f := by
  let S := {G.root} ∪ ⋃ v ∈ A, {w | G.ancestor w v}
  have hs : S.Finite := (finite_singleton _).union (ha.biUnion fun v _ ↦ t.finite v)
  have hd : G.Down S := by
    rintro x y (hx | hx) hy
    · have he : x = G.root := hx
      subst x
      exact .inl (G.minimal y hy)
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp hx
    exact .inr (mem_iUnion₂.mpr ⟨v, hv, t.trans y x v hy hxv⟩)
  obtain ⟨f, hf, he⟩ := RootedGraph.exists_retraction g hc hs hd (.inl rfl)
  exact ⟨f, hf, he, fun v hv ↦ ⟨v, hf.fixes (.inr (mem_iUnion₂.mpr ⟨v, hv, t.refl v⟩))⟩⟩

/-- The union of the cores of a fine finite closed cover can be required to
contain any given finite subset of the dendroid. -/
theorem prescribed_cores (hX : IsDendroid X) {A : Set X} (ha : A.Finite)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (κ : Type) (_ : Finite κ) (P D : κ → Set X), CoreCover P D δ ∧ A ⊆ ⋃ i, D i := by
  obtain ⟨η, hη, E, hE, hi, hmesh, ho⟩ := fine_orderTwo hX hδ
  have hcov (x : X) : ∃ i, x ∈ E i := by
    obtain ⟨i, hi'⟩ := hi x
    exact ⟨i, interior_subset hi'⟩
  let : ∀ i, CompactSpace ↥(E i) := fun i ↦ isCompact_iff_compactSpace.mp (hE i).isCompact
  obtain ⟨c, hc, hcolor⟩ := exists_colors E
  obtain ⟨G, hg, t, ⟨g⟩⟩ := graph_of_orderTwo hX hE hi ho
  choose j hj using hcov
  let a (x : X) : Pieces E := ⟨j x, x, hj x⟩
  let q : Pieces E → Vertices E := ConnectedComponents.mk
  obtain ⟨f, hf, he, hfix⟩ := selected_retraction t g hc (ha.image (q ∘ a))
  let κ := range f
  let : Finite κ := hf.lc.range_finite
  let P (i : κ) := point E '' {a : Pieces E | f (q a) = i.val}
  let D (i : κ) := piece E i.val
  have hsub (i : κ) : P i ⊆ E (c i.val) := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← show f (q a) = i.val from ha, hf.color _ (mem_univ _), hcolor a]
    exact a.2.property
  refine ⟨κ, inferInstance, P, D, ?_, ?_⟩
  swap
  · intro x hx
    exact mem_iUnion.mpr ⟨⟨q (a x), hfix (mem_image_of_mem _ hx)⟩, a x, rfl, rfl⟩
  refine ⟨?_, ?_, ?_, fun i ↦ compact_piece E hE i.val,
    fun i ↦ connected_piece E i.val, ?_, ?_⟩
  · intro i
    have hp : IsClosed {a : Pieces E | f (q a) = i.val} :=
      (hf.lc.comp_continuous ConnectedComponents.continuous_coe).isClosed_fiber _
    exact (hp.isCompact.image (continuous_point E)).isClosed
  · intro x
    let a : Pieces E := ⟨j x, x, hj x⟩
    exact ⟨⟨f (q a), mem_range_self _⟩, a, rfl, rfl⟩
  · exact fun i x hx y hy ↦ hmesh _ x (hsub i hx) y (hsub i hy)
  · rintro ⟨_, v, rfl⟩ _ ⟨a, ha, rfl⟩
    refine ⟨a, ?_, rfl⟩
    change f (q a) = f v
    rw [show q a = f v from ha, he]
  · rintro i j ⟨x, ⟨a, ha, ea⟩, b, hb, eb⟩
    have e : touch E (q a) (q b) := ⟨x, ⟨a, rfl, ea⟩, b, rfl, eb⟩
    have h := hf.edge (q a) (mem_univ _) (q b) (mem_univ _)
    rw [hg, show f (q a) = i.val from ha, show f (q b) = j.val from hb] at h
    exact h e

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_021
