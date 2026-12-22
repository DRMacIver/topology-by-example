/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.NumberTheory.Real.Irrational
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Baire.BaireMeasurable
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import TopologyByExample.Spaces.NonseparableRigidCW
import all TopologyByExample.Spaces.RigidCW
import TopologyByExample.Spaces.RigidCWComponent
import TopologyByExample.Spaces.StarMetrization
import all TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.ArcConnectedness
import all TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CWSubmetrizable
import TopologyByExample.Theorems.CWSums
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.TinyBundle064
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle016
public import TopologyByExample.Theorems.SparseTwin001

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer008`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CWCounting.lean
section _Consolidated_001

/-!
# Countability and metrizability of CW complexes

A locally compact CW complex splits as a topological sum of Polish
components. A σ-compact CW complex is a union of countably many
second-countable spaces, so all its subspaces are separable.

The lexicographic plane supplies a complementary example. It is a sum
of uncountably many lines, so a countable set misses an entire line.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CWCounting

open FrontierMined CWComplexes

variable {X : Type} [TopologicalSpace X] [h : CWComplexSpace X]

private theorem metrizable [WeaklyLocallyCompactSpace X] : MetrizableSpace X := by
  have := h.t2
  have := cw_locallyConnected (X := X)
  let f := fun x : X ↦ (x : ConnectedComponents X)
  have hf (i : ConnectedComponents X) : IsClopen {x | f x = i} := by
    obtain ⟨x,rfl⟩ := ConnectedComponents.surjective_coe i
    change IsClopen (f ⁻¹' {f x})
    rw [show f ⁻¹' {f x} = connectedComponent x from connectedComponents_preimage_singleton]
    exact isClopen_connectedComponent
  have (i : ConnectedComponents X) : IsCompletelyMetrizableSpace {x // f x = i} := by
    obtain ⟨x,rfl⟩ := ConnectedComponents.surjective_coe i
    change IsCompletelyMetrizableSpace ↥(f ⁻¹' {f x})
    rw [show f ⁻¹' {f x} = connectedComponent x from connectedComponents_preimage_singleton]
    have := CWComplexSpace.of_isClopen (isClopen_connectedComponent (x := x))
    have := isConnected_iff_connectedSpace.mp (isConnected_connectedComponent (x := x))
    have := (isClopen_connectedComponent (x := x)).isClosed.locallyCompactSpace
    exact cw_connected_locallyCompact_polish.1
  let e := (Equiv.sigmaFiberEquiv f).toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr (fun _ ↦ continuous_subtypeVal))
    (isOpenMap_sigma.mpr (fun i ↦ (hf i).isOpen.isOpenMap_subtypeVal))
  exact e.symm.isEmbedding.metrizableSpace

private theorem hereditary [SigmaCompactSpace X] : HereditarilySeparableSpace X := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  constructor
  intro S
  apply isSeparable_univ_iff.mp
  let K (n : ℕ) := (Subtype.val : S → X) ⁻¹' compactCovering X n
  have he : (univ : Set S) = ⋃ n, K n := by
    simp only [← preimage_iUnion, iUnion_compactCovering, preimage_univ, K]
  rw [he]
  apply isSeparable_iUnion.mpr
  intro n
  have := cw_isCompact_secondCountable (isCompact_compactCovering X n)
  let g : K n → compactCovering X n := fun x ↦ ⟨x.val.val,x.property⟩
  have hc : Continuous g := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  have hi : IsEmbedding (fun x : K n ↦ (x.val.val : X)) :=
    (IsEmbedding.subtypeVal (p := (· ∈ S))).comp IsEmbedding.subtypeVal
  have hg : IsEmbedding g := IsEmbedding.of_comp hc continuous_subtypeVal hi
  have := hg.secondCountableTopology
  exact IsSeparable.of_subtype _

/-- TBE-OP-7093. First-countable CW complexes are metrizable. -/
public theorem op7093 : ¬Curated100Frontier7093 := by
  rintro ⟨Y,t,hy,hf,hn⟩
  have := cw_firstCountable_locallyCompact (X := Y)
  exact hn metrizable

/-- TBE-OP-7989. Locally compact CW complexes admit a σ-locally finite base. -/
public theorem op7989 : ¬Curated100Frontier7989 := by
  rintro ⟨Y,t,hy,⟨-,hl⟩,hn⟩
  have := metrizable (X := Y)
  exact hn sigmaLocallyFiniteBase_of_metrizableSpace

/-- TBE-OP-8084. σ-compact CW complexes are hereditarily separable. -/
public theorem op8084 : ¬Curated100Frontier8084 := by
  rintro ⟨Y,t,hy,⟨hs,-⟩,hn⟩
  exact hn hereditary

/-- TBE-OP-8162. Orderable CW complexes are metrizable. -/
public theorem op8162 : ¬Curated100Frontier8162 := by
  rintro ⟨Y,t,hy,ho,hn⟩
  have := cw_perfectlyNormal (X := Y)
  have := firstCountable_of_linearlyOrderable_perfectlyNormal ho
  have := cw_firstCountable_locallyCompact (X := Y)
  exact hn metrizable

/-- TBE-OP-9765. Failure of CDH implies separability, hence hereditary separability. -/
public theorem op9765 : ¬Curated100Frontier9765 := by
  rintro ⟨Y,t,hy,hc,hn⟩
  have : SeparableSpace Y := by
    by_contra h
    exact hc ⟨fun S _ hs hd _ _ ↦ (h ⟨S,hs,hd⟩).elim⟩
  have := cw_separable_sigmaCompact (X := Y)
  exact hn hereditary


open Prod.Lex

private abbrev Plane := ℝ ×ₗ ℝ
private instance : TopologicalSpace Plane := Preorder.topology Plane
private instance : OrderTopology Plane := ⟨rfl⟩

private def fibre (x t : ℝ) : Plane := toLex (x,t)

private theorem fibre_open (x : ℝ) : IsOpenEmbedding (fibre x) := by
  have mono : StrictMono (fibre x) := fun _ _ h ↦ toLex_lt_toLex.mpr (.inr ⟨rfl,h⟩)
  have between (a b : ℝ) : Icc (fibre x a) (fibre x b) ⊆ range (fibre x) := by
    intro z hz
    obtain ⟨⟨y,t⟩,rfl⟩ := toLex.surjective z
    have h : y = x := le_antisymm (monotone_fst _ _ hz.2) (monotone_fst _ _ hz.1)
    subst y
    exact ⟨t,rfl⟩
  have hc : OrdConnected (range (fibre x)) := by
    constructor
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact between a b
  refine ⟨mono.isEmbedding_of_ordConnected hc,isOpen_iff_forall_mem_open.mpr ?_⟩
  rintro _ ⟨t,rfl⟩
  obtain ⟨a,ha⟩ := exists_lt t
  obtain ⟨b,hb⟩ := exists_gt t
  exact ⟨_,Ioo_subset_Icc_self.trans (between a b),isOpen_Ioo,mono ha,mono hb⟩

private theorem plane_homeo : Nonempty ((Σ _ : ℝ, ℝ) ≃ₜ Plane) := by
  let e : (Σ _ : ℝ, ℝ) ≃ Plane :=
    { toFun := fun p ↦ fibre p.1 p.2
      invFun := fun z ↦ ⟨(ofLex z).1,(ofLex z).2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  let h := e.toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr fun i ↦ (fibre_open i).continuous)
    (isOpenMap_sigma.mpr fun i ↦ (fibre_open i).isOpenMap)
  exact ⟨h⟩

private instance plane_cw : CWComplexSpace Plane := by
  obtain ⟨h⟩ := plane_homeo
  exact (Homeomorph.cwComplexSpace_iff h).mp
    (sigma_cwComplexSpace fun _ ↦ CWManifolds.realLine_cwComplexSpace)

private theorem no_dispersion : ¬HasCountableDispersionSet Plane := by
  rintro ⟨S,hs,hd⟩
  obtain ⟨x,hx⟩ : ∃ x : ℝ, x ∉ (fun z : Plane ↦ (ofLex z).1) '' S := by
    by_contra! h
    exact (not_countable_iff.mpr (inferInstance : Uncountable ℝ)) (countable_univ_iff.mp
      ((hs.image (fun z ↦ (ofLex z).1)).mono fun x _ ↦ h x))
  have sub : range (fibre x) ⊆ Sᶜ := by
    rintro _ ⟨t,rfl⟩ ht
    exact hx ⟨_,ht,rfl⟩
  have ht := hd _ sub (isPreconnected_range (fibre_open x).continuous)
  exact zero_ne_one ((fibre_open x).injective (ht (mem_range_self 0) (mem_range_self 1)))

private instance : IsCompletelyMetrizableSpace Plane := by
  obtain ⟨h⟩ := plane_homeo
  exact h.symm.isClosedEmbedding.IsCompletelyMetrizableSpace

/-- TBE-OP-9541. The lexicographic plane is perfectly normal. -/
public theorem op9541 : Curated100Frontier9541 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,cw_perfectlyNormal,no_dispersion⟩

/-- TBE-OP-10136. The lexicographic plane admits a metric. -/
public theorem op10136 : Curated100Frontier10136 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,inferInstance,no_dispersion⟩

/-- TBE-OP-10428. The lexicographic plane admits a complete metric. -/
public theorem op10428 : Curated100Frontier10428 :=
  ⟨Plane,inferInstance,inferInstance,⟨inferInstance,inferInstance⟩,no_dispersion⟩

/-- TBE-OP-10639. The lexicographic plane is submetrizable. -/
public theorem op10639 : Curated100Frontier10639 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,cw_submetrizable,no_dispersion⟩

/-- TBE-OP-10982. The lexicographic plane is a sum of uncountably many lines. -/
public theorem op10982 : Curated100Frontier10982 :=
  ⟨Plane,inferInstance,plane_cw,⟨inferInstance,inferInstance⟩,no_dispersion⟩

private theorem dispersion_of_separable {Y : Type} [TopologicalSpace Y]
    [LinearOrder Y] [OrderTopology Y] [SeparableSpace Y] : HasCountableDispersionSet Y := by
  obtain ⟨S,hs,hd⟩ := exists_countable_dense Y
  refine ⟨S,hs,?_⟩
  intro T ht hc
  have aux (x y : Y) (hx : x ∈ T) (hy : y ∈ T) (hxy : x < y) : False := by
    have cov : T ⊆ Iio y ∪ Ioi x := by
      intro z _
      rcases lt_or_ge z y with h|h
      · exact Or.inl h
      exact Or.inr (hxy.trans_le h)
    obtain ⟨z,_,hzy,hxz⟩ := hc _ _ isOpen_Iio isOpen_Ioi cov ⟨x,hx,hxy⟩ ⟨y,hy,hxy⟩
    obtain ⟨w,hw,hws⟩ := hd.inter_open_nonempty (Ioo x y) isOpen_Ioo ⟨z,hxz,hzy⟩
    exact ht (hc.Icc_subset hx hy (Ioo_subset_Icc_self hw)) hws
  intro x hx y hy
  exact le_antisymm (not_lt.mp (aux y x hy hx)) (not_lt.mp (aux x y hx hy))

/-- TBE-OP-9766. In a linearly ordered non-CDH space a countable dense set disperses. -/
public theorem op9766 : ¬Curated100Frontier9766 := by
  rintro ⟨Y,t,⟨o,ho⟩,hc,hn⟩
  have : SeparableSpace Y := by
    by_contra h
    exact hc ⟨fun S _ hs hd _ _ ↦ (h ⟨S,hs,hd⟩).elim⟩
  exact hn dispersion_of_separable

/-- TBE-OP-9922. Every separable ordered space has a countable dispersion set. -/
public theorem op9922 : ¬Curated100Frontier9922 := by
  rintro ⟨Y,t,⟨o,ho⟩,hs,hn⟩
  exact hn dispersion_of_separable

/-- TBE-OP-10574. Every contractible ordered space has a countable dispersion set. -/
public theorem op10574 : ¬Curated100Frontier10574 := by
  rintro ⟨Y,t,hc,⟨o,ho⟩,hn⟩
  have := separableSpace_of_contractibleSpace_orderTopology (X := Y)
  exact hn dispersion_of_separable

end TopologyByExample.OpenProblems.Solutions.CWCounting

end _Consolidated_001

-- Source: FoldedLines.lean
section _Consolidated_002

/-!
# Arc-connected spaces with a countable dispersion set

Start with a family of real lines parametrized by a totally disconnected
space B. At each rational coordinate identify all labels. At irrational
coordinates identify t with −t on the same line. Use the quotient topology.

The negative half of one line and positive half of another then give a
continuous injection of the real line. Any two points lie on such a line.
Deleting the rational points leaves a totally disconnected space because
the absolute coordinate is continuous and each irrational fiber is a copy
of B. Those copies are closed, so we can prescribe large closed discrete
subspaces or a copy of βℕ.

Conversely, in a nontrivial arc-connected space any dispersion set is
dense. Indeed every nonempty open set contains a nonconstant initial
segment of an arc.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.FoldedLines

open FrontierMined

noncomputable section

private inductive X (B : Type)
  | rat (r : ℝ) (hr : ¬Irrational r)
  | other (r : ℝ) (hr : Irrational r) (hp : 0 < r) (b : B)

variable {B : Type}

open X

private theorem irr_abs {r : ℝ} (h : Irrational r) : Irrational |r| := by
  rcases le_total 0 r with he | he
  · rwa [abs_of_nonneg he]
  · rw [abs_of_nonpos he]
    exact h.neg

private def q (p : ℝ × B) : X B := by
  classical
  exact if h : Irrational p.1 then other |p.1| (irr_abs h) (abs_pos.mpr h.ne_zero) p.2
    else rat p.1 h

private theorem q_irr {r : ℝ} (hr : Irrational r) (b : B) :
    q (r, b) = other |r| (irr_abs hr) (abs_pos.mpr hr.ne_zero) b := by
  simp only [q, hr, ↓reduceDIte]

private theorem q_rat {r : ℝ} (hr : ¬Irrational r) (b : B) :
    q (r, b) = rat r hr := by
  simp only [q, hr, ↓reduceDIte]

private def height : X B → ℝ
  | rat r _ => |r|
  | other r _ _ _ => r

private theorem height_q (p : ℝ × B) : height (q p) = |p.1| := by
  unfold q
  split <;> rfl

variable [TopologicalSpace B]

private instance : TopologicalSpace (X B) := coinduced q inferInstance

private theorem cont_q : Continuous (q (B := B)) := continuous_coinduced_rng

private theorem cont_height : Continuous (height (B := B)) := by
  apply continuous_coinduced_dom.mpr
  simpa only [Function.comp_def, height_q] using
    (continuous_fst : Continuous (Prod.fst : ℝ × B → ℝ)).abs

private def line (b c : B) (r : ℝ) : X B := if r ≤ 0 then q (r, b) else q (r, c)

private theorem cont_line (b c : B) : Continuous (line b c) := by
  have hc (a : B) : Continuous (fun t : ℝ ↦ q (t, a)) :=
    cont_q.comp (continuous_id.prodMk continuous_const)
  exact (hc b).if_le (hc c) continuous_id continuous_const fun r h ↦ by
    change r = 0 at h
    subst r
    have hn : ¬Irrational 0 := fun h ↦ h.ne_zero rfl
    rw [q_rat hn, q_rat hn]

omit [TopologicalSpace B] in
private theorem line_inj {b c : B} (hbc : b ≠ c) : Function.Injective (line b c) := by
  intro r s he
  have ha : |r| = |s| := by
    have h := congrArg height he
    unfold line at h
    split at h <;> split at h <;> simpa only [height_q] using h
  rcases abs_eq_abs.mp ha with h | h
  · exact h
  subst r
  by_cases hs : Irrational s
  · unfold line at he
    rcases hs.ne_zero.lt_or_gt with h | h
    · rw [ite_eq_right (by linarith), ite_eq_left h.le, q_irr hs.neg, q_irr hs] at he
      exact (hbc (other.inj he).2.symm).elim
    · rw [ite_eq_left (by linarith), ite_eq_right h.not_ge, q_irr hs.neg, q_irr hs] at he
      exact (hbc (other.inj he).2).elim
  · have hn : ¬Irrational (-s) := fun h ↦ hs h.of_neg
    unfold line at he
    split at he <;> split at he <;> rw [q_rat hn, q_rat hs] at he <;> exact rat.inj he

omit [TopologicalSpace B] in
private theorem through [Nontrivial B] (x y : X B) :
    ∃ b c : B, b ≠ c ∧ x ∈ range (line b c) ∧ y ∈ range (line b c) := by
  classical
  let label : X B → B
    | rat _ _ => Classical.arbitrary B
    | other _ _ _ b => b
  have on_line (b c : B) (z : X B) (h : label z = b ∨ label z = c) :
      z ∈ range (line b c) := by
    cases z with
    | rat r hr =>
      refine ⟨r, ?_⟩
      unfold line
      split <;> exact q_rat hr _
    | other r hr hp a =>
      change a = b ∨ a = c at h
      rcases h with rfl | rfl
      · refine ⟨-r, ?_⟩
        unfold line
        rw [ite_eq_left (by linarith), q_irr hr.neg]
        simp only [abs_neg, abs_of_pos hp]
      · refine ⟨r, ?_⟩
        unfold line
        rw [ite_eq_right hp.not_ge, q_irr hr]
        simp only [abs_of_pos hp]
  by_cases h : label x = label y
  · obtain ⟨c, hc⟩ := exists_ne (label x)
    exact ⟨label x, c, hc.symm, on_line _ _ x (.inl rfl), on_line _ _ y (.inl h.symm)⟩
  exact ⟨label x, label y, h, on_line _ _ x (.inl rfl), on_line _ _ y (.inr rfl)⟩

private instance [Nontrivial B] : InjectivelyPathConnectedSpace (X B) where
  exists_injective_path x y h := by
    obtain ⟨b, c, hbc, ⟨r, rfl⟩, ⟨s, rfl⟩⟩ := through x y
    have hrs : s - r ≠ 0 := sub_ne_zero.mpr fun he ↦ h (congrArg _ he.symm)
    let p : Path (line b c r) (line b c s) := {
      toFun t := line b c (r + t.val * (s - r))
      continuous_toFun := (cont_line b c).comp (by fun_prop)
      source' := by simp only [Icc.coe_zero, zero_mul, add_zero]
      target' := by simp only [Icc.coe_one, one_mul, add_sub_cancel] }
    exact ⟨p, fun _ _ e ↦ Subtype.ext (mul_right_cancel₀ hrs
      (add_left_cancel (line_inj hbc e)))⟩

private theorem fiber {r : ℝ} (hr : Irrational r) (hp : 0 < r) :
    IsClosedEmbedding (other r hr hp : B → X B) := by
  rw [IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap]
  refine ⟨?_, fun _ _ he ↦ (other.inj he).2, ?_⟩
  · have he : (other r hr hp : B → X B) = fun b ↦ q (r, b) := by
      ext b
      rw [q_irr hr]
      simp only [abs_of_pos hp]
    rw [he]
    exact cont_q.comp (continuous_const.prodMk continuous_id)
  · intro S hs
    apply isClosed_coinduced.mpr
    have he : q ⁻¹' (other r hr hp '' S) = {p : ℝ × B | |p.1| = r} ∩ Prod.snd ⁻¹' S := by
      ext ⟨t, b⟩
      by_cases ht : Irrational t
      · simp only [mem_preimage, q_irr ht, mem_image, other.injEq, eq_comm, and_comm, ↓existsAndEq,
          true_and, mem_inter_iff, mem_ofPred_eq]
      · have hn : |t| ≠ r := by
          intro e
          rw [← e] at hr
          rcases le_total 0 t with h | h
          · exact ht (by rwa [abs_of_nonneg h] at hr)
          · rw [abs_of_nonpos h] at hr
            exact ht hr.of_neg
        simp only [mem_preimage, q_rat ht, mem_image, reduceCtorEq, and_false, exists_false,
            mem_inter_iff, mem_ofPred_eq, hn, false_and]
    rw [he]
    exact (isClosed_eq continuous_fst.abs continuous_const).inter (hs.preimage continuous_snd)

private instance [TotallyDisconnectedSpace B] : HasCountableDispersionSet (X B) where
  exists_set := by
    let ratMap (a : ℚ) : X B := rat a (fun h ↦ h.ne_rat a rfl)
    refine ⟨range ratMap, countable_range _, ?_⟩
    intro S hS hs
    have hirr (x : X B) (hx : x ∈ S) : Irrational (height x) := by
      cases x with
      | rat r hr =>
        obtain ⟨a, ha⟩ := not_not.mp (show ¬¬r ∈ range (Rat.cast : ℚ → ℝ) from hr)
        subst r
        exact (hS hx ⟨a, rfl⟩).elim
      | other _ hr _ _ => exact hr
    have hd := hs.image height cont_height.continuousOn
    have hle (x y : X B) (hx : x ∈ S) (hy : y ∈ S) : height y ≤ height x := by
      by_contra! h
      obtain ⟨a, ha, hb⟩ := exists_rat_btwn h
      obtain ⟨z, hz, he⟩ := hd.Icc_subset (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        ⟨ha.le, hb.le⟩
      exact (hirr _ hz).ne_rat a he
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact subsingleton_empty
    have hp : 0 < height x := by
      cases x with
      | rat r _ => exact lt_of_le_of_ne (abs_nonneg _) (hirr _ hx).ne_zero.symm
      | other _ _ hp _ => exact hp
    have ht := (fiber (B := B) (hirr _ hx) hp).isEmbedding.isTotallyDisconnected_range.mpr
      inferInstance
    refine ht _ ?_ hs
    intro y hy
    have he := le_antisymm (hle x y hx hy) (hle y x hy hx)
    cases y with
    | rat r hr =>
      have h' := hirr _ hy
      change Irrational |r| at h'
      rcases le_total 0 r with h | h
      · exact (hr (by rwa [abs_of_nonneg h] at h')).elim
      · rw [abs_of_nonpos h] at h'
        exact (hr h'.of_neg).elim
    | other r hr hp b =>
      change r = height x at he
      subst r
      exact ⟨b, rfl⟩

private instance [T1Space B] : T1Space (X B) where
  t1 x := by
    cases x with
    | other r hr hp b =>
      simpa only [image_singleton] using (fiber hr hp).isClosedMap { b } isClosed_singleton
    | rat r hr =>
      apply isClosed_coinduced.mpr
      have he : q ⁻¹' ({rat r hr} : Set (X B)) = {p : ℝ × B | p.1 = r} := by
        ext ⟨s, b⟩
        by_cases h : Irrational s
        · have hn : s ≠ r := fun e ↦ hr (e ▸ h)
          simp only [mem_preimage, q_irr h, mem_singleton_iff, reduceCtorEq, mem_ofPred_eq, hn]
        · simp only [mem_preimage, q_rat h, mem_singleton_iff, rat.injEq, mem_ofPred_eq]
      rw [he]
      exact isClosed_eq continuous_fst continuous_const

private theorem separable {Y : Type} [TopologicalSpace Y] [InjectivelyPathConnectedSpace Y]
    [d : HasCountableDispersionSet Y] : SeparableSpace Y := by
  cases subsingleton_or_nontrivial Y
  · infer_instance
  obtain ⟨D, hc, hd⟩ := d.exists_set
  refine ⟨D, hc, dense_iff_inter_open.mpr ?_⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨y, hne⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hne.symm
  have h : p ⁻¹' U ∈ 𝓝 (0 : I) := (ho.preimage p.continuous).mem_nhds (by simpa using hx)
  obtain ⟨t, ht, hs⟩ := exists_Ico_subset_of_mem_nhds h ⟨1, zero_lt_one⟩
  by_contra hm
  have hsub : p '' Ico 0 t ⊆ Dᶜ := by
    rintro _ ⟨s, hst, rfl⟩ hD
    exact hm ⟨_, hs hst, hD⟩
  have ht' := hd _ hsub (isPreconnected_Ico.image _ p.continuous.continuousOn)
  obtain ⟨u, hu, hut⟩ := exists_between ht
  exact hu.ne (hp (ht' (mem_image_of_mem p ⟨le_rfl, ht⟩) (mem_image_of_mem p ⟨hu.le, hut⟩)))

private abbrev Beta := X (Ultrafilter ℕ)

private instance : Nontrivial (Ultrafilter ℕ) :=
  ⟨pure 0, pure 1, Ultrafilter.pure_injective.ne zero_ne_one⟩

private instance : ContainsBetaNat Beta := by
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  exact ⟨⟨_, (fiber hr hp).isEmbedding⟩⟩

private theorem not_tight : ¬CountablyTightSpace Beta :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem not_seq : ¬SequentialSpace Beta :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private structure Large where
  val : Set (Set ℝ)

private instance : TopologicalSpace Large := ⊥
private instance : DiscreteTopology Large := ⟨rfl⟩

private theorem large : 2 ^ 𝔠 < #Large := by
  have h := Cardinal.mk_le_of_injective (show Function.Injective Large.mk from
    fun _ _ e ↦ congrArg Large.val e)
  rw [mk_set, mk_set, mk_real] at h
  exact (cantor _).trans_le h

private theorem uncountable : ¬Countable Large := by
  intro h
  exact large.not_ge (mk_le_aleph0.trans (aleph0_lt_continuum.trans (cantor _)).le)

private instance : Nontrivial Large := by
  by_contra! h
  exact uncountable inferInstance

private abbrev Big := X Large

private theorem too_big : ¬#Big ≤ 2 ^ 𝔠 := by
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  exact (large.trans_le (Cardinal.mk_le_of_injective (fiber (B := Large) hr hp).injective)).not_ge

private theorem not_lindelof : ¬LindelofSpace Big := by
  intro h
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  have : LindelofSpace Large := (fiber hr hp).LindelofSpace
  exact uncountable countable_of_Lindelof_of_discrete

private theorem not_hereditarily_separable : ¬HereditarilySeparableSpace Big := by
  intro h
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  let e := (fiber (B := Large) hr hp).isEmbedding.toHomeomorph.symm
  have := h.out (range (other r hr hp : Large → Big))
  exact uncountable (separableSpace_iff_countable.mp
    (e.surjective.denseRange.separableSpace e.continuous))

end

public section

/-- TBE-OP-9465. Arc-connected with a countable dispersion set, not countably tight. -/
theorem op9465 : Curated100Frontier9465 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9674. Arc-connected with a countable dispersion set, not Fréchet–Urysohn. -/
theorem op9674 : Curated100Frontier9674 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, fun _ ↦ not_seq inferInstance⟩

/-- TBE-OP-9927. Arc-connected spaces with a countable dispersion set satisfy ccc. -/
theorem op9927 : ¬Curated100Frontier9927 := by
  rintro ⟨Y, _, _, _, h⟩
  have : SeparableSpace Y := separable
  exact h fun _ ho hd ↦ hd.countable_of_isOpen (fun i hi ↦ (ho i hi).1)
    (fun i hi ↦ (ho i hi).2)

/-- TBE-OP-9943. Arc-connected with a countable dispersion set, not sequential. -/
theorem op9943 : Curated100Frontier9943 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9967. Arc-connected with a countable dispersion set and a copy of βℕ. -/
theorem op9967 : Curated100Frontier9967 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10396. Arc-connected spaces with a countable dispersion set are separable. -/
theorem op10396 : ¬Curated100Frontier10396 := by
  rintro ⟨_, _, _, _, h⟩
  exact h separable

/-- TBE-OP-10423. Arc-connected with a countable dispersion set, not hereditarily separable. -/
theorem op10423 : Curated100Frontier10423 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_hereditarily_separable⟩

/-- TBE-OP-10515. Arc-connected with a countable dispersion set, not Lindelöf. -/
theorem op10515 : Curated100Frontier10515 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10551. Arc-connected with a countable dispersion set, not hereditarily Lindelöf. -/
theorem op10551 : Curated100Frontier10551 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-10819. Arc-connected with a countable dispersion set, not radial. -/
theorem op10819 : Curated100Frontier10819 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, containsBetaNat_not_radialSpace⟩

/-- TBE-OP-11072. Arc-connected with a countable dispersion set and size above $2^𝔠$. -/
theorem op11072 : Curated100Frontier11072 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, too_big⟩

/-- TBE-OP-11089. Arc-connected with a countable dispersion set and weight above $𝔠$. -/
theorem op11089 : Curated100Frontier11089 :=
  ⟨Big, inferInstance, inferInstance, inferInstance,
    fun _ ↦ too_big CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

end

end TopologyByExample.OpenProblems.Solutions.FoldedLines

end _Consolidated_002

-- Source: RigidLevels.lean
section _Consolidated_003

/-!
# The skeleta of the rigid CW complex

In Deklan Webster's construction for TBE-OP-6698 each point of level
`n` lies in the closure of level `n+1`. Thus the skeleta are closed and
nowhere dense. Moreover vertices are in the closure of level two, yet
no sequence of points of level two converges to a vertex. Indeed, it
would eventually leave every closed cell that it meets, making its
range closed in the weak topology.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Metric
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RigidLevels

open FrontierMined RigidCW RigidCW.Data NonseparableRigidCW

variable (D : Data)

private theorem next_level (x : D.X) :
    x ∈ closure {y : D.X | y.level = x.level + 1} := by
  have : Uncountable (D.label x).out := Cardinal.aleph0_lt_mk_iff.mp (D.index_large x)
  obtain ⟨i⟩ := (inferInstance : Nonempty (D.label x).out)
  let c := D.child x i
  let n := x.level + 1
  obtain ⟨u,hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E n))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  have h : u ∈ closure (B n) := by
    rw [B, closure_ball _ one_ne_zero]
    exact sphere_subset_closedBall hu
  have he : D.chart n c u = x :=
    (D.chart_out n c (Set.disjoint_left.mp sphere_disjoint_ball hu)).trans (D.parent_child x i)
  have hi : D.chart n c '' B n ⊆ {y : D.X | y.level = x.level + 1} := by
    rintro _ ⟨v,hv,rfl⟩
    rw [D.chart_in _ _ hv]
    rfl
  exact closure_mono hi (image_closure_subset_closure_image
    (D.continuous_chart n c) ⟨u,h,he⟩)

private theorem dense_tail (n : ℕ) :
    Dense {x : D.X | n < x.level} := by
  induction n with
  | zero =>
    intro x
    refine closure_mono ?_ (next_level D x)
    intro y hy
    change y.level = x.level + 1 at hy
    exact show 0 < y.level by omega
  | succ n ih =>
    intro x
    apply closure_minimal _ isClosed_closure (ih x)
    intro y hy
    change n < y.level at hy
    refine closure_mono ?_ (next_level D y)
    intro z hz
    change z.level = y.level + 1 at hz
    exact show n + 1 < z.level by omega

private theorem meagre : IsMeagre (univ : Set D.X) := by
  have ho (n : ℕ) : IsOpen {x : D.X | n < x.level} := by
    rw [D.open_iff]
    intro m c
    by_cases h : m ≤ n
    · rw [show D.chart m c ⁻¹' {x | n < x.level} = ∅ from
        eq_empty_iff_forall_notMem.mpr fun v ↦ ((D.chart_dim m c v).trans h).not_gt]
      exact isOpen_empty
    by_cases hn : n < (D.parent m c).level
    · rw [show D.chart m c ⁻¹' {x | n < x.level} = univ from by
        apply eq_univ_of_forall
        intro v
        change n < (D.chart m c v).level
        by_cases hv : v ∈ B m
        · rw [D.chart_in _ _ hv]; exact lt_of_not_ge h
        rw [D.chart_out _ _ hv]; exact hn]
      exact isOpen_univ
    rw [show D.chart m c ⁻¹' {x | n < x.level} = B m from by
      ext v
      change n < (D.chart m c v).level ↔ _
      by_cases hv : v ∈ B m
      · rw [D.chart_in _ _ hv]; exact iff_of_true (lt_of_not_ge h) hv
      rw [D.chart_out _ _ hv]; exact iff_of_false hn hv]
    exact isOpen_ball
  have hm (n : ℕ) : IsNowhereDense {x : D.X | n < x.level}ᶜ := by
    rw [IsNowhereDense, (ho n).isClosed_compl.closure_eq, interior_compl,
      (dense_tail D n).closure_eq, compl_univ]
  exact (isMeagre_iUnion fun n ↦ (hm n).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨x.level, lt_irrefl x.level⟩

private theorem not_frechet : ¬FrechetUrysohnSpace D.X := by
  intro h
  let x : D.X := ⟨0,D.a₀⟩
  obtain ⟨f,hf,ht⟩ := mem_closure_iff_seq_limit.mp (dense_tail D 1 x)
  have hc : IsClosed (range f) := by
    rw [D.closed_iff]
    intro n c
    by_cases hn : n ≤ 1
    · rw [show D.chart n c ⁻¹' range f = ∅ from by
        apply eq_empty_iff_forall_notMem.mpr
        rintro v ⟨k,hk⟩
        have hdim : (f k).level ≤ 1 := hk.symm ▸ (D.chart_dim n c v).trans hn
        exact hdim.not_gt (hf k)]
      exact isClosed_empty
    let K := D.chart n c '' closedBall 0 1
    have hk : IsClosed K := ((isCompact_closedBall _ _).image (D.continuous_chart n c)).isClosed
    have hx : x ∉ K := by
      rintro ⟨v,_,hv⟩
      have hd : (D.chart n c v).level = 0 := congrArg X.level hv
      by_cases h' : v ∈ B n
      · rw [D.chart_in _ _ h'] at hd
        change n = 0 at hd
        omega
      rw [D.chart_out _ _ h'] at hd
      cases n with
      | zero => omega
      | succ n =>
        change n = 0 at hd
        omega
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (hk.isOpen_compl.eventually_mem hx))
    have fin : (K ∩ range f).Finite := by
      refine ((finite_Iio N).image f).subset ?_
      rintro _ ⟨hk',k,rfl⟩
      exact ⟨k,lt_of_not_ge fun hge ↦ hN k hge hk',rfl⟩
    rw [show D.chart n c ⁻¹' range f = D.chart n c ⁻¹' (K ∩ range f) from
      Set.ext fun v ↦ ⟨fun h' ↦ ⟨D.chart_mem_closed n c v,h'⟩,fun h' ↦ h'.2⟩]
    exact fin.isClosed.preimage (D.continuous_chart n c)
  obtain ⟨k,hk⟩ := hc.mem_of_tendsto ht (Eventually.of_forall (fun n ↦ mem_range_self n))
  have h' : 1 < (f k).level := hf k
  rw [hk] at h'
  exact Nat.not_lt_zero _ h'


private theorem no_dispersion : ¬HasCountableDispersionSet D.X := by
  intro h
  obtain ⟨S,hs,hd⟩ := h.exists_set
  apply D.not_separable
  refine ⟨S,hs,fun x ↦ ?_⟩
  rw [_root_.mem_closure_iff]
  intro U hu hx
  by_contra hne
  obtain ⟨V,hv,hopen,hxV,hc⟩ :=
    let := CWComplexes.cw_locallyConnected (X := D.X)
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      inferInstance x U (hu.mem_nhds hx)
  have sub : V ⊆ Sᶜ := fun y hy hyS ↦ hne ⟨y,hv hy,hyS⟩
  have ht := hd _ sub hc.isPreconnected
  obtain ⟨y,hy,he⟩ := _root_.mem_closure_iff.mp (next_level D x) V hopen hxV
  change y.level = x.level + 1 at he
  rw [ht hy hxV] at he
  omega

private theorem no_path : ¬PathPreconnectedSpace D.X := by
  intro h
  have hc (c : D.A) : IsClopen (D.piece c) :=
    ⟨D.sector_closed 0 c isClosed_univ (fun v _ ↦ mem_zero_ball v),D.piece_open c⟩
  have hr (c : D.A) := (hc c).eq_univ (D.piece_ne c)
  apply D.not_countable
  have : Subsingleton D.A := by
    constructor
    intro i j
    obtain ⟨x,hx⟩ := D.piece_ne i
    exact D.piece_eq hx (by rw [hr j]; exact mem_univ x)
  infer_instance

private theorem no_baire : ¬BaireSpace D.X :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty (meagre D)

private theorem no_homogeneous : ¬HomogeneousSpace D.X := by
  intro h
  obtain ⟨x,y,hne⟩ := exists_pair_ne D.X
  obtain ⟨f,hf⟩ := h.out x y
  rw [RigidSpace.out f] at hf
  exact hne hf

private theorem no_baire_component (x : D.X) : ¬BaireSpace (D.Component x) := by
  intro h
  have hm := (meagre D).preimage_of_isOpenMap continuous_subtypeVal
    (D.component_clopen x).isOpen.isOpenMap_subtypeVal
  exact not_isMeagre_of_isOpen isOpen_univ ⟨⟨x,mem_connectedComponent⟩,trivial⟩ hm

private abbrev Z := cellData.X

/-- TBE-OP-7330. Rigid CW complex failing Fréchet–Urysohn. -/
public theorem op7330 : Curated100Frontier7330 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,not_frechet cellData⟩

/-- TBE-OP-7461. Rigid meagre CW complex. -/
public theorem op7461 : Curated100Frontier7461 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_baire cellData⟩

/-- TBE-OP-7964. Rigid CW complex with distinct clopen components. -/
public theorem op7964 : Curated100Frontier7964 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_path cellData⟩

/-- TBE-OP-8503. Rigid CW complex without countable dispersion set. -/
public theorem op8503 : Curated100Frontier8503 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_dispersion cellData⟩

/-- TBE-OP-8894. Rigid sequential space failing Fréchet–Urysohn. -/
public theorem op8894 : Curated100Frontier8894 :=
  ⟨Z,inferInstance,inferInstance,CWComplexes.cw_sequential,not_frechet cellData⟩

/-- TBE-OP-10842. Submetrizable CW complex failing Fréchet–Urysohn. -/
public theorem op10842 : Curated100Frontier10842 :=
  ⟨Z,inferInstance,inferInstance,cw_submetrizable,not_frechet cellData⟩

/-- TBE-OP-11024. Locally arc-connected rigid meagre space. -/
public theorem op11024 : Curated100Frontier11024 :=
  let x : Z := ⟨0,cellData.a₀⟩
  ⟨cellData.Component x,inferInstance,(haveI
      := cellData.component_locallyInjectivelyPathConnected x;
      .of_locallyInjectivelyPathConnectedSpace),
    cellData.component_rigid x,no_baire_component cellData x⟩

/-- TBE-OP-11060. Meagre rigid space with no countable dispersion set. -/
public theorem op11060 : Curated100Frontier11060 :=
  ⟨Z,inferInstance,inferInstance,no_dispersion cellData,not_not.mpr (meagre cellData)⟩

/-- TBE-OP-11093. Arc-connected rigid meagre space. -/
public theorem op11093 : Curated100Frontier11093 :=
  let x : Z := ⟨0,cellData.a₀⟩
  ⟨cellData.Component x,inferInstance,(haveI
      := cellData.component_injectivelyPathConnected x; .of_injectivelyPathConnectedSpace),
    cellData.component_rigid x,no_baire_component cellData x⟩

/-- TBE-OP-11112. Meagre inhomogeneous CW complex. -/
public theorem op11112 : Curated100Frontier11112 :=
  ⟨Z,inferInstance,inferInstance,no_homogeneous cellData,not_not.mpr (meagre cellData)⟩

/-- TBE-OP-11134. Meagre submetrizable CW complex. -/
public theorem op11134 : Curated100Frontier11134 :=
  ⟨Z,inferInstance,inferInstance,cw_submetrizable,no_baire cellData⟩

end TopologyByExample.OpenProblems.Solutions.RigidLevels

end _Consolidated_003

-- Source: StarWeight.lean
section _Consolidated_004

/-!
# The weight of a CW star

The centre has character strictly greater than the number of spokes.
Given one candidate neighbourhood per spoke, cut each spoke short
enough to exclude a point from the corresponding neighbourhood.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open TopologicalSpace Function
open Set hiding center
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.StarWeight

open FrontierMined CWStar

private theorem card_le (ι : Type) : #ι ≤ #(CWStar ι) := by
  apply mk_le_of_injective (f := tip)
  intro i j h
  simpa only [tip_eq, pt.injEq, and_true] using h

private theorem card : #(CWStar ℝ) = 𝔠 := by
  apply le_antisymm _ (mk_real.symm.le.trans (card_le ℝ))
  let f : CWStar ℝ → ℝ × ℝ
    | center => (0,0)
    | pt i r => (i,r.val)
  have hf : Injective f := by
    rintro (_ | ⟨i,r⟩) (_ | ⟨j,s⟩) h
    · rfl
    · exact (s.property.1.ne (congrArg Prod.snd h)).elim
    · exact (r.property.1.ne' (congrArg Prod.snd h)).elim
    · exact congrArg₂ pt (congrArg Prod.fst h) (Subtype.ext (congrArg Prod.snd h))
  simpa only [mk_prod,mk_real,lift_id,continuum_mul_self] using mk_le_of_injective hf

private theorem weight : ¬WeightAtMostContinuum (CWStar ℝ) := by
  intro h
  obtain ⟨B,hb,hcard⟩ := h.out
  obtain ⟨V,hV,-⟩ := hb.exists_subset_of_mem_open (mem_univ center) isOpen_univ
  have : Nonempty B := ⟨⟨V,hV⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def B ℝ).mp (hcard.trans_eq mk_real.symm)
  let U := Function.invFun e
  have aux (i : ℝ) : ∃ r : Ioc (0 : ℝ) 1, center ∈ (U i).val → pt i r ∈ (U i).val := by
    by_cases hi : center ∈ (U i).val
    · obtain ⟨d,hd,hs⟩ := exists_starNbhd_subset (hb.isOpen (U i).property) hi
      have hpos := lt_min (hd i) zero_lt_one
      refine ⟨⟨min (d i) 1 / 2,half_pos hpos,
        (half_lt_self hpos).le.trans (min_le_right _ _)⟩,fun _ ↦ hs ?_⟩
      exact (half_lt_self hpos).trans_le (min_le_left _ _)
    exact ⟨⟨1,zero_lt_one,le_rfl⟩,fun h' ↦ (hi h').elim⟩
  choose r hr using aux
  obtain ⟨A,ha,hc,hs⟩ := hb.exists_subset_of_mem_open (a := center)
    (show center ∈ starNbhd (fun i ↦ (r i).val) from trivial)
    (isOpen_starNbhd (fun i ↦ (r i).property.1))
  let i := e ⟨A,ha⟩
  have he : U i = ⟨A,ha⟩ := Function.leftInverse_invFun e.injective _
  have hp := hr i
  rw [he] at hp
  exact (lt_irrefl (r i).val) (hs (hp hc))

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : ¬ #(CWStar J) ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  exact (h.trans_le (card_le J)).not_ge

private instance (ι : Type) : ContractibleSpace (CWStar ι) := CWStar.contractibleSpace

/-- TBE-OP-8534. Large CW-complex with the fixed point property. -/
public theorem op8534 : Curated100Frontier8534 :=
  ⟨CWStar J,inferInstance,cwComplexSpace,fixedPointProperty,large⟩

/-- TBE-OP-9231. The star on continuum many spokes has larger weight. -/
public theorem op9231 : Curated100Frontier9231 :=
  ⟨CWStar ℝ,inferInstance,card,cwComplexSpace,weight⟩

/-- TBE-OP-9532. Large contractible CW-complex. -/
public theorem op9532 : Curated100Frontier9532 :=
  ⟨CWStar J,inferInstance,inferInstance,cwComplexSpace,large⟩

/-- TBE-OP-9578. Large simply connected CW-complex. -/
public theorem op9578 : Curated100Frontier9578 :=
  ⟨CWStar J,inferInstance,cwComplexSpace,inferInstance,large⟩

/-- TBE-OP-10014. Contractible CW-complex of weight greater than the continuum. -/
public theorem op10014 : Curated100Frontier10014 :=
  ⟨CWStar ℝ,inferInstance,inferInstance,cwComplexSpace,weight⟩

/-- TBE-OP-10018. CW-complex of large weight with the fixed point property. -/
public theorem op10018 : Curated100Frontier10018 :=
  ⟨CWStar ℝ,inferInstance,cwComplexSpace,fixedPointProperty,weight⟩

/-- TBE-OP-10086. Simply connected CW-complex of weight greater than the continuum. -/
public theorem op10086 : Curated100Frontier10086 :=
  ⟨CWStar ℝ,inferInstance,cwComplexSpace,inferInstance,weight⟩

end TopologyByExample.OpenProblems.Solutions.StarWeight

end _Consolidated_004

-- Source: TbeOpBatch36.lean
section _Consolidated_005

/-!
# Batch 36: Alexandrov countable paracompactness and `I² × ParticularPointNat`

This module proves 6 open frontier problems. Four are recorded from this module (`TBE-OP-10935`,
`10936`, `11052` and `11056`); `TBE-OP-9604` and `10593` are alternative proofs of problems already
recorded from other proofs.
* `TBE-OP-9604` (disproved): every locally relatively compact Alexandrov-discrete space is countably
  paracompact (`countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact`).
* `TBE-OP-10593`, `TBE-OP-10935`, `TBE-OP-10936`, `TBE-OP-11052`, `TBE-OP-11056` (proved):
  `(I × I) × ParticularPointNat` has the fixed-point property, is arc connected and locally arc
  connected, and is neither countably metacompact, countably paracompact, semiregular, nor strongly
  connected.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Batch36

/-! ### Part 1: Disproof of TBE-OP-9604 -/

/-- Disproof of TBE-OP-9604: every locally relatively compact Alexandrov space is countably
paracompact. -/
theorem tbeOp9604 : ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9604 := by
  rintro ⟨X, _, hAlex, hLRC, hnotCP⟩
  exact hnotCP countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact

/-! ### Part 3: `(I × I) × ParticularPointNat` -/

/-- `Option ℕ` with the particular-point topology at `none`. -/
@[ext]
structure ParticularPointNat : Type where
  /-- Underlying `Option ℕ` point. -/
  val : Option ℕ

private def ppnNone : ParticularPointNat := ⟨none⟩
private def ppnSome (n : ℕ) : ParticularPointNat := ⟨some n⟩

private lemma ppnSome_injective : Function.Injective ppnSome := fun _ _ h ↦
  Option.some.inj (congrArg ParticularPointNat.val h)

private lemma ppnSome_ne_none (n : ℕ) : ppnSome n ≠ ppnNone := fun h ↦
  Option.some_ne_none n (congrArg ParticularPointNat.val h)

instance : TopologicalSpace ParticularPointNat where
  IsOpen U := U = ∅ ∨ (⟨none⟩ : ParticularPointNat) ∈ U
  isOpen_univ := Or.inr (mem_univ _)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUn
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | hVn
    · exact Or.inl (inter_empty _)
    exact Or.inr ⟨hUn, hVn⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | hU₀n
      · exact hxU₀.elim
      exact Or.inr (mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩)
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

private lemma ppn_hyperconnected (U V : Set ParticularPointNat)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  rcases hU with rfl | hUn
  · exact absurd hUne not_nonempty_empty
  rcases hV with rfl | hVn
  · exact absurd hVne not_nonempty_empty
  exact ⟨ppnNone, hUn, hVn⟩

private lemma ppn_fpp : FixedPointProperty ParticularPointNat := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f ppnNone).val with _ | a
  · exact ⟨ppnNone, ParticularPointNat.ext hval⟩
  · have hfn : f ppnNone = ppnSome a := ParticularPointNat.ext hval
    have hopen0 : IsOpen ({ppnNone} : Set ParticularPointNat) := Or.inr (mem_singleton _)
    have hpre0 : IsOpen (f ⁻¹' {ppnNone}) := hopen0.preimage hf
    have hno0 : f ⁻¹' {ppnNone} = ∅ := by
      rcases hpre0 with hemp | hn
      · exact hemp
      · exfalso
        have : f ppnNone = ppnNone := hn
        rw [hfn] at this
        exact ppnSome_ne_none a this
    refine ⟨ppnSome a, ?_⟩
    rcases hval2 : (f (ppnSome a)).val with _ | b
    · exfalso
      have hmem : ppnSome a ∈ f ⁻¹' {ppnNone} := ParticularPointNat.ext hval2
      rw [hno0] at hmem
      exact hmem
    · have hf2 : f (ppnSome a) = ppnSome b := ParticularPointNat.ext hval2
      by_cases hab : b = a
      · rw [hf2, hab]
      · exfalso
        have hopenb : IsOpen ({ppnNone, ppnSome b} : Set ParticularPointNat) :=
          Or.inr (mem_insert _ _)
        have hpreb : IsOpen (f ⁻¹' {ppnNone, ppnSome b}) := hopenb.preimage hf
        rcases hpreb with hemp | hn
        · have hmem : ppnSome a ∈ f ⁻¹' {ppnNone, ppnSome b} :=
            Or.inr (mem_singleton_iff.mpr hf2)
          rw [hemp] at hmem
          exact hmem
        · rcases hn with h1 | h1
          · change f ppnNone = ppnNone at h1
            rw [hfn] at h1
            exact ppnSome_ne_none a h1
          · change f ppnNone ∈ {ppnSome b} at h1
            rw [hfn] at h1
            exact hab (ppnSome_injective (mem_singleton_iff.mp h1)).symm

/-- The product `(I × I) × ParticularPointNat`. -/
abbrev SqPPN : Type := (I × I) × ParticularPointNat

private lemma sqppn_fpp : FixedPointProperty SqPPN := by
  have hX : FixedPointProperty (I × I) := unitInterval_sq_fixedPointProperty
  refine ⟨fun f hf ↦ ?_⟩
  have hconst : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x y₁ y₂ ↦ by
    by_contra hne
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne
    have hg : Continuous (fun y : ParticularPointNat ↦ (f (x, y)).1) :=
      continuous_fst.comp (hf.comp (continuous_const.prodMk continuous_id))
    obtain ⟨y, hyU, hyV⟩ := ppn_hyperconnected _ _ (hUo.preimage hg) (hVo.preimage hg)
      ⟨y₁, h1U⟩ ⟨y₂, h2V⟩
    exact Set.disjoint_left.mp hdisj hyU hyV
  obtain ⟨x₀, hx₀⟩ := hX.out (fun x ↦ (f (x, ppnNone)).1)
    (continuous_fst.comp (hf.comp (continuous_id.prodMk continuous_const)))
  obtain ⟨y₁, hy₁⟩ := ppn_fpp.out (fun y ↦ (f (x₀, y)).2)
    (continuous_snd.comp (hf.comp (continuous_const.prodMk continuous_id)))
  refine ⟨(x₀, y₁), Prod.ext ?_ hy₁⟩
  calc (f (x₀, y₁)).1 = (f (x₀, ppnNone)).1 := hconst x₀ y₁ ppnNone
    _ = x₀ := hx₀

private lemma sqppn_mem_none_of_isOpen {W : Set SqPPN} (hW : IsOpen W)
    {x : I × I} {y : ParticularPointNat} (hxy : (x, y) ∈ W) :
    (x, ppnNone) ∈ W := by
  rw [isOpen_prod_iff] at hW
  obtain ⟨A, B, _, hBo, hxA, hyB, hAB⟩ := hW x y hxy
  rcases hBo with rfl | hnB
  · exact hyB.elim
  · exact hAB ⟨hxA, hnB⟩

private lemma sqppn_not_countablyMetacompact : ¬CountablyMetacompactSpace SqPPN := by
  intro h
  let U : ℕ → Set SqPPN := fun n ↦ univ ×ˢ {ppnNone, ppnSome n}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_univ.prod (Or.inr (mem_insert _ _))
  have hcov : ⋃₀ range U = univ := by
    ext ⟨x, y⟩
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    rcases hy : y.val with _ | n
    · have hyn : y = ppnNone := ParticularPointNat.ext hy
      rw [hyn]
      exact ⟨U 0, ⟨0, rfl⟩, ⟨mem_univ _, mem_insert _ _⟩⟩
    · have hyn : y = ppnSome n := ParticularPointNat.ext hy
      rw [hyn]
      exact ⟨U n, ⟨n, rfl⟩, ⟨mem_univ _, Or.inr rfl⟩⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hpick : ∀ k : ℕ, ∃ v : V, (((0, 0) : I × I), ppnSome k) ∈ v.val := by
    intro k
    have hxk : (((0, 0) : I × I), ppnSome k) ∈ ⋃₀ V := by rw [hVcov]; exact mem_univ _
    obtain ⟨v, hvV, hkv⟩ := mem_sUnion.mp hxk
    exact ⟨⟨v, hvV⟩, hkv⟩
  choose v hv using hpick
  have hv_inj : Function.Injective v := by
    intro j k hjk
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := hVref (v j).val (v j).property
    have hj : ppnSome j ∈ ({ppnNone, ppnSome n} : Set ParticularPointNat) := (hvu (hv j)).2
    have hk : ppnSome k ∈ ({ppnNone, ppnSome n} : Set ParticularPointNat) :=
      (hvu (hjk ▸ hv k)).2
    rcases hj with h1 | h1
    · exact absurd h1 (ppnSome_ne_none j)
    rcases hk with h2 | h2
    · exact absurd h2 (ppnSome_ne_none k)
    exact (ppnSome_injective (mem_singleton_iff.mp h1)).trans
      (ppnSome_injective (mem_singleton_iff.mp h2)).symm
  have hnone_mem : ∀ k : ℕ, (((0, 0) : I × I), ppnNone) ∈ (v k).val := fun k ↦
    sqppn_mem_none_of_isOpen (hVo (v k).val (v k).property) (hv k)
  have hinf : Set.Infinite {w : V | (((0, 0) : I × I), ppnNone) ∈ (w : Set SqPPN)} :=
    (infinite_range_of_injective hv_inj).mono (by rintro _ ⟨k, rfl⟩; exact hnone_mem k)
  exact hinf (hVpf ((0, 0), ppnNone))

private lemma sqppn_not_countablyParacompact : ¬CountablyParacompactSpace SqPPN :=
  fun _ ↦ sqppn_not_countablyMetacompact inferInstance

private lemma sqppn_not_semiregular : ¬SemiregularSpace SqPPN := by
  intro h
  let U : Set SqPPN := univ ×ˢ ({ppnNone} : Set ParticularPointNat)
  have hUo : IsOpen U := isOpen_univ.prod (Or.inr (mem_singleton _))
  have hxU : (((0, 0) : I × I), ppnNone) ∈ U := ⟨mem_univ _, rfl⟩
  obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  change interior (closure W) = W at hWreg
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, hAo, hBo, hxA, hnB, hAB⟩ := hWo (0, 0) ppnNone hxW
  have hBdense : closure B = univ := by
    ext y
    simp only [mem_closure_iff, mem_univ, iff_true]
    intro O hOo hyO
    exact ppn_hyperconnected O B hOo hBo ⟨y, hyO⟩ ⟨ppnNone, hnB⟩
  have hsub : A ×ˢ (univ : Set ParticularPointNat) ⊆ closure W := by
    rw [← hBdense]
    calc A ×ˢ closure B ⊆ closure A ×ˢ closure B := prod_mono subset_closure subset_rfl
      _ = closure (A ×ˢ B) := closure_prod_eq.symm
      _ ⊆ closure W := closure_mono hAB
  have hint : A ×ˢ (univ : Set ParticularPointNat) ⊆ W := by
    rw [← hWreg]
    exact interior_maximal hsub (hAo.prod isOpen_univ)
  have hbad : (((0, 0) : I × I), ppnSome 0) ∈ U := hWU (hint ⟨hxA, mem_univ _⟩)
  exact ppnSome_ne_none 0 (mem_singleton_iff.mp hbad.2)

private lemma sqppn_not_stronglyConnected : ¬StronglyConnectedSpace SqPPN := by
  intro h
  let f : C(SqPPN, ℝ) := ⟨fun p ↦ (p.1.1 : ℝ),
    continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)⟩
  have heq := h.apply_eq_apply f ((0, 0), ppnNone) ((1, 0), ppnNone)
  change (0 : ℝ) = (1 : ℝ) at heq
  exact zero_ne_one heq

/-- Continuous path in `ParticularPointNat` taking arbitrary endpoints and `ppnNone` on `(0, 1)`. -/
private lemma continuous_ppnBridge (y₁ y₂ : ParticularPointNat) :
    Continuous (fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) := by
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | hnU
  · exact isOpen_empty
  · have hsub : ∀ t : I, t ≠ 0 → t ≠ 1 →
        (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ∈ U := by
      intro t h0 h1
      simp only [h0, h1, ↓reduceIte]
      exact hnU
    have hcl : IsClosed
        ((fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ⁻¹' U)ᶜ := by
      have hfin : ((fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ⁻¹' U)ᶜ ⊆
          {(0 : I), (1 : I)} := by
        intro t ht
        by_contra hnot
        simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
        exact ht (hsub t hnot.1 hnot.2)
      exact ((finite_singleton (1 : I)).insert 0).subset hfin |>.isClosed
    exact isClosed_compl_iff.mp hcl

/-- Given a nonempty open rectangle `B = S₁ ×ˢ S₂` in `I × I` where `S₁, S₂` are convex intervals
with `a < b` in `S₁` and `c < d` in `S₂`, any point `p ∈ B` lies on a continuous loop
`γ : I → I × I` staying in `B` with `γ 0 = γ 1 = p` and `γ` injective on `[0, 1)`. -/
private lemma exists_inj_loop_in_box {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (ha0 : 0 ≤ a) (hb1 : b ≤ 1) (hc0 : 0 ≤ c) (hd1 : d ≤ 1)
    {p : I × I} (hp1 : a ≤ p.1.val ∧ p.1.val ≤ b) (hp2 : c ≤ p.2.val ∧ p.2.val ≤ d) :
    ∃ γ : Path p p,
      (∀ t : I, a ≤ (γ t).1.val ∧ (γ t).1.val ≤ b ∧ c ≤ (γ t).2.val ∧ (γ t).2.val ≤ d) ∧
      (∀ s t : I, s < 1 → t < 1 → γ s = γ t → s = t) := by
  -- Pick a second point `q` and third point `r` forming a nondegenerate triangle `(p, q, r)`
  -- inside `[a, b] × [c, d]`:
  let x1 : ℝ := if p.1.val - a ≥ b - p.1.val then a else b
  let y1 : ℝ := if p.2.val - c ≥ d - p.2.val then c else d
  have hx1_mem : a ≤ x1 ∧ x1 ≤ b := by
    dsimp [x1]; split_ifs <;> constructor <;> linarith
  have hy1_mem : c ≤ y1 ∧ y1 ≤ d := by
    dsimp [y1]; split_ifs <;> constructor <;> linarith
  have hx1_ne : x1 ≠ p.1.val := by
    dsimp [x1]; split_ifs <;> linarith
  have hy1_ne : y1 ≠ p.2.val := by
    dsimp [y1]; split_ifs <;> linarith
  -- Triangle vertices in `ℝ × ℝ`: `P = (p.1, p.2)`, `Q = (x1, p.2)`, `R = (x1, y1)`!
  -- Edge 1 (t ∈ [0, 1/3]): P → Q:  `(p.1 + 3t(x1 - p.1), p.2)`
  -- Edge 2 (t ∈ [1/3, 2/3]): Q → R: `(x1, p.2 + (3t - 1)(y1 - p.2))`
  -- Edge 3 (t ∈ [2/3, 1]): R → P: `(x1 + (3t - 2)(p.1 - x1), y1 + (3t - 2)(p.2 - y1))`
  let fx : ℝ → ℝ := fun t ↦
    if t ≤ 1 / 3 then p.1.val + (3 * t) * (x1 - p.1.val)
    else if t ≤ 2 / 3 then x1
    else x1 + (3 * t - 2) * (p.1.val - x1)
  let fy : ℝ → ℝ := fun t ↦
    if t ≤ 1 / 3 then p.2.val
    else if t ≤ 2 / 3 then p.2.val + (3 * t - 1) * (y1 - p.2.val)
    else y1 + (3 * t - 2) * (p.2.val - y1)
  have hfx_bounds : ∀ t : I, a ≤ fx t.val ∧ fx t.val ≤ b := fun t ↦ by
    have ht0 : 0 ≤ t.val := t.property.1
    have ht1 : t.val ≤ 1 := t.property.2
    dsimp only [one_div, fx]
    split_ifs with h1 h2
    · constructor <;> nlinarith
    · exact hx1_mem
    · constructor <;> nlinarith
  have hfy_bounds : ∀ t : I, c ≤ fy t.val ∧ fy t.val ≤ d := fun t ↦ by
    have ht0 : 0 ≤ t.val := t.property.1
    have ht1 : t.val ≤ 1 := t.property.2
    dsimp only [one_div, fy]
    split_ifs with h1 h2
    · exact hp2
    · constructor <;> nlinarith
    · constructor <;> nlinarith
  have hfx_cont : Continuous fx := by
    have hc1 : Continuous (fun t : ℝ ↦ p.1.val + (3 * t) * (x1 - p.1.val)) := by fun_prop
    have hc2 : Continuous (fun _ : ℝ ↦ x1) := continuous_const
    have hc3 : Continuous (fun t : ℝ ↦ x1 + (3 * t - 2) * (p.1.val - x1)) := by fun_prop
    have h23 : Continuous (fun t : ℝ ↦
        if t ≤ 2 / 3 then x1 else x1 + (3 * t - 2) * (p.1.val - x1)) :=
      hc2.if_le hc3 continuous_id continuous_const (fun t ht ↦ by rw [ht]; ring)
    exact hc1.if_le h23 continuous_id continuous_const (fun t ht ↦ by
      rw [ht]; simp only [show (1 / 3 : ℝ) ≤ 2 / 3 by norm_num, ↓reduceIte]; ring)
  have hfy_cont : Continuous fy := by
    have hc1 : Continuous (fun _ : ℝ ↦ p.2.val) := continuous_const
    have hc2 : Continuous (fun t : ℝ ↦ p.2.val + (3 * t - 1) * (y1 - p.2.val)) := by fun_prop
    have hc3 : Continuous (fun t : ℝ ↦ y1 + (3 * t - 2) * (p.2.val - y1)) := by fun_prop
    have h23 : Continuous (fun t : ℝ ↦
        if t ≤ 2 / 3 then p.2.val + (3 * t - 1) * (y1 - p.2.val)
        else y1 + (3 * t - 2) * (p.2.val - y1)) :=
      hc2.if_le hc3 continuous_id continuous_const (fun t ht ↦ by rw [ht]; ring)
    exact hc1.if_le h23 continuous_id continuous_const (fun t ht ↦ by
      rw [ht]; simp only [show (1 / 3 : ℝ) ≤ 2 / 3 by norm_num, ↓reduceIte]; ring)
  let γ : Path p p := {
    toFun := fun t ↦
      (⟨fx t.val, le_trans ha0 (hfx_bounds t).1, le_trans (hfx_bounds t).2 hb1⟩,
       ⟨fy t.val, le_trans hc0 (hfy_bounds t).1, le_trans (hfy_bounds t).2 hd1⟩)
    continuous_toFun := by
      refine Continuous.prodMk ?_ ?_
      · exact (hfx_cont.comp continuous_subtypeVal).subtype_mk _
      · exact (hfy_cont.comp continuous_subtypeVal).subtype_mk _
    source' := by
      ext
      · change fx 0 = p.1.val
        simp only [one_div, inv_nonneg, Nat.ofNat_nonneg, ↓reduceIte, mul_zero, zero_mul, add_zero,
            fx]
      · change fy 0 = p.2.val
        simp only [one_div, inv_nonneg, Nat.ofNat_nonneg, ↓reduceIte, fy]
    target' := by
      ext
      · change fx 1 = p.1.val
        simp only [fx, show ¬((1 : ℝ) ≤ 1 / 3) by norm_num, show ¬((1 : ℝ) ≤ 2 / 3) by norm_num,
          ↓reduceIte]
        ring
      · change fy 1 = p.2.val
        simp only [fy, show ¬((1 : ℝ) ≤ 1 / 3) by norm_num, show ¬((1 : ℝ) ≤ 2 / 3) by norm_num,
          ↓reduceIte]
        ring
  }
  refine ⟨γ, fun t ↦ ⟨(hfx_bounds t).1, (hfx_bounds t).2, (hfy_bounds t).1, (hfy_bounds t).2⟩, ?_⟩
  intro s t hs1 ht1 heq
  have h1 : fx s.val = fx t.val := congrArg (fun q : I × I ↦ q.1.val) heq
  have h2 : fy s.val = fy t.val := congrArg (fun q : I × I ↦ q.2.val) heq
  have hs0 : 0 ≤ s.val := s.property.1
  have ht0 : 0 ≤ t.val := t.property.1
  have hs_lt : s.val < 1 := hs1
  have ht_lt : t.val < 1 := ht1
  have hst : s.val = t.val := by
    dsimp [fx, fy] at h1 h2
    split_ifs at h1 h2 with h1s h2s h1t h2t h1t' h2t'
    all_goals first
      | (have hmul : (3 * s.val) * (x1 - p.1.val) = (3 * t.val) * (x1 - p.1.val) := by linarith
         have := mul_right_cancel₀ (sub_ne_zero.mpr hx1_ne) hmul
         linarith)
      | (have hmul : (3 * s.val - 1) * (y1 - p.2.val) = (3 * t.val - 1) * (y1 - p.2.val) := by
           linarith
         have := mul_right_cancel₀ (sub_ne_zero.mpr hy1_ne) hmul
         linarith)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 1) * (y1 - p.2.val) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h))
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 1) * (y1 - p.2.val) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h))
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 3) * (p.2.val - y1) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 3) * (p.2.val - y1) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 2) * (p.1.val - x1) = 0)
         rcases this with h | h
         · linarith
         · exact hx1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 2) * (p.1.val - x1) = 0)
         rcases this with h | h
         · linarith
         · exact hx1_ne (sub_eq_zero.mp h).symm)
  exact Subtype.ext hst

private lemma injectivelyPathConnected_box_prod {A : Set (I × I)} {B : Set ParticularPointNat}
    {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (ha0 : 0 ≤ a) (hb1 : b ≤ 1) (hc0 : 0 ≤ c) (hd1 : d ≤ 1)
    (hAbox : ∀ x : I × I, a ≤ x.1.val → x.1.val ≤ b → c ≤ x.2.val → x.2.val ≤ d → x ∈ A)
    (hAsub : ∀ x ∈ A, a ≤ x.1.val ∧ x.1.val ≤ b ∧ c ≤ x.2.val ∧ x.2.val ≤ d)
    (hnB : ppnNone ∈ B) :
    InjectivelyPathConnectedSpace ((A ×ˢ B : Set SqPPN)) := by
  refine ⟨fun ⟨⟨p₁, y₁⟩, hp₁A, hy₁B⟩ ⟨⟨p₂, y₂⟩, hp₂A, hy₂B⟩ hne ↦ ?_⟩
  have hbridge_cont := continuous_ppnBridge y₁ y₂
  have hbridge_mem : ∀ t : I,
      (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ∈ B := fun t ↦ by
    split_ifs <;> assumption
  by_cases hp : p₁ = p₂
  · subst hp
    have hyne : y₁ ≠ y₂ := fun h ↦ hne (Subtype.ext (Prod.ext rfl h))
    obtain ⟨γ, hγbox, hγinj⟩ := exists_inj_loop_in_box hab hcd ha0 hb1 hc0 hd1
      ⟨(hAsub p₁ hp₁A).1, (hAsub p₁ hp₁A).2.1⟩ ⟨(hAsub p₁ hp₁A).2.2.1, (hAsub p₁ hp₁A).2.2.2⟩
    refine ⟨{
      toFun := fun t ↦ ⟨(γ t, if t = 0 then y₁ else if t = 1 then y₂ else ppnNone),
        hAbox (γ t) (hγbox t).1 (hγbox t).2.1 (hγbox t).2.2.1 (hγbox t).2.2.2, hbridge_mem t⟩
      continuous_toFun := (γ.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext γ.source (by simp only [↓reduceIte]))
      target' := Subtype.ext (Prod.ext γ.target (by simp only [one_ne_zero, ↓reduceIte]))
    }, ?_⟩
    intro s t heq
    have h1 : γ s = γ t := congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.1) heq
    have h2 : (if s = 0 then y₁ else if s = 1 then y₂ else ppnNone) =
        (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) :=
      congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.2) heq
    by_cases hs1 : s = 1
    · by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · have ht_lt : t < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))
        have h0_lt : (0 : I) < 1 := zero_lt_one
        have hγ0t : γ 0 = γ t :=
          γ.source.trans (γ.target.symm.trans ((congrArg γ hs1.symm).trans h1))
        have ht0 : (0 : I) = t := hγinj 0 t h0_lt ht_lt hγ0t
        subst hs1
        rw [← ht0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2.symm hyne
    · by_cases ht1 : t = 1
      · have hs_lt : s < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h)))
        have h0_lt : (0 : I) < 1 := zero_lt_one
        have hγs0 : γ s = γ 0 :=
          h1.trans ((congrArg γ ht1).trans (γ.target.trans γ.source.symm))
        have hs0 : s = 0 := hγinj s 0 hs_lt h0_lt hγs0
        subst ht1
        rw [hs0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2 hyne
      · exact hγinj s t
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))))
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))) h1
  · -- Straight-line segment in `I × I` from `p₁` to `p₂`!
    let seg : Path p₁ p₂ := {
      toFun := fun t ↦
        (⟨(1 - t.val) * p₁.1.val + t.val * p₂.1.val,
          by nlinarith [t.property.1, t.property.2, p₁.1.property.1, p₂.1.property.1],
          by nlinarith [t.property.1, t.property.2, p₁.1.property.2, p₂.1.property.2]⟩,
         ⟨(1 - t.val) * p₁.2.val + t.val * p₂.2.val,
          by nlinarith [t.property.1, t.property.2, p₁.2.property.1, p₂.2.property.1],
          by nlinarith [t.property.1, t.property.2, p₁.2.property.2, p₂.2.property.2]⟩)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      source' := by ext <;> simp
      target' := by ext <;> simp
    }
    have hseg_mem : ∀ t : I, seg t ∈ A := fun t ↦ by
      have hp1 := hAsub p₁ hp₁A
      have hp2 := hAsub p₂ hp₂A
      exact hAbox (seg t)
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.1, hp2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.1, hp2.2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.2.1, hp2.2.2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.2.2, hp2.2.2.2])
    have hseg_inj : Function.Injective seg := by
      intro s t heq
      have h1 : (1 - s.val) * p₁.1.val + s.val * p₂.1.val =
          (1 - t.val) * p₁.1.val + t.val * p₂.1.val :=
        congrArg (fun q : I × I ↦ q.1.val) heq
      have h2 : (1 - s.val) * p₁.2.val + s.val * p₂.2.val =
          (1 - t.val) * p₁.2.val + t.val * p₂.2.val :=
        congrArg (fun q : I × I ↦ q.2.val) heq
      by_cases h1ne : p₂.1.val ≠ p₁.1.val
      · have : (s.val - t.val) * (p₂.1.val - p₁.1.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h1ne
      · push Not at h1ne
        have h2ne : p₂.2.val ≠ p₁.2.val := fun h2eq ↦
          hp (Prod.ext (Subtype.ext h1ne.symm) (Subtype.ext h2eq.symm))
        have : (s.val - t.val) * (p₂.2.val - p₁.2.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h2ne
    refine ⟨{
      toFun := fun t ↦ ⟨(seg t, if t = 0 then y₁ else if t = 1 then y₂ else ppnNone),
        hseg_mem t, hbridge_mem t⟩
      continuous_toFun := (seg.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext seg.source (by simp only [↓reduceIte]))
      target' := Subtype.ext (Prod.ext seg.target (by simp only [one_ne_zero, ↓reduceIte]))
    }, fun s t heq ↦ hseg_inj (congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.1) heq)⟩

private lemma sqppn_injectivelyPathConnected : InjectivelyPathConnectedSpace SqPPN := by
  have h : InjectivelyPathConnectedSpace
      (((univ : Set (I × I)) ×ˢ (univ : Set ParticularPointNat) : Set SqPPN)) :=
    injectivelyPathConnected_box_prod (a := 0) (b := 1) (c := 0) (d := 1) zero_lt_one zero_lt_one
      le_rfl le_rfl le_rfl le_rfl (fun _ _ _ _ _ ↦ mem_univ _)
      (fun x _ ↦ ⟨x.1.property.1, x.1.property.2, x.2.property.1, x.2.property.2⟩) (mem_univ _)
  have heq : ((univ : Set (I × I)) ×ˢ (univ : Set ParticularPointNat) : Set SqPPN) = univ :=
    univ_prod_univ
  exact injectivelyPathConnectedSpace_of_homeomorph
    ((Homeomorph.setCongr heq).trans (Homeomorph.Set.univ SqPPN)) h

private lemma sqppn_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace SqPPN
    := by
  refine ⟨fun ⟨p, y⟩ U hUo hmem ↦ ?_⟩
  rw [isOpen_prod_iff] at hUo
  obtain ⟨A, B, hAo, hBo, hpA, hyB, hAB⟩ := hUo p y hmem
  have hnB : ppnNone ∈ B := by
    rcases hBo with rfl | hn
    · exact hyB.elim
    · exact hn
  rw [isOpen_prod_iff] at hAo
  obtain ⟨A₁, A₂, hA₁o, hA₂o, hp1, hp2, hA₁₂⟩ := hAo p.1 p.2 hpA
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.mp hA₁o p.1 hp1
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.mp hA₂o p.2 hp2
  let S₁ : Set I := {x : I | p.1.val - ε₁ / 2 < x.val ∧ x.val < p.1.val + ε₁ / 2}
  let S₂ : Set I := {x : I | p.2.val - ε₂ / 2 < x.val ∧ x.val < p.2.val + ε₂ / 2}
  have hS₁o : IsOpen S₁ :=
    (isOpen_Ioo.preimage continuous_subtypeVal)
  have hS₂o : IsOpen S₂ :=
    (isOpen_Ioo.preimage continuous_subtypeVal)
  have hpS₁ : p.1 ∈ S₁ := ⟨by linarith, by linarith⟩
  have hpS₂ : p.2 ∈ S₂ := ⟨by linarith, by linarith⟩
  have hS₁sub : S₁ ⊆ A₁ := fun x hx ↦ hball₁ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [hx.1, hx.2])
  have hS₂sub : S₂ ⊆ A₂ := fun x hx ↦ hball₂ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [hx.1, hx.2])
  --Wait: `S₁ ×ˢ S₂` is open and convex, and we can use `injectivelyPathConnected_box_prod` on ANY
  -- open box?
  -- No, `injectivelyPathConnected_box_prod` needs a CLOSED box `[a', b'] × [c', d'] ⊆ S₁ ×ˢ S₂` for
  -- each pair!
  -- Even simpler: for any two points `q₁, q₂ ∈ S₁ ×ˢ S₂`, if `q₁ ≠ q₂` use straight segment;
  -- if `q₁ = q₂`, pick a tiny closed box `[a', b'] × [c', d'] ⊆ S₁ ×ˢ S₂` containing `q₁`!
  refine ⟨(S₁ ×ˢ S₂) ×ˢ B, (hS₁o.prod hS₂o).prod hBo, ⟨⟨hpS₁, hpS₂⟩, hyB⟩,
    fun z hz ↦ hAB ⟨hA₁₂ ⟨hS₁sub hz.1.1, hS₂sub hz.1.2⟩, hz.2⟩, ?_⟩
  refine ⟨fun ⟨⟨q₁, z₁⟩, ⟨hq11, hq12⟩, hz₁B⟩ ⟨⟨q₂, z₂⟩, ⟨hq21, hq22⟩, hz₂B⟩ hne ↦ ?_⟩
  have hbridge_cont := continuous_ppnBridge z₁ z₂
  have hbridge_mem : ∀ t : I,
      (if t = 0 then z₁ else if t = 1 then z₂ else ppnNone) ∈ B := fun t ↦ by
    split_ifs <;> assumption
  by_cases hq : q₁ = q₂
  · subst hq
    have hzne : z₁ ≠ z₂ := fun h ↦ hne (Subtype.ext (Prod.ext rfl h))
    -- Pick a tiny closed box inside `S₁ ×ˢ S₂` containing `q₁`:
    let δ₁ : ℝ := min (q₁.1.val - (p.1.val - ε₁ / 2)) ((p.1.val + ε₁ / 2) - q₁.1.val) / 2
    let δ₂ : ℝ := min (q₁.2.val - (p.2.val - ε₂ / 2)) ((p.2.val + ε₂ / 2) - q₁.2.val) / 2
    have hδ₁ : 0 < δ₁ := by
      dsimp only [δ₁]; apply half_pos; exact lt_min (by linarith [hq11.1]) (by linarith [hq11.2])
    have hδ₂ : 0 < δ₂ := by
      dsimp only [δ₂]; apply half_pos; exact lt_min (by linarith [hq12.1]) (by linarith [hq12.2])
    let a' : ℝ := max 0 (q₁.1.val - δ₁)
    let b' : ℝ := min 1 (q₁.1.val + δ₁)
    let c' : ℝ := max 0 (q₁.2.val - δ₂)
    let d' : ℝ := min 1 (q₁.2.val + δ₂)
    have ha'b' : a' < b' := by
      dsimp only [a', b']; simp only [max_lt_iff, lt_min_iff]
      have h0 : (0 : ℝ) ≤ q₁.1.val := q₁.1.property.1
      have h1 : q₁.1.val ≤ (1 : ℝ) := q₁.1.property.2
      exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    have hc'd' : c' < d' := by
      dsimp only [c', d']; simp only [max_lt_iff, lt_min_iff]
      have h0 : (0 : ℝ) ≤ q₁.2.val := q₁.2.property.1
      have h1 : q₁.2.val ≤ (1 : ℝ) := q₁.2.property.2
      exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    obtain ⟨γ, hγbox, hγinj⟩ := exists_inj_loop_in_box ha'b' hc'd'
      (le_max_left _ _) (min_le_left _ _) (le_max_left _ _) (min_le_left _ _)
      ⟨max_le q₁.1.property.1 (by linarith), le_min q₁.1.property.2 (by linarith)⟩
      ⟨max_le q₁.2.property.1 (by linarith), le_min q₁.2.property.2 (by linarith)⟩
    have hγmem : ∀ t : I, γ t ∈ S₁ ×ˢ S₂ := fun t ↦ by
      have hb := hγbox t
      have hδ1l : δ₁ ≤ (q₁.1.val - (p.1.val - ε₁ / 2)) / 2 :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
      have hδ1r : δ₁ ≤ ((p.1.val + ε₁ / 2) - q₁.1.val) / 2 :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
      have hδ2l : δ₂ ≤ (q₁.2.val - (p.2.val - ε₂ / 2)) / 2 :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
      have hδ2r : δ₂ ≤ ((p.2.val + ε₂ / 2) - q₁.2.val) / 2 :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
      refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
      · linarith [le_max_right (0 : ℝ) (q₁.1.val - δ₁), hb.1, hq11.1]
      · linarith [min_le_right (1 : ℝ) (q₁.1.val + δ₁), hb.2.1, hq11.2]
      · linarith [le_max_right (0 : ℝ) (q₁.2.val - δ₂), hb.2.2.1, hq12.1]
      · linarith [min_le_right (1 : ℝ) (q₁.2.val + δ₂), hb.2.2.2, hq12.2]
    refine ⟨{
      toFun := fun t ↦ ⟨(γ t, if t = 0 then z₁ else if t = 1 then z₂ else ppnNone),
        hγmem t, hbridge_mem t⟩
      continuous_toFun := (γ.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext γ.source (by simp only [↓reduceIte]))
      target' := Subtype.ext (Prod.ext γ.target (by simp only [one_ne_zero, ↓reduceIte]))
    }, ?_⟩
    intro s t heq
    have h1 : γ s = γ t := congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.1) heq
    have h2 : (if s = 0 then z₁ else if s = 1 then z₂ else ppnNone) =
        (if t = 0 then z₁ else if t = 1 then z₂ else ppnNone) :=
      congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.2) heq
    by_cases hs1 : s = 1
    · by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · have ht_lt : t < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))
        have hγ0t : γ 0 = γ t :=
          γ.source.trans (γ.target.symm.trans ((congrArg γ hs1.symm).trans h1))
        have ht0 : (0 : I) = t := hγinj 0 t zero_lt_one ht_lt hγ0t
        subst hs1
        rw [← ht0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2.symm hzne
    · by_cases ht1 : t = 1
      · have hs_lt : s < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h)))
        have hγs0 : γ s = γ 0 :=
          h1.trans ((congrArg γ ht1).trans (γ.target.trans γ.source.symm))
        have hs0 : s = 0 := hγinj s 0 hs_lt zero_lt_one hγs0
        subst ht1
        rw [hs0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2 hzne
      · exact hγinj s t
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))))
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))) h1
  · let seg : Path q₁ q₂ := {
      toFun := fun t ↦
        (⟨(1 - t.val) * q₁.1.val + t.val * q₂.1.val,
          by nlinarith [t.property.1, t.property.2, q₁.1.property.1, q₂.1.property.1],
          by nlinarith [t.property.1, t.property.2, q₁.1.property.2, q₂.1.property.2]⟩,
         ⟨(1 - t.val) * q₁.2.val + t.val * q₂.2.val,
          by nlinarith [t.property.1, t.property.2, q₁.2.property.1, q₂.2.property.1],
          by nlinarith [t.property.1, t.property.2, q₁.2.property.2, q₂.2.property.2]⟩)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      source' := by ext <;> simp
      target' := by ext <;> simp
    }
    have hseg_mem : ∀ t : I, seg t ∈ S₁ ×ˢ S₂ := fun t ↦ by
      have h11 : p.1.val - ε₁ / 2 < q₁.1.val ∧ q₁.1.val < p.1.val + ε₁ / 2 := hq11
      have h21 : p.1.val - ε₁ / 2 < q₂.1.val ∧ q₂.1.val < p.1.val + ε₁ / 2 := hq21
      have h12 : p.2.val - ε₂ / 2 < q₁.2.val ∧ q₁.2.val < p.2.val + ε₂ / 2 := hq12
      have h22 : p.2.val - ε₂ / 2 < q₂.2.val ∧ q₂.2.val < p.2.val + ε₂ / 2 := hq22
      have hcvx : ∀ {lo hi x y u : ℝ}, lo < x → x < hi → lo < y → y < hi →
          0 ≤ u → u ≤ 1 → lo < (1 - u) * x + u * y ∧ (1 - u) * x + u * y < hi := by
        intro lo hi x y u hx1 hx2 hy1 hy2 hu0 hu1
        by_cases hu : u = 0
        · subst hu; simpa only [sub_zero, one_mul, zero_mul, add_zero] using ⟨hx1, hx2⟩
        · have hupos : 0 < u := lt_of_le_of_ne hu0 (Ne.symm hu)
          exact ⟨by nlinarith, by nlinarith⟩
      exact ⟨hcvx h11.1 h11.2 h21.1 h21.2 t.property.1 t.property.2,
        hcvx h12.1 h12.2 h22.1 h22.2 t.property.1 t.property.2⟩
    have hseg_inj : Function.Injective seg := by
      intro s t heq
      have h1 : (1 - s.val) * q₁.1.val + s.val * q₂.1.val =
          (1 - t.val) * q₁.1.val + t.val * q₂.1.val :=
        congrArg (fun w : I × I ↦ w.1.val) heq
      have h2 : (1 - s.val) * q₁.2.val + s.val * q₂.2.val =
          (1 - t.val) * q₁.2.val + t.val * q₂.2.val :=
        congrArg (fun w : I × I ↦ w.2.val) heq
      by_cases h1ne : q₂.1.val ≠ q₁.1.val
      · have : (s.val - t.val) * (q₂.1.val - q₁.1.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h1ne
      · push Not at h1ne
        have h2ne : q₂.2.val ≠ q₁.2.val := fun h2eq ↦
          hq (Prod.ext (Subtype.ext h1ne.symm) (Subtype.ext h2eq.symm))
        have : (s.val - t.val) * (q₂.2.val - q₁.2.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h2ne
    refine ⟨{
      toFun := fun t ↦ ⟨(seg t, if t = 0 then z₁ else if t = 1 then z₂ else ppnNone),
        hseg_mem t, hbridge_mem t⟩
      continuous_toFun := (seg.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext seg.source (by simp only [↓reduceIte]))
      target' := Subtype.ext (Prod.ext seg.target (by simp only [one_ne_zero, ↓reduceIte]))
    }, fun s t heq ↦ hseg_inj (congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.1) heq)⟩

/-! ### Solutions to TBE-OP-10593, 10935, 10936, 11052, 11056 -/

/-- Solution to TBE-OP-10593. -/
theorem tbeOp10593 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10593 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_not_semiregular, sqppn_not_stronglyConnected⟩

/-- Solution to TBE-OP-10935. -/
theorem tbeOp10935 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10935 :=
  ⟨SqPPN, inferInstance, sqppn_injectivelyPathConnected, sqppn_fpp, sqppn_not_countablyMetacompact⟩

/-- Solution to TBE-OP-10936. -/
theorem tbeOp10936 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10936 :=
  ⟨SqPPN, inferInstance, sqppn_injectivelyPathConnected, sqppn_fpp, sqppn_not_countablyParacompact⟩

/-- Solution to TBE-OP-11052. -/
theorem tbeOp11052 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11052 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_locallyInjectivelyPathConnected,
      sqppn_not_countablyMetacompact⟩

/-- Solution to TBE-OP-11056. -/
theorem tbeOp11056 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11056 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_locallyInjectivelyPathConnected,
      sqppn_not_countablyParacompact⟩

end TopologyByExample.OpenProblems.Solutions.Batch36

end

end _Consolidated_005
