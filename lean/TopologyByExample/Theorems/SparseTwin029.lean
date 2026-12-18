/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.Topology.Homotopy.LocallyContractible
public import Mathlib.Topology.Subpath
public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin029`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWAspherical
section _Consolidated_001

/-!
# Weakly contractible CW complexes

A map from a CW complex into a simply connected aspherical space is nullhomotopic.
We build the homotopy on successive skeleta, reserving a final interval on which
the homotopy is stationary. On each new cell we first extend the homotopy of
its boundary, then use the vanishing homotopy group to finish on a portion of
the reserved interval. The weak topology gives continuity of the resulting map
into the path space, even for infinitely many cells of unbounded dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

namespace WeakContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Disk (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

private def rim (n : ℕ) : Set (Disk n) := {v | v.val ∈ sphere (0 : Fin n → ℝ) 1}

private def box (n : ℕ) : C(Fin n → I, Disk n) := by
  let f : (Fin n → I) → Fin n → ℝ := fun u i ↦ 2 * (u i : ℝ) - 1
  have hf : Continuous f := by unfold f; fun_prop
  refine ⟨_, hf.subtype_mk ?_⟩
  intro u
  rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  rw [Real.norm_eq_abs, abs_le]
  dsimp only [f]
  constructor <;> linarith [(u i).property.1, (u i).property.2]

private def unbox (n : ℕ) : C(Disk n, Fin n → I) := by
  refine ⟨fun v i ↦ ⟨(v.val i + 1) / 2, ?_⟩, ?_⟩
  · have h := (norm_le_pi_norm v.val i).trans (mem_closedBall_zero_iff.mp v.property)
    rw [Real.norm_eq_abs, abs_le] at h
    constructor <;> linarith
  · exact continuous_pi fun i ↦ Continuous.subtype_mk
      ((((continuous_apply i).comp continuous_subtypeVal).add continuous_const).div_const _) _

private lemma box_unbox {n : ℕ} (v : Disk n) : box n (unbox n v) = v := by
  ext i
  change 2 * ((v.val i + 1) / 2) - 1 = v.val i
  ring

private lemma box_boundary {n : ℕ} {u : Fin n → I} (hu : u ∈ Cube.boundary (Fin n)) :
    box n u ∈ rim n := by
  obtain ⟨i, hi⟩ := hu
  apply mem_sphere_zero_iff_norm.mpr
  refine le_antisymm (mem_closedBall_zero_iff.mp (box n u).property) ?_
  refine le_trans ?_ (norm_le_pi_norm _ i)
  rw [Real.norm_eq_abs]
  change 1 ≤ |2 * (u i : ℝ) - 1|
  rcases hi with h | h <;> norm_num [h]

private lemma unbox_rim {n : ℕ} {v : Disk n} (hv : v ∈ rim n) :
    unbox n v ∈ Cube.boundary (Fin n) := by
  by_contra h
  have hlt : ‖v.val‖ < 1 := by
    rw [pi_norm_lt_iff zero_lt_one]
    intro i
    have h0 : (unbox n v i : ℝ) ≠ 0 := fun e ↦ h ⟨i, Or.inl (Subtype.ext e)⟩
    have h1 : (unbox n v i : ℝ) ≠ 1 := fun e ↦ h ⟨i, Or.inr (Subtype.ext e)⟩
    have hp := lt_of_le_of_ne (unbox n v i).property.1 (Ne.symm h0)
    have hl := lt_of_le_of_ne (unbox n v i).property.2 h1
    change 0 < (v.val i + 1) / 2 at hp
    change (v.val i + 1) / 2 < 1 at hl
    rw [Real.norm_eq_abs, abs_lt]
    constructor <;> linarith
  exact hlt.ne (mem_sphere_zero_iff_norm.mp hv)

private lemma disk_null {n : ℕ} (x : X) (h : Subsingleton (HomotopyGroup.Pi n X x))
    (g : C(Disk n, X)) (hg : ∀ v ∈ rim n, g v = x) :
    ∃ K : C(Disk n × I, X), (∀ v, K (v, 0) = g v) ∧ (∀ v, K (v, 1) = x) ∧
      ∀ v ∈ rim n, ∀ t, K (v, t) = x := by
  let a : GenLoop (Fin n) X x := ⟨g.comp (box n), fun _ hu ↦ hg _ (box_boundary hu)⟩
  let b : GenLoop (Fin n) X x := GenLoop.const
  have hnull : GenLoop.Homotopic a b :=
    Quotient.exact (h.elim (⟦a⟧ : HomotopyGroup.Pi n X x) ⟦b⟧)
  obtain ⟨H⟩ := hnull
  refine ⟨⟨fun p ↦ H (p.2, unbox n p.1), H.continuous.comp
    (continuous_snd.prodMk ((unbox n).continuous.comp continuous_fst))⟩, ?_, ?_, ?_⟩
  · intro v
    exact (H.map_zero_left _).trans (congrArg g (box_unbox v))
  · intro v
    exact H.map_one_left _
  · intro v hv t
    exact (H.prop' t _ (unbox_rim hv)).trans (a.property _ (unbox_rim hv))

private lemma extend_disk {n : ℕ} (g : C(Disk n, X)) (F : Disk n → C(I, X))
    (hc : ContinuousOn F (rim n)) (hz : ∀ v ∈ rim n, F v 0 = g v) :
    ∃ G : C(Disk n × I, X), (∀ v, G (v, 0) = g v) ∧ ∀ v ∈ rim n, ∀ t, G (v, t) = F v t := by
  classical
  let r := closedBallHepRetraction n
  let B : Set (Disk n × I) := {p | p.2 = 0}
  let S : Set (Disk n × I) := Prod.fst ⁻¹' rim n
  let H : Disk n × I → X := fun p ↦ if p.2 = 0 then g p.1 else F p.1 p.2
  have heq : ∀ p ∈ S, H p = F p.1 p.2 := by
    intro p hp
    dsimp only [H]
    split
    · next e => rw [e]; exact (hz p.1 hp).symm
    · rfl
  have hB : ContinuousOn H B := by
    apply (g.continuous.comp continuous_fst).continuousOn.congr
    intro p hp
    exact ite_eq_left hp
  have hS : ContinuousOn H S :=
    ((hc.comp continuous_fst.continuousOn (fun _ h ↦ h)).eval
      continuous_snd.continuousOn).congr heq
  have hH : ContinuousOn H (B ∪ S) :=
    hB.union_of_isClosed hS (isClosed_eq continuous_snd continuous_const)
      ((isClosed_sphere.preimage continuous_subtypeVal).preimage continuous_fst)
  refine ⟨⟨H ∘ r.val, hH.comp_continuous r.val.continuous r.property.1⟩, ?_, ?_⟩
  · intro v
    change H (r.val (v, 0)) = _
    rw [r.property.2.1]
    exact ite_eq_left rfl
  · intro v hv t
    change H (r.val (v, t)) = _
    rw [r.property.2.2 v t hv]
    exact heq (v, t) hv

private lemma fill_disk {n : ℕ} (x : X) (h : Subsingleton (HomotopyGroup.Pi n X x))
    (g : C(Disk n, X)) (F : Disk n → C(I, X)) (a b : I) (hab : a < b)
    (hc : ContinuousOn F (rim n)) (hz : ∀ v ∈ rim n, F v 0 = g v)
    (he : ∀ v ∈ rim n, ∀ t, a ≤ t → F v t = x) :
    ∃ H : C(Disk n, C(I, X)), (∀ v, H v 0 = g v) ∧ (∀ v t, b ≤ t → H v t = x) ∧
      ∀ v ∈ rim n, H v = F v := by
  obtain ⟨G, hG0, hGS⟩ := extend_disk g F hc hz
  let q : C(Disk n, X) :=
    ⟨fun v ↦ G (v, a), G.continuous.comp (continuous_id.prodMk continuous_const)⟩
  have hq : ∀ v ∈ rim n, q v = x :=
    fun v hv ↦ (hGS v hv a).trans (he v hv a le_rfl)
  obtain ⟨K, hK0, hK1, hKS⟩ := disk_null x h q hq
  let s : I → I := fun t ↦ projIcc 0 1 zero_le_one (((t : ℝ) - a) / ((b : ℝ) - a))
  have hs : Continuous s := continuous_projIcc.comp (by fun_prop)
  have hsa : s a = 0 := by
    unfold s
    rw [sub_self, zero_div, projIcc_of_mem _ (show (0 : ℝ) ∈ Icc 0 1 from (0 : I).property)]
    rfl
  have hsb : ∀ t : I, b ≤ t → s t = 1 := by
    intro t ht
    unfold s
    rw [projIcc_of_right_le _ ((one_le_div (sub_pos.mpr (show (a : ℝ) < b from hab))).mpr
      (sub_le_sub (show (b : ℝ) ≤ t from ht) le_rfl))]
    rfl
  let H : Disk n × I → X := fun p ↦ if p.2 ≤ a then G p else K (p.1, s p.2)
  have hH : Continuous H := by
    apply G.continuous.if_le
      (K.continuous.comp (continuous_fst.prodMk (hs.comp continuous_snd)))
      continuous_snd continuous_const
    rintro ⟨v, t⟩ (rfl : t = a)
    change G (v, t) = K (v, s t)
    rw [hsa]
    exact (hK0 v).symm
  refine ⟨ContinuousMap.curry ⟨H, hH⟩, ?_, ?_, ?_⟩
  · intro v
    change H (v, 0) = _
    exact (ite_eq_left (show (0 : I) ≤ a from a.property.1)).trans (hG0 v)
  · intro v t ht
    change H (v, t) = _
    dsimp only [H]
    rw [ite_eq_right (not_le.mpr (hab.trans_le ht)), hsb t ht, hK1]
  · intro v hv
    ext t
    change H (v, t) = _
    dsimp only [H]
    split
    · exact hGS v hv t
    · next ht => exact (hKS v hv _).trans (he v hv t (le_of_not_ge ht)).symm

open RelCWComplex

variable [T2Space Y] [CWComplex (univ : Set Y)]

private abbrev Cell (Y : Type*) [TopologicalSpace Y] [CWComplex (univ : Set Y)] (n : ℕ) :=
  cell (univ : Set Y) n

private abbrev sk (Y : Type*) [TopologicalSpace Y] [T2Space Y] [CWComplex (univ : Set Y)]
    (n : ℕ) : Set Y := skeletonLT (univ : Set Y) n

private lemma sk_mono : Monotone (sk Y) := fun _ _ h ↦ skeletonLT_mono (Nat.cast_le.mpr h)

private def charMap {n : ℕ} (j : Cell Y n) : C(Disk n, Y) :=
  ⟨fun v ↦ RelCWComplex.map n j v.val, (RelCWComplex.continuousOn n j).domRestrict⟩

private lemma charMap_mem {n : ℕ} (j : Cell Y n) (v : Disk n) : charMap j v ∈ sk Y (n + 1) := by
  unfold sk
  rw [Nat.cast_add, Nat.cast_one]
  exact closedCell_subset_skeletonLT n j ⟨v.val, v.property, rfl⟩

private lemma charMap_rim {n : ℕ} (j : Cell Y n) {v : Disk n} (hv : v ∈ rim n) :
    charMap j v ∈ sk Y n :=
  cellFrontier_subset_skeletonLT n j ⟨v.val, hv, rfl⟩

private lemma closed_inter {Z : Type*} [TopologicalSpace Z] (F : Y → Z) {n : ℕ} (j : Cell Y n)
    (hc : Continuous (F ∘ charMap j)) {t : Set Z} (ht : IsClosed t) :
    IsClosed (F ⁻¹' t ∩ closedCell n j) := by
  have h : F ⁻¹' t ∩ closedCell n j = charMap j '' ((F ∘ charMap j) ⁻¹' t) := by
    ext y
    constructor
    · rintro ⟨hy, v, hv, rfl⟩
      exact ⟨⟨v, hv⟩, hy, rfl⟩
    · rintro ⟨v, hv, rfl⟩
      exact ⟨hv, v.val, v.property, rfl⟩
  rw [h]
  exact ((ht.preimage hc).isCompact.image (charMap j).continuous).isClosed

private lemma continuousOn_sk {Z : Type*} [TopologicalSpace Z] (F : Y → Z) (n : ℕ)
    (h : ∀ m, m < n → ∀ j : Cell Y m, Continuous (F ∘ charMap j)) :
    ContinuousOn F (sk Y n) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  refine ⟨F ⁻¹' t ∩ sk Y n, ?_, by simp⟩
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell (subset_univ _)
  intro m _ j
  by_cases hm : m < n
  · right
    have hsub : closedCell m j ⊆ sk Y n := by
      refine Subset.trans ?_ (sk_mono (Nat.succ_le_of_lt hm))
      unfold sk
      rw [Nat.cast_succ]
      exact closedCell_subset_skeletonLT m j
    rw [inter_assoc, inter_eq_self_of_subset_right hsub]
    exact closed_inter F j (h m hm j) ht
  · left
    exact (disjoint_skeletonLT_openCell (Nat.cast_le.mpr (le_of_not_gt hm))).mono_left
      inter_subset_right

private structure Stage (f : C(Y, X)) (x : X) (n : ℕ) where
  F : Y → C(I, X)
  time : I
  lt : time < 1
  cont : ContinuousOn F (sk Y n)
  start : ∀ y ∈ sk Y n, F y 0 = f y
  stop : ∀ y ∈ sk Y n, ∀ t, time ≤ t → F y t = x

variable {f : C(Y, X)} {x : X} {n : ℕ}

private lemma extend_cells (s : Stage f x n) (H : ∀ _ : Cell Y n, C(Disk n, C(I, X)))
    (hH : ∀ j, ∀ v ∈ rim n, H j v = s.F (charMap j v)) :
    ∃ F : Y → C(I, X), EqOn F s.F (sk Y n) ∧ ∀ j v, F (charMap j v) = H j v := by
  classical
  let rep := fun y : Y ↦ ∃ j : Cell Y n, ∃ v : Disk n, v.val ∈ ball 0 1 ∧ charMap j v = y
  let F : Y → C(I, X) := fun y ↦
    if h : rep y then H h.choose h.choose_spec.choose else s.F y
  have hsk : EqOn F s.F (sk Y n) := by
    intro y hy
    have hn : ¬ rep y := by
      rintro ⟨j, v, hv, rfl⟩
      exact Set.disjoint_left.mp (disjoint_skeletonLT_openCell (j := j) le_rfl) hy
        ⟨v.val, hv, rfl⟩
    exact dite_eq_right hn
  refine ⟨F, hsk, ?_⟩
  intro j v
  by_cases hv : v.val ∈ ball 0 1
  · have he : rep (charMap j v) := ⟨j, v, hv, rfl⟩
    unfold F
    rw [dite_eq_left he]
    suffices ∀ i : Cell Y n, ∀ w : Disk n, w.val ∈ ball 0 1 → charMap i w = charMap j v →
        H i w = H j v from this _ _ he.choose_spec.choose_spec.1 he.choose_spec.choose_spec.2
    intro i w hw heq
    have hji : i = j := by
      have h := eq_of_not_disjoint_openCell (j := i) (i := j)
        (Set.not_disjoint_iff.mpr ⟨charMap j v, ⟨w.val, hw, heq⟩, ⟨v.val, hv, rfl⟩⟩)
      simpa only [Sigma.mk.injEq, heq_eq_eq, true_and] using h
    subst i
    have hwv : w = v := Subtype.ext ((RelCWComplex.map n j).injOn
      (by rw [source_eq]; exact hw) (by rw [source_eq]; exact hv) heq)
    rw [hwv]
  · have hvs : v ∈ rim n := by
      change v.val ∈ sphere (0 : Fin n → ℝ) 1
      apply mem_sphere.mpr
      exact le_antisymm (mem_closedBall.mp v.property) (not_lt.mp (mt mem_ball.mpr hv))
    exact (hsk (charMap_rim j hvs)).trans (hH j v hvs).symm

private lemma sk_succ (y : Y) (hy : y ∈ sk Y (n + 1)) :
    y ∈ sk Y n ∨ ∃ j : Cell Y n, ∃ v, charMap j v = y := by
  unfold sk at hy
  rw [Nat.cast_succ, ← skeletonLT_union_iUnion_closedCell_eq_skeletonLT_succ] at hy
  rcases hy with hy | hy
  · exact Or.inl hy
  obtain ⟨j, v, hv, he⟩ := mem_iUnion.mp hy
  exact Or.inr ⟨j, ⟨v, hv⟩, he⟩

private lemma advance (s : Stage f x n) (h : Subsingleton (HomotopyGroup.Pi n X x)) :
    ∃ s' : Stage f x (n + 1), EqOn s'.F s.F (sk Y n) := by
  obtain ⟨b, hab, hb⟩ := exists_between s.lt
  have cell_step (j : Cell Y n) :=
    fill_disk x h (f.comp (charMap j)) (s.F ∘ charMap j) s.time b hab
      (s.cont.comp (charMap j).continuous.continuousOn (fun _ hv ↦ charMap_rim j hv))
      (fun _ hv ↦ s.start _ (charMap_rim j hv)) (fun _ hv ↦ s.stop _ (charMap_rim j hv))
  choose H hH₀ hH₁ hH using cell_step
  obtain ⟨F, hF, hFH⟩ := extend_cells s H hH
  refine ⟨⟨F, b, hb, ?_, ?_, ?_⟩, hF⟩
  · apply continuousOn_sk
    intro m hm j
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with hmn | rfl
    · exact (s.cont.congr hF).comp_continuous (charMap j).continuous fun v ↦
        sk_mono hmn (charMap_mem j v)
    · exact (show F ∘ charMap j = H j from funext (hFH j)).symm ▸ (H j).continuous
  · intro y hy
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy, s.start y hy]
    · rw [hFH]
      exact hH₀ j v
  · intro y hy t ht
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.stop y hy t (hab.le.trans ht)
    · rw [hFH]
      exact hH₁ j v t ht

private def stages (f : C(Y, X)) (x : X) (h : ∀ m, Subsingleton (HomotopyGroup.Pi m X x)) :
    ∀ n, Stage f x n
  | 0 => by
    have he : sk Y 0 = ∅ := by unfold sk; rw [Nat.cast_zero, CWComplex.skeletonLT_zero_eq_empty]
    exact ⟨fun _ ↦ ContinuousMap.const _ x, 0, zero_lt_one,
      by simp [he], by simp [he], by simp [he]⟩
  | n + 1 => (advance (stages f x h n) (h n)).choose

private lemma compatible (h : ∀ m, Subsingleton (HomotopyGroup.Pi m X x)) {m : ℕ} (hm : n ≤ m) :
    EqOn (stages f x h m).F (stages f x h n).F (sk Y n) := by
  induction m, hm using Nat.le_induction with
  | base => exact fun _ _ ↦ rfl
  | succ m hm ih =>
    intro y hy
    rw [stages]
    exact ((advance (stages f x h m) (h m)).choose_spec (sk_mono hm hy)).trans (ih hy)

private lemma null (f : C(Y, X)) (x : X) (h : ∀ m, Subsingleton (HomotopyGroup.Pi m X x)) :
    f.Homotopic (ContinuousMap.const _ x) := by
  have hex : ∀ y : Y, ∃ n, y ∈ sk Y n := by
    intro y
    apply mem_iUnion.mp
    unfold sk
    rw [iUnion_skeletonLT_eq_complex]
    exact mem_univ _
  choose k hk using hex
  let S := stages f x h
  let F : Y → C(I, X) := fun y ↦ (S (k y)).F y
  have hF (m : ℕ) : EqOn F (S m).F (sk Y m) := by
    intro y hy
    rcases le_total m (k y) with hmk | hkm
    · exact compatible h hmk hy
    · exact (compatible h hkm (hk y)).symm
  have hc : Continuous F := by
    rw [continuous_iff_isClosed]
    intro t ht
    rw [CWComplex.closed univ _ (subset_univ _)]
    intro m j
    exact closed_inter F j (((S (m + 1)).cont.congr (hF _)).comp_continuous
      (charMap j).continuous (charMap_mem j)) ht
  refine ⟨{
    toContinuousMap := ⟨fun p ↦ F p.2 p.1, (hc.comp continuous_snd).eval continuous_fst⟩
    map_zero_left := fun y ↦ (S _).start _ (hk y)
    map_one_left := fun y ↦ (S _).stop _ (hk y) 1 (S (k y)).lt.le }⟩

end WeakContraction

/-- Every map from a CW complex to a simply connected aspherical space is nullhomotopic,
with any chosen endpoint. -/
theorem cw_nullhomotopic_of_simplyConnected_aspherical {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [hcw : CWComplexSpace Y] [SimplyConnectedSpace X]
    [ha : AsphericalSpace X] (f : C(Y, X)) (x : X) :
    f.Homotopic (ContinuousMap.const _ x) := by
  let := hcw.t2
  let := hcw.cw.some
  apply WeakContraction.null f x
  intro n
  match n with
  | 0 => exact HomotopyGroup.pi0EquivZerothHomotopy.subsingleton
  | 1 => exact HomotopyGroup.pi1EquivFundamentalGroup.subsingleton
  | n + 2 => exact ha.out x _ (by omega)

/-- A simply connected aspherical CW complex is contractible. -/
theorem cw_simplyConnected_aspherical_contractible {X : Type*} [TopologicalSpace X]
    [CWComplexSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] : ContractibleSpace X := by
  rw [contractible_iff_id_nullhomotopic]
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact ⟨x, cw_nullhomotopic_of_simplyConnected_aspherical (ContinuousMap.id X) x⟩

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWCoverEulerMV
section _Consolidated_002

/-!
# Additivity of Euler characteristic

The partial alternating sum in Mayer–Vietoris has a single correction term,
the signed rank of the connecting homomorphism from the next higher degree.
It vanishes once the intersection has no homology in that degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Module

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {z : ℤ}

/-- Alternating sum of Betti numbers up to and including degree `n`. -/
def partialEuler (K : Type) [Field K] (X : Type*) [TopologicalSpace X] (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1), (-1 : ℤ) ^ k * (finrank K (SingularHomology K X k) : ℤ)

/-- The homology of `X` over `K` is finite-dimensional in total, with Euler
characteristic `z`. -/
structure HasEulerOver (K : Type) [Field K] (X : Type*) [TopologicalSpace X] (z : ℤ) : Prop where
  /-- Finite Betti numbers in every degree. -/
  finite : ∀ n : ℕ, Module.Finite K (SingularHomology K X n)
  /-- Vanishing beyond some dimension. -/
  bounded : ∀ᶠ n in atTop, Subsingleton (SingularHomology K X n)
  /-- Stable alternating sum. -/
  value : ∀ᶠ n in atTop, partialEuler K X n = z

namespace HasEulerOver

variable {K : Type} [Field K]

universe u

theorem unique {w : ℤ} (h : HasEulerOver K X z) (k : HasEulerOver K X w) : z = w := by
  obtain ⟨_, hz, hw⟩ := (h.value.and k.value).exists
  exact hz.symm.trans hw

theorem of_equiv (e : ∀ n : ℕ, SingularHomology K X n ≃ₗ[K] SingularHomology K Y n)
    (h : HasEulerOver K Y z) : HasEulerOver K X z where
  finite n := by
    have := h.finite n
    exact Module.Finite.equiv (e n).symm
  bounded := h.bounded.mono fun n hn ↦ (e n).toEquiv.subsingleton
  value := h.value.mono fun n hn ↦ by
    rw [← hn]
    exact Finset.sum_congr rfl fun k _ ↦ by rw [(e k).finrank_eq]

theorem of_homeomorph (e : X ≃ₜ Y) (h : HasEulerOver K Y z) : HasEulerOver K X z :=
  of_equiv (Homeomorph.singularHomologyEquiv K e) h

theorem of_zero_higher (h0 : Module.Finite K (SingularHomology K X 0))
    (hz : (finrank K (SingularHomology K X 0) : ℤ) = z)
    (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology K X n)) : HasEulerOver K X z where
  finite n := by
    cases n with
    | zero => exact h0
    | succ n =>
      have := h _ (Nat.succ_pos n)
      exact module_finite_of_subsingleton
  bounded := (eventually_ge_atTop 1).mono h
  value := Eventually.of_forall fun n ↦ by
    induction n with
    | zero => simp only [partialEuler, zero_add, Finset.range_one, Int.reduceNeg,
        Finset.sum_singleton, pow_zero, hz, one_mul]
    | succ n ih =>
      have := h _ (Nat.succ_pos n)
      unfold partialEuler at *
      rw [Finset.sum_range_succ, ih]
      simp only [Int.reduceNeg, finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero,
          add_zero]

theorem of_acyclic [h : RationallyAcyclicSpace X] : HasEulerOver ℚ X 1 := by
  have := h.pathConnected
  let e := TopologyByExample.pathConnectedSingularHomologyZeroEquiv ℚ (X := X)
  exact of_zero_higher (Module.Finite.equiv e.symm) (by rw [e.finrank_eq]; simp) h.vanish

open AlgebraicTopology CategoryTheory in
theorem of_discrete {Z : Type u} [TopologicalSpace Z] [DiscreteTopology Z] [Finite Z] :
    HasEulerOver K Z (Nat.card Z) := by
  classical
  let := Fintype.ofFinite Z
  let e : SingularHomology K Z 0 ≃ₗ[K] (Z → ULift.{u} K) :=
    (singularHomologyFunctorZeroOfTotallyDisconnectedSpace (ModuleCat.{u} K)
      (ModuleCat.of K (ULift.{u} K)) (TopCat.of Z) ≪≫
      ModuleCat.coprodIsoDirectSum _).toLinearEquiv.trans
        (DirectSum.linearEquivFunOnFintype K Z (fun _ ↦ ULift.{u} K))
  let g : SingularHomology K Z 0 ≃ₗ[K] (Z → K) :=
    e.trans (LinearEquiv.piCongrRight fun _ ↦ ULift.moduleEquiv)
  refine of_zero_higher (Module.Finite.equiv g.symm) ?_
    (fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton K hn)
  rw [g.finrank_eq, finrank_pi, Nat.card_eq_fintype_card]

section Union

variable {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)

private lemma rank_exact {A B C : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] [Module K A] [Module K B] [Module K C] [Module.Finite K B]
    {f : A →ₗ[K] B} {g : B →ₗ[K] C} (h : Function.Exact f g) :
    finrank K (LinearMap.range g) + finrank K (LinearMap.range f) = finrank K B := by
  have he : LinearMap.ker g = LinearMap.range f := by ext x; exact h x
  rw [← he, g.finrank_range_add_finrank_ker]

include hu hv hc in
private lemma sum_formula
    (fU : ∀ n, Module.Finite K (SingularHomology K U n))
    (fV : ∀ n, Module.Finite K (SingularHomology K V n))
    (fI : ∀ n, Module.Finite K (SingularHomology K (U ∩ V : Set X) n))
    (fX : ∀ n, Module.Finite K (SingularHomology K X n)) (n : ℕ) :
    partialEuler K X n = partialEuler K U n + partialEuler K V n -
      partialEuler K (U ∩ V : Set X) n + (-1 : ℤ) ^ n *
      (finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc n)) : ℤ) := by
  have h (m : ℕ) :
      (finrank K (SingularHomology K U m) : ℤ) + finrank K (SingularHomology K V m) -
        finrank K (SingularHomology K (U ∩ V : Set X) m) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc m)) =
        finrank K (LinearMap.range (mayerVietorisOut K U V m)) := by
    have := fU m
    have := fV m
    have := fI m
    have := module_finite_prod (R := K) (A₁ := SingularHomology K U m)
      (A₂ := SingularHomology K V m)
    have hl := rank_exact (mayerVietoris_exact_left K hu hv hc m)
    have hm := rank_exact (mayerVietoris_exact_mid K hu hv hc m)
    rw [finrank_prod] at hm
    omega
  induction n with
  | zero =>
    have hh := h 0
    rw [LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero K hu hv hc),
      finrank_top] at hh
    simpa only [partialEuler, zero_add, Finset.range_one, Int.reduceNeg, Finset.sum_singleton,
        pow_zero, one_mul, Nat.reduceAdd] using hh.symm
  | succ n ih =>
    have := fX (n + 1)
    have hr := rank_exact (mayerVietoris_exact_right K hu hv hc n)
    have hn := h (n + 1)
    have he : (finrank K (SingularHomology K X (n + 1)) : ℤ) =
        finrank K (SingularHomology K U (n + 1)) +
        (finrank K (SingularHomology K V (n + 1)) : ℤ) -
        finrank K (SingularHomology K (U ∩ V : Set X) (n + 1)) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc (n + 1))) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc n)) := by omega
    unfold partialEuler at ih ⊢
    simp only [Finset.sum_range_succ _ (n + 1), ih, he, pow_succ]
    ring

include hu hv hc in
/-- Mayer–Vietoris additivity for two open sets with finite total homology. -/
theorem union {a b c : ℤ} (hU : HasEulerOver K U a) (hV : HasEulerOver K V b)
    (hI : HasEulerOver K (U ∩ V : Set X) c) : HasEulerOver K X (a + b - c) := by
  have hX : ∀ n, Module.Finite K (SingularHomology K X n) := by
    intro n
    have := hU.finite n
    have := hV.finite n
    cases n with
    | zero => exact module_finite_prod_surjective _ (mayerVietoris_surjective_zero K hu hv hc)
    | succ n =>
      have := hI.finite n
      exact module_finite_prod_exact _ _ (mayerVietoris_exact_right K hu hv hc n)
  refine ⟨hX, ?_, ?_⟩
  · obtain ⟨m, hm⟩ := eventually_atTop.1 hI.bounded
    filter_upwards [hU.bounded, hV.bounded, eventually_gt_atTop m] with n hn hn' hs
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have := hm k (by omega)
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨w, hw⟩ := (mayerVietoris_exact_right K hu hv hc k (x - y)).mp
      (Subsingleton.elim _ _)
    rw [Subsingleton.elim w 0, map_zero] at hw
    exact sub_eq_zero.mp hw.symm
  · filter_upwards [hU.value, hV.value, hI.value, hI.bounded] with n ha hb hd hn
    rw [sum_formula hu hv hc hU.finite hV.finite hI.finite hX n, ha, hb, hd]
    rw [Module.finrank_zero_of_subsingleton]
    simp only [Int.reduceNeg, CharP.cast_eq_zero, mul_zero, add_zero]

end Union

end HasEulerOver

/-- Euler characteristic computed with rational coefficients. -/
abbrev HasEuler := HasEulerOver ℚ

end TopologyByExample.CWComplexes

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWCoverEulerPull
section _Consolidated_003

/-!
# Homotopy invariance for pullbacks of coverings

Precomposing a classifying map with a homotopy equivalence does not alter the
Euler characteristic of its pullback covering. We lift the two homotopies
separately and get injections in homology in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes.CoverEuler

universe u v w

variable {K : Type} [Field K]

private def Embeds (K : Type) [Field K] (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] : Prop :=
  ∀ n, ∃ f : SingularHomology K X n →ₗ[K] SingularHomology K Y n, Function.Injective f

private theorem dominates {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (a : C(X, Y)) (b : C(Y, X)) (h : (ContinuousMap.id X).Homotopic (b.comp a)) :
    Embeds K X Y := by
  intro n
  refine ⟨(singularHomologyMap K a n).hom, fun x y hxy ↦ ?_⟩
  have he := singularHomologyMap_congr_homotopic K h n
  rw [singularHomologyMap_id, singularHomologyMap_comp] at he
  change (𝟙 (SingularHomology K X n)) x = (𝟙 (SingularHomology K X n)) y
  rw [he]
  exact congrArg (singularHomologyMap K b n) hxy

/-- Pullback of `p` along `f`. -/
abbrev Pull {E B X : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (p : E → B) (f : C(X, B)) := {z : X × E // f z.1 = p z.2}

variable {B : Type*} [TopologicalSpace B]

private theorem forward {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (f : C(X, B)) :
    Embeds K (Pull p f) (Pull p (f.comp e.invFun)) := by
  obtain ⟨H⟩ := e.left_inv
  let F : C(I × Pull p f, B) := ⟨fun z ↦ f (H.symm (z.1, z.2.val.1)), by fun_prop⟩
  let g : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have h0 (z : Pull p f) : F (0, z) = p (g z) :=
    (congrArg f (H.symm.map_zero_left z.val.1)).trans z.property
  let L := hp.liftHomotopy F g h0
  have hL (t : I) (z : Pull p f) : f (H.symm (t, z.val.1)) = p (L (t, z)) :=
    (congrFun (hp.liftHomotopy_lifts F g h0) (t, z)).symm
  let a : C(Pull p f, Pull p (f.comp e.invFun)) :=
    ⟨fun z ↦ ⟨(e z.val.1, L (1, z)), (congrArg f (H.symm.map_one_left z.val.1)).symm.trans
      (hL 1 z)⟩, by fun_prop⟩
  let b : C(Pull p (f.comp e.invFun), Pull p f) :=
    ⟨fun z ↦ ⟨(e.invFun z.val.1, z.val.2), z.property⟩, by fun_prop⟩
  refine dominates a b ⟨?_⟩
  exact {
    toFun := fun z ↦ ⟨(H.symm (z.1, z.2.val.1), L z), hL z.1 z.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_zero_left z.val.1)
      (hp.liftHomotopy_zero F g h0 z))
    map_one_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_one_left z.val.1) rfl) }

private theorem homotopic {E : Type u} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} [TopologicalSpace X]
    {f g : C(X, B)} (h : f.Homotopic g) :
    Embeds K (Pull p f) (Pull p g) := by
  obtain ⟨H⟩ := h
  let F : C(I × Pull p f, B) := ⟨fun a ↦ H (a.1, a.2.val.1), by fun_prop⟩
  let G : C(I × Pull p g, B) := ⟨fun a ↦ H.symm (a.1, a.2.val.1), by fun_prop⟩
  let a : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  let b : C(Pull p g, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have hf (z : Pull p f) : F (0, z) = p (a z) := (H.map_zero_left _).trans z.property
  have hg (z : Pull p g) : G (0, z) = p (b z) := (H.symm.map_zero_left _).trans z.property
  let L := hp.liftHomotopy F a hf
  let M := hp.liftHomotopy G b hg
  have hl (t : I) (z : Pull p f) : p (L (t, z)) = H (t, z.val.1) :=
    congrFun (hp.liftHomotopy_lifts F a hf) (t, z)
  have hm (t : I) (z : Pull p g) : p (M (t, z)) = H (unitInterval.symm t, z.val.1) :=
    congrFun (hp.liftHomotopy_lifts G b hg) (t, z)
  let A : C(Pull p f, Pull p g) :=
    ⟨fun z ↦ ⟨(z.val.1, L (1, z)), ((hl 1 z).trans (H.map_one_left _)).symm⟩, by fun_prop⟩
  let D : C(Pull p g, Pull p f) :=
    ⟨fun z ↦ ⟨(z.val.1, M (1, z)), ((hm 1 z).trans (H.symm.map_one_left _)).symm⟩,
      by fun_prop⟩
  refine dominates A D ?_
  have hDA : D.comp A = ContinuousMap.id _ := by
    apply ContinuousMap.ext
    intro z
    have he : (fun t : I ↦ M (t, A z)) = fun t ↦ L (unitInterval.symm t, z) := by
      refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun t ↦ ?_) 0 ?_
      · exact (hm t (A z)).trans (hl _ z).symm
      · rw [unitInterval.symm_zero]
        exact hp.liftHomotopy_zero G b hg (A z)
    apply Subtype.ext
    refine Prod.ext rfl ?_
    change M (1, A z) = z.val.2
    have h1 := congrFun he 1
    rw [unitInterval.symm_one] at h1
    exact h1.trans (hp.liftHomotopy_zero F a hf z)
  rw [hDA]

/-- Pullback along a homotopy equivalence preserves finite Euler characteristic. -/
theorem transfer {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (f : C(X, B)) {z : ℤ}
    (h : HasEulerOver K (Pull p (f.comp e.invFun)) z) : HasEulerOver K (Pull p f) z := by
  classical
  apply HasEulerOver.of_equiv _ h
  intro n
  apply Classical.choice
  have := h.finite n
  obtain ⟨a, ha⟩ := forward.{u,v,w,_} (K := K) hp e f n
  obtain ⟨b, hb⟩ := forward.{u,w,v,_} (K := K) hp e.symm (f.comp e.invFun) n
  have H : ((f.comp e.invFun).comp e.toFun).Homotopic f :=
    ContinuousMap.Homotopic.comp (.refl f) e.left_inv
  obtain ⟨c, hc⟩ := homotopic (K := K) hp H n
  have hi : Function.Injective (a.comp (c.comp b)) := ha.comp (hc.comp hb)
  have hs := LinearMap.surjective_of_injective hi
  exact ⟨LinearEquiv.ofBijective a ⟨ha, fun x ↦ by
    obtain ⟨y, hy⟩ := hs x
    exact ⟨c (b y), hy⟩⟩⟩

end TopologyByExample.CWComplexes.CoverEuler

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWCoverEuler
section _Consolidated_004

/-!
# Euler characteristic of finite coverings of compact CW complexes

For a fixed target, we compute the Euler characteristic of every pullback of
every finite covering. The calculation starts with finite discrete sets, passes
through binary open covers by Mayer–Vietoris and is invariant under homotopy
equivalence. Peeling the cells one at a time reduces the result to these cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes
namespace CoverEuler

universe u v w

private def Good (B : Type u) [TopologicalSpace B] (X : Type v) [TopologicalSpace X] : Prop :=
  ∃ z : ℤ, ∀ {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B} {d : ℕ},
    IsCoveringMap p → (∀ b, Nonempty (↥(p ⁻¹' {b}) ≃ Fin d)) →
      ∀ f : C(X, B), HasEulerOver K (Pull p f) (d * z)

private theorem equiv {B : Type (max u v w)} [TopologicalSpace B]
    {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (hy : Good B Y) : Good B X := by
  obtain ⟨z, h⟩ := hy
  exact ⟨z, by
    intro K tK E tE p d hp hd f
    exact transfer.{u,v,w,_} hp e f (h hp hd _)⟩

variable {B : Type u} [TopologicalSpace B]

private theorem discrete (X : Type v) [TopologicalSpace X]
    [DiscreteTopology X] [Finite X] : Good B X := by
  classical
  refine ⟨Nat.card X, ?_⟩
  intro K tK E tE p d hp hd f
  have : DiscreteTopology (Pull p f) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
    have := (hp (p z.val.2)).discreteTopology_fiber
    let y : ↥(p ⁻¹' {p z.val.2}) := ⟨z.val.2, rfl⟩
    obtain ⟨V, hV, hye⟩ := isOpen_induced_iff.mp (isOpen_discrete ({y} : Set (p ⁻¹' {p z.val.2})))
    have heq : ({z} : Set (Pull p f)) = Subtype.val ⁻¹' (({z.val.1} : Set X) ×ˢ V) := by
      ext w
      constructor
      · rintro (rfl : w = z)
        exact ⟨rfl, show y ∈ Subtype.val ⁻¹' V by rw [hye]; exact rfl⟩
      · rintro ⟨hx, hy⟩
        change w.val.1 = z.val.1 at hx
        have h : p w.val.2 = p z.val.2 := w.property.symm.trans ((congrArg f hx).trans z.property)
        have hy' : (⟨w.val.2, h⟩ : ↥(p ⁻¹' {p z.val.2})) ∈ Subtype.val ⁻¹' V := hy
        rw [hye] at hy'
        exact Subtype.ext (Prod.ext hx (congrArg Subtype.val (show _ = y from hy')))
    rw [heq]
    exact ((isOpen_discrete _).prod hV).preimage continuous_subtypeVal
  let e (x : X) := (hd (f x)).some
  let t : Pull p f ≃ X × Fin d :=
    { toFun := fun z ↦ (z.val.1, e z.val.1 ⟨z.val.2, z.property.symm⟩)
      invFun := fun z ↦ ⟨(z.1, ((e z.1).symm z.2).val),
        Eq.symm ((e z.1).symm z.2).property⟩
      left_inv := fun z ↦ by
        apply Subtype.ext
        refine Prod.ext rfl ?_
        exact congrArg (fun a : ↥(p ⁻¹' {f z.val.1}) ↦ a.val)
          ((e z.val.1).symm_apply_apply _)
      right_inv := fun z ↦ Prod.ext rfl ((e z.1).apply_symm_apply _) }
  have : Finite (Pull p f) := Finite.of_equiv _ t.symm
  have he : (Nat.card (Pull p f) : ℤ) = d * (Nat.card X : ℤ) := by
    rw [Nat.card_congr t, Nat.card_prod, Nat.card_fin, Nat.cast_mul, mul_comm]
  rw [← he]
  exact HasEulerOver.of_discrete

private theorem contractible {B : Type (max u v)} [TopologicalSpace B] (X : Type v)
    [TopologicalSpace X] [ContractibleSpace X] : Good B X := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{v+1}
  exact equiv.{u,v,v} e (discrete _)

private theorem restrict {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B}
    {X : Type v} [TopologicalSpace X] (f : C(X, B)) (U : Set X) {z : ℤ}
    (h : ∀ g : C(U, B), HasEulerOver K (Pull p g) z) :
    HasEulerOver K ((fun z : Pull p f ↦ z.val.1) ⁻¹' U : Set (Pull p f)) z := by
  let g := f.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))
  let e : ↥((fun z : Pull p f ↦ z.val.1) ⁻¹' U) ≃ₜ Pull p g :=
    { toFun := fun z ↦ ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩
      invFun := fun z ↦ ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact HasEulerOver.of_homeomorph e (h g)

private theorem union {X : Type v} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hu' : Good B U) (hv' : Good B V) (hi : Good B (U ∩ V : Set X)) : Good B X := by
  obtain ⟨a, ha⟩ := hu'
  obtain ⟨b, hb⟩ := hv'
  obtain ⟨c, hc'⟩ := hi
  refine ⟨a + b - c, ?_⟩
  intro K tK E tE p d hp hd f
  let π : Pull p f → X := fun z ↦ z.val.1
  have hπ : Continuous π := by unfold π; fun_prop
  have hcov : π ⁻¹' U ∪ π ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  rw [mul_sub, mul_add]
  exact HasEulerOver.union (hu.preimage hπ) (hv.preimage hπ) hcov
    (restrict (K := K) f U (ha hp hd)) (restrict (K := K) f V (hb hp hd))
    (restrict f (U ∩ V) (hc' hp hd))

private theorem sphere (k : ℕ) : Good B (EuclSphere k) := by
  induction k with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    have : Finite (EuclSphere 0) := Finite.of_equiv Bool euclSphereZeroHomeomorphBool.symm.toEquiv
    exact discrete _
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (contractible.{u,0} _) (contractible.{u,0} _)
      (equiv.{u,0,0} (euclSphereInterHomotopyEquiv k) ih)

private theorem attach {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) (hA : Good B A) : Good B Y := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible.{u,u} (B := B) (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := by
      have hc : IsClosed (Aᶜ : Set Y) := by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton
      simpa only [compl_compl] using hc.isOpen_compl
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (discrete _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    refine union isClosed_singleton.isOpen_compl hv hc
      (equiv.{u,u,u} ca.puncturedHomotopyEquiv hA) hg ?_
    let e := ca.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)
    exact equiv.{u,u,0} e (sphere k)

private theorem compactCW (X : Type u) [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] : Good B X := by
  classical
  have := h.t2
  let hCW := h.cw.some
  let : Topology.CWComplex (univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good B (cells S) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact discrete _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      apply attach ca
      exact equiv.{u,u,u} (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv
        (ih _ (Finset.erase_ssubset hcs) hclosed)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, hCW.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact equiv.{u,u,u} e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

private theorem identity {K : Type} [Field K] {E : Type u} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {z : ℤ} (h : HasEulerOver K (Pull p (ContinuousMap.id B)) z) :
    HasEulerOver K E z := by
  let e : E ≃ₜ Pull p (ContinuousMap.id B) :=
    { toFun := fun z ↦ ⟨(p z, z), rfl⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.symm rfl)
      continuous_toFun := (hp.continuous.prodMk continuous_id).subtype_mk _
      continuous_invFun := by fun_prop }
  exact HasEulerOver.of_homeomorph e h

end CoverEuler

open CoverEuler

universe u

/-- Euler characteristic is independent of the coefficient field and multiplies by
the number of sheets in every finite covering of a compact CW complex. -/
theorem covering_compact_cw_euler_all (X : Type u) [TopologicalSpace X] [hX : CWComplexSpace X]
    [CompactSpace X] : ∃ z : ℤ, ∀ (K : Type) [Field K], HasEulerOver K X z ∧
      ∀ {E : Type u} [TopologicalSpace E] {p : E → X} {d : ℕ}, IsCoveringMap p →
        (∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) → HasEulerOver K E (d * z) := by
  have := hX.t2
  have hid : IsCoveringMap (id : X → X) :=
    isLocalHomeomorph_iff_isCoveringMap.mp (Homeomorph.refl X).isLocalHomeomorph
  have h1 (x : X) : Nonempty (↥((id : X → X) ⁻¹' {x}) ≃ Fin 1) := by
    have : Unique ↥((id : X → X) ⁻¹' {x}) :=
      ⟨⟨⟨x, rfl⟩⟩, fun z ↦ Subtype.ext z.property⟩
    exact ⟨Equiv.ofUnique _ _⟩
  obtain ⟨z, hz⟩ := compactCW (B := X) X
  refine ⟨z, fun K _ ↦ ⟨?_, fun hp hd ↦ identity hp (hz hp hd (ContinuousMap.id X))⟩⟩
  simpa only [Nat.cast_one, one_mul] using identity hid (hz (K := K) hid h1 (ContinuousMap.id X))

/-- A compact CW complex has finite total homology over every field, with Euler
characteristic independent of the coefficient field. -/
theorem cw_compact_hasEuler_all (X : Type u) [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] : ∃ z : ℤ, ∀ (K : Type) [Field K], HasEulerOver K X z := by
  obtain ⟨z, hz⟩ := covering_compact_cw_euler_all X
  exact ⟨z, fun K _ ↦ (hz K).1⟩

/-- A finite covering of a compact CW complex multiplies rational Euler characteristic
by the number of sheets. The covering space need not come equipped with a CW structure. -/
theorem covering_compact_cw_euler {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] {p : E → X} (hp : IsCoveringMap p) {d : ℕ}
    (hd : ∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) :
    ∃ z : ℤ, HasEuler X z ∧ HasEuler E (d * z) := by
  obtain ⟨z, hz⟩ := covering_compact_cw_euler_all X
  exact ⟨z, (hz ℚ).1, (hz ℚ).2 hp hd⟩

/-- If a rationally acyclic compact CW complex and a finite covering space
are both rationally acyclic, the covering has one sheet. -/
theorem covering_acyclic_card_one {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [RationallyAcyclicSpace X] [RationallyAcyclicSpace E]
    {p : E → X} (hp : IsCoveringMap p) {d : ℕ}
    (hd : ∀ x, Nonempty (↥(p ⁻¹' {x}) ≃ Fin d)) : d = 1 := by
  obtain ⟨z, h, k⟩ := covering_compact_cw_euler hp hd
  have := k.unique HasEulerOver.of_acyclic
  rw [h.unique HasEulerOver.of_acyclic, mul_one] at this
  exact_mod_cast this

end TopologyByExample.CWComplexes

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWLocalContraction
section _Consolidated_005

/-!
# Uniform local contractibility of compact metrizable CW complexes

At an attaching point the radial deformation fixes the point at every time.
Compactness of the time interval gives a neighbourhood whose entire deformation
lies in any prescribed larger neighbourhood. Follow the deformation with a
local contraction in the previous subcomplex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def LocalContractionAt (x : X) : Prop :=
  ∀ U : Set X, U ∈ 𝓝 x → ∃ (V : Set X) (hVU : V ⊆ U),
    V ∈ 𝓝 x ∧ (ContinuousMap.inclusion hVU).Nullhomotopic

private lemma contraction_embedding {f : X → Y} (hf : IsOpenEmbedding f)
    {x : X} (h : LocalContractionAt x) : LocalContractionAt (f x) := by
  intro U hu
  obtain ⟨V, hVU, hv, hc⟩ := h (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hu)
  have hsub : f '' V ⊆ U := image_subset_iff.mpr hVU
  refine ⟨f '' V, hsub, ?_, ?_⟩
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
    exact Filter.mem_of_superset ((hf.isOpenMap W ho).mem_nhds (mem_image_of_mem _ hx))
      (image_mono hw)
  · let e := hf.toIsEmbedding.homeomorphImage V
    let g : C((f ⁻¹' U : Set X), U) :=
      ⟨fun a ↦ ⟨f a.val, a.property⟩, (hf.continuous.comp continuous_subtypeVal).subtype_mk _⟩
    have heq : ContinuousMap.inclusion hsub =
        g.comp ((ContinuousMap.inclusion hVU).comp e.symm.toContinuousMap) := by
      apply ContinuousMap.ext
      intro a
      exact Subtype.ext (congrArg (fun y : f '' V ↦ y.val) (e.apply_symm_apply a).symm)
    rw [heq]
    exact (hc.comp_left _).comp_right _

private lemma contraction_equiv (e : X ≃ₜ Y) (h : LocallyContractibleSpace Y) :
    LocallyContractibleSpace X := by
  intro x
  simpa only [LocalContractionAt, e.symm_apply_apply] using
    (contraction_embedding e.symm.isOpenEmbedding (x := e x) (h (e x)))

private lemma contraction_fixed {f : C(X, Y)} {r : C(Y, X)}
    (H : C(I × Y, Y)) (h0 : ∀ y, H (0, y) = y) (h1 : ∀ y, H (1, y) = f (r y))
    (x : X) (hr : r (f x) = x) (hfix : ∀ t, H (t, f x) = f x)
    (h : LocalContractionAt x) : LocalContractionAt (f x) := by
  intro U hu
  obtain ⟨W, hw, hn, hc⟩ := h (f ⁻¹' U) (f.continuous.continuousAt.preimage_mem_nhds hu)
  have ht : univ ×ˢ {f x} ⊆ H ⁻¹' interior U := by
    rintro ⟨t, y⟩ ⟨_, hy⟩
    change y = f x at hy
    change H (t, y) ∈ interior U
    rw [hy, hfix]
    exact mem_interior_iff_mem_nhds.mpr hu
  obtain ⟨T, V, _, ho, hT, hV, hTV⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (isOpen_interior.preimage H.continuous) ht
  let S := V ∩ r ⁻¹' W
  have hs : S ∈ 𝓝 (f x) := Filter.inter_mem (ho.mem_nhds (hV rfl))
    (r.continuous.continuousAt.preimage_mem_nhds (hr.symm ▸ hn))
  have hH (t : I) (y : S) : H (t, y) ∈ U :=
    interior_subset (hTV (a := (t, y.val)) ⟨hT (mem_univ _), y.property.1⟩)
  have hsub : S ⊆ U := fun y hy ↦ h0 y ▸ hH 0 ⟨y, hy⟩
  let a : C(S, W) :=
    ⟨fun y ↦ ⟨r y.val, y.property.2⟩, (r.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let b : C((f ⁻¹' U : Set X), U) :=
    ⟨fun y ↦ ⟨f y.val, y.property⟩, (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨z, hz⟩ := (hc.comp_left a).comp_right b
  refine ⟨S, hsub, hs, z, ContinuousMap.Homotopic.trans ?_ hz⟩
  exact ⟨{
    toFun := fun p ↦ ⟨H (p.1, p.2.val), hH p.1 p.2⟩
    continuous_toFun := (H.continuous.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (h0 y.val)
    map_one_left := fun y ↦ Subtype.ext (h1 y.val) }⟩

private lemma attach_local [T2Space Y] {A : Set Y} {n : ℕ} (ca : CellAttach Y A n)
    (h : LocallyContractibleSpace A) : LocallyContractibleSpace Y := by
  intro y
  by_cases hy : y ∈ A
  · cases n with
    | zero =>
      have hA : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
      exact contraction_embedding hA.isOpenEmbedding_subtypeVal (x := ⟨y, hy⟩) (h _)
    | succ k =>
      let P : Set Y := {ca.center}ᶜ
      have hp : A ⊆ P := fun _ ha he ↦ ca.center_mem_compl (he ▸ ha)
      obtain ⟨H, h0, h1, hfix⟩ := ca.puncturedStrongDeformationRetract
      let r : C(P, A) := ⟨fun u ↦ ⟨(H (1, u)).val, h1 u⟩,
        (continuous_subtypeVal.comp (H.continuous.comp
          (continuous_const.prodMk continuous_id))).subtype_mk _⟩
      let a : A := ⟨y, hy⟩
      let p := ContinuousMap.inclusion hp a
      exact contraction_embedding isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
        (x := p) (contraction_fixed (f := ContinuousMap.inclusion hp) (r := r)
          H h0 (fun _ ↦ rfl) a (Subtype.ext (congrArg (fun u : P ↦ u.val) (hfix 1 p hy)))
          (fun t ↦ hfix t p hy) (h _))
  · have : StronglyLocallyContractibleSpace (Fin n → ℝ) :=
      .of_bases (fun x ↦ Metric.nhds_basis_ball (x := x))
        fun x _ hr ↦ (convex_ball x _).contractibleSpace ⟨x, Metric.mem_ball_self hr⟩
    have := (Metric.isOpen_ball (x := (0 : Fin n → ℝ)) (ε := 1)).stronglyLocallyContractibleSpace
    have hh := contraction_equiv ca.eBall.symm
      StronglyLocallyContractibleSpace.locallyContractible
    exact contraction_embedding ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal
      (x := ⟨y, hy⟩) (hh _)

/-- Every compact CW complex is locally contractible. -/
theorem cw_compact_locallyContractible [h : CWComplexSpace X] [CompactSpace X] :
    LocallyContractibleSpace X := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) :=
    CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  have aux : ∀ S : Finset (Σ n, cw.cell n), IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      LocallyContractibleSpace (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      by_cases hn : S.Nonempty
      · obtain ⟨c, hc, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hS
        have hsub : (⋃ i ∈ S.erase c, cwOpenCell i.1 i.2) ⊆ (⋃ i ∈ S, cwOpenCell i.1 i.2) :=
          iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase hi) hx
        exact attach_local ca (contraction_equiv
          (subcomplexSubtypeHomeomorph hsub) (ih _ (Finset.erase_ssubset hc) hc'))
      · rintro ⟨y, hy⟩
        simp only [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.notMem_empty, iUnion_of_empty,
            iUnion_empty, mem_empty_iff_false] at hy
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, cw.cell n)), cwOpenCell c.1 c.2) = univ := by
    ext x
    simp only [Finset.mem_univ, iUnion_true, mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by
      exact (show (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ from
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi⟩
  have hs := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at hs
  exact contraction_equiv (Homeomorph.Set.univ X).symm hs


/-- In a compact metrizable CW complex, sufficiently small balls contract
inside the prescribed larger balls about the same centres. -/
theorem uniform_local_contraction {Z : Type*} [MetricSpace Z] [CompactSpace Z]
    [CWComplexSpace Z] {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : Z, ∃ h : Metric.ball x δ ⊆ Metric.ball x ε,
      (ContinuousMap.inclusion h).Nullhomotopic := by
  have hp := half_pos hε
  choose V hs hv hc using fun y : Z ↦ cw_compact_locallyContractible y _
    (Metric.ball_mem_nhds y hp)
  have hcov : univ ⊆ ⋃ y : Z, interior (V y) :=
    fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hv y)⟩
  obtain ⟨δ, hδ, HD⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun _ ↦ isOpen_interior) hcov
  refine ⟨δ, hδ, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := HD x (mem_univ _)
  have hxy := Metric.mem_ball.mp (hs y (interior_subset (hy (Metric.mem_ball_self hδ))))
  have ha : Metric.ball x δ ⊆ V y := hy.trans interior_subset
  have hb : Metric.ball y (ε / 2) ⊆ Metric.ball x ε := by
    intro z hz
    rw [Metric.mem_ball] at hz ⊢
    linarith [dist_triangle z y x, dist_comm y x]
  exact ⟨ha.trans ((hs y).trans hb), ((hc y).comp_left (ContinuousMap.inclusion ha)).comp_right
    (ContinuousMap.inclusion hb)⟩

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWTorsionLocal
section _Consolidated_006

/-!
# Semilocal simple connectivity of compact CW complexes

Removing the centre of a newly attached positive-dimensional cell leaves a space
homotopy equivalent to the previous subcomplex. Together with the open cell this
gives a cover by two open subspaces on which we can test semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes

/-- Any two paths with the same endpoints in a sufficiently small neighbourhood
are homotopic relative to their endpoints in the ambient space. -/
def SemilocallySimple (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ {a b : X} (p q : Path a b),
    (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semilocal simple connectivity transfers across a homotopy equivalence. -/
lemma SemilocallySimple.of_equiv (e : ContinuousMap.HomotopyEquiv X Y) (h : SemilocallySimple Y) :
    SemilocallySimple X := by
  intro x
  obtain ⟨U, ho, hx, hu⟩ := h (e x)
  refine ⟨e ⁻¹' U, ho.preimage e.continuous, hx, ?_⟩
  intro a b p q hp hq
  apply Path.Homotopic.Quotient.eq.mp
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  apply E.fullyFaithfulFunctor.map_injective
    (X := FundamentalGroupoid.mk a) (Y := FundamentalGroupoid.mk b)
  exact Path.Homotopic.Quotient.eq.mpr
    (hu (p.map e.continuous) (q.map e.continuous) hp hq)

private lemma local_of_open {x : X} {V : Set X} (ho : IsOpen V) (hx : x ∈ V)
    (h : SemilocallySimple V) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ {a b : X} (p q : Path a b),
      (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q := by
  obtain ⟨U, hu, hxu, h⟩ := h ⟨x, hx⟩
  refine ⟨Subtype.val '' U, ho.isOpenMap_subtypeVal _ hu, ⟨_, hxu, rfl⟩, ?_⟩
  intro a b p q hp hq
  have hsub : Subtype.val '' U ⊆ V := fun _ ⟨v, _, e⟩ ↦ e ▸ v.property
  have ha : a ∈ V := by simpa only [Path.source] using hsub (hp 0)
  have hb : b ∈ V := by simpa only [Path.target] using hsub (hp 1)
  let lift (r : Path a b) (hr : ∀ t, r t ∈ Subtype.val '' U) : Path (⟨a, ha⟩ : V) ⟨b, hb⟩ :=
    { toFun := fun t ↦ ⟨r t, hsub (hr t)⟩
      continuous_toFun := r.continuous.subtype_mk _
      source' := Subtype.ext r.source
      target' := Subtype.ext r.target }
  have hl (r : Path a b) (hr : ∀ t, r t ∈ Subtype.val '' U) (t) : lift r hr t ∈ U :=
    (Subtype.val_injective.mem_set_image (s := U) (a := lift r hr t)).mp (hr t)
  exact (h (lift p hp) (lift q hq) (hl p hp) (hl q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

private lemma attach_simple [T2Space Y] {A : Set Y} {n : ℕ} (ca : CellAttach Y A n)
    (h : SemilocallySimple A) : SemilocallySimple Y := by
  intro y
  by_cases hy : y ∈ A
  · cases n with
    | zero =>
      have hA : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
      exact local_of_open hA hy h
    | succ k =>
      exact local_of_open isClosed_singleton.isOpen_compl
        (show y ∈ ({ca.center}ᶜ : Set Y) from fun he ↦ ca.center_mem_compl (he ▸ hy))
        (h.of_equiv ca.puncturedHomotopyEquiv)
  · have := ca.openCell_contractible
    exact local_of_open ca.isClosed_A.isOpen_compl hy fun _ ↦
      ⟨univ, isOpen_univ, mem_univ _, fun p q _ _ ↦ SimplyConnectedSpace.paths_homotopic p q⟩

/-- Every compact CW complex is semilocally simply connected. -/
theorem cw_compact_semilocallySimple [h : CWComplexSpace X] [CompactSpace X] :
    SemilocallySimple X := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) :=
    CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  have aux : ∀ S : Finset (Σ n, cw.cell n), IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      SemilocallySimple (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      by_cases hn : S.Nonempty
      · obtain ⟨c, hc, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hS
        have hsub : (⋃ i ∈ S.erase c, cwOpenCell i.1 i.2) ⊆ (⋃ i ∈ S, cwOpenCell i.1 i.2) :=
          iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase hi) hx
        exact attach_simple ca ((ih _ (Finset.erase_ssubset hc) hc').of_equiv
          (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv)
      · rintro ⟨y, hy⟩
        simp only [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.notMem_empty, iUnion_of_empty,
            iUnion_empty, mem_empty_iff_false] at hy
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, cw.cell n)), cwOpenCell c.1 c.2) = univ := by
    ext x
    simp only [Finset.mem_univ, iUnion_true, mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by
      exact (show (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ from
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi⟩
  have hs := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at hs
  exact hs.of_equiv (Homeomorph.Set.univ X).symm.toHomotopyEquiv

end TopologyByExample.CWComplexes

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWTorsionCover
section _Consolidated_007

/-!
# The universal covering by path classes

Paths out of a fixed point, modulo endpoint-preserving homotopy, form a covering
space when the base is path connected, locally path connected and semilocally
simply connected. Prepending loops gives its action by deck transformations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval
open Path.Homotopic.Quotient

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- The endpoints and homotopy classes of paths out of a fixed basepoint. -/
structure PathCover (x : X) where
  /-- The endpoint of the path. -/
  proj : X
  /-- The homotopy class with endpoints fixed. -/
  path : Path.Homotopic.Quotient x proj

namespace PathCover

variable {x : X}

/-- Append another path at the endpoint. -/
abbrev append (e : PathCover x) {y : X} (p : Path e.proj y) : PathCover x :=
  ⟨y, e.path.trans (.mk p)⟩

instance : TopologicalSpace (PathCover x) where
  IsOpen s := ∀ e ∈ s, ∃ U : Set X, IsOpen U ∧ e.proj ∈ U ∧
    ∀ {y : X} (p : Path e.proj y), (∀ t, p t ∈ U) → e.append p ∈ s
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    intro s t hs ht e he
    obtain ⟨U, hu, heu, hU⟩ := hs e he.1
    obtain ⟨V, hv, hev, hV⟩ := ht e he.2
    exact ⟨U ∩ V, hu.inter hv, ⟨heu, hev⟩, fun p hp ↦
      ⟨hU p (fun t ↦ (hp t).1), hV p (fun t ↦ (hp t).2)⟩⟩
  isOpen_sUnion := by
    intro S h e he
    obtain ⟨s, hs, hes⟩ := mem_sUnion.mp he
    obtain ⟨U, hu, heu, hU⟩ := h s hs e hes
    exact ⟨U, hu, heu, fun p hp ↦ mem_sUnion.mpr ⟨s, hs, hU p hp⟩⟩

/-- The endpoint projection is continuous. -/
theorem continuous_proj : Continuous (proj (x := x)) := by
  rw [continuous_def]
  intro U hu e he
  exact ⟨U, hu, he, fun {y} p hp ↦ show y ∈ U from p.target ▸ hp 1⟩

/-- Local path connectivity makes the endpoint projection open. -/
theorem isOpenMap_proj [LocallyPathConnectedSpace X] : IsOpenMap (proj (x := x)) := by
  intro s hs
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨e, he, rfl⟩
  obtain ⟨U, hu, heu, hU⟩ := hs e he
  apply mem_of_superset (pathComponentIn_mem_nhds (hu.mem_nhds heu))
  rintro y ⟨p, hp⟩
  exact ⟨e.append p, hU p hp, rfl⟩

instance : MulAction (FundamentalGroup X x)ᵐᵒᵖ (PathCover x) where
  smul g e := ⟨e.proj, g.unop.toPath.trans e.path⟩
  one_smul e := congrArg (PathCover.mk e.proj) (refl_trans e.path)
  mul_smul g h e := congrArg (PathCover.mk e.proj) (trans_assoc g.unop.toPath h.unop.toPath e.path)

instance : ContinuousConstSMul (FundamentalGroup X x)ᵐᵒᵖ (PathCover x) where
  continuous_const_smul g := by
    rw [continuous_def]
    intro s hs e he
    obtain ⟨U, hu, heu, hU⟩ := hs (g • e) he
    refine ⟨U, hu, heu, ?_⟩
    intro y p hp
    have h : (g • e).append p = g • e.append p :=
      congrArg (PathCover.mk y) (trans_assoc g.unop.toPath e.path (.mk p))
    change g • e.append p ∈ s
    exact mem_of_eq_of_mem h.symm (hU p hp)

private lemma smul_free {g : (FundamentalGroup X x)ᵐᵒᵖ} (e : PathCover x) (h : g • e = e) :
    g = 1 := by
  have hh : g.unop.toPath.trans e.path = e.path := by
    change PathCover.mk e.proj _ = PathCover.mk e.proj _ at h
    exact eq_of_heq (PathCover.mk.inj h).2
  have h1 := congrArg (fun p ↦ Path.Homotopic.Quotient.trans p e.path.symm) hh
  rw [trans_assoc, trans_symm, trans_refl] at h1
  exact MulOpposite.unop_injective (congrArg FundamentalGroup.fromPath h1)

private def sheet (e : PathCover x) (U : Set X) : Set (PathCover x) :=
  {d | ∃ (p : Path e.proj d.proj), (∀ t, p t ∈ U) ∧ e.path.trans (.mk p) = d.path}

private lemma open_sheet (e : PathCover x) {U : Set X} (ho : IsOpen U) :
    IsOpen (e.sheet U) := by
  rintro d ⟨p, hp, hpd⟩
  refine ⟨U, ho, p.target ▸ hp 1, ?_⟩
  intro y q hq
  refine ⟨p.trans q, ?_, ?_⟩
  · intro t
    rw [Path.trans_apply]
    split
    · exact hp _
    · exact hq _
  · rw [mk_trans, ← trans_assoc, hpd]

/-- The endpoint projection is the quotient covering for the action by
prepending loops. The opposite group converts the composition convention
on the fundamental group to a left action. -/
theorem quotientCover [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    (h : SemilocallySimple X) :
    IsQuotientCoveringMap (proj (x := x)) (FundamentalGroup X x)ᵐᵒᵖ where
  toIsQuotientMap := isOpenMap_proj.isQuotientMap continuous_proj
    fun y ↦ ⟨⟨y, .mk (PathConnectedSpace.somePath x y)⟩, rfl⟩
  apply_eq_iff_mem_orbit := by
    rintro ⟨y, p⟩ ⟨z, q⟩
    constructor
    · rintro (rfl : y = z)
      refine ⟨MulOpposite.op (FundamentalGroup.fromPath (p.trans q.symm)), ?_⟩
      change PathCover.mk y ((p.trans q.symm).trans q) = _
      rw [trans_assoc, symm_trans, trans_refl]
    · rintro ⟨g, he⟩
      exact (congrArg proj he).symm
  disjoint e := by
    obtain ⟨U, ho, he, hu⟩ := h e.proj
    have he' : e ∈ e.sheet U := ⟨Path.refl _, fun _ ↦ he, trans_refl _⟩
    refine ⟨e.sheet U, (open_sheet e ho).mem_nhds he', ?_⟩
    rintro g ⟨_, ⟨d, ⟨p, hp, hpd⟩, rfl⟩, q, hq, hqd⟩
    apply smul_free d
    have hq' : Path.Homotopic.Quotient.mk p = .mk q := Path.Homotopic.Quotient.eq.mpr
      (hu p q hp hq)
    exact congrArg (PathCover.mk d.proj)
      (hqd.symm.trans ((congrArg e.path.trans hq'.symm).trans hpd))

private lemma mk_cast_eq {y z : X} (q : Path.Homotopic.Quotient x y) (e : z = y) :
    PathCover.mk z (q.cast rfl e) = PathCover.mk y q := by
  subst z
  rw [cast_rfl_rfl]

private lemma trans_cast_eq {a b c d : X} (q : Path.Homotopic.Quotient x a) (p : Path a b)
    (hc : c = a) (hd : d = b) :
    (q.cast rfl hc).trans (.mk (p.cast hc hd)) = (q.trans (.mk p)).cast rfl hd := by
  subst c d
  simp only [cast_rfl_rfl, Path.cast_rfl_rfl]

private lemma explicit_lift {a b : X} (q : Path.Homotopic.Quotient x a) (p : Path a b) :
    ∃ G : C(I, PathCover x), proj ∘ G = p ∧ G 0 = ⟨a, q⟩ ∧ G 1 = ⟨b, q.trans (.mk p)⟩ := by
  let F : I → PathCover x := fun t ↦
    ⟨p t, (q.cast rfl p.source).trans (.mk (p.subpath 0 t))⟩
  have hc : Continuous F := by
    rw [continuous_def]
    intro s hs
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U, ho, hU, h⟩ := hs (F t) ht
    have hN : ordConnectedComponent (p ⁻¹' U) t ∈ 𝓝 t :=
      ordConnectedComponent_mem_nhds.mpr ((ho.preimage p.continuous).mem_nhds hU)
    apply mem_of_superset hN
    intro u hu
    have hh : ∀ r, p.subpath t u r ∈ U := by
      intro r
      have hr : p.subpath t u r ∈ range (p.subpath t u) := ⟨r, rfl⟩
      rw [p.range_subpath] at hr
      exact image_subset_iff.mpr (mem_ordConnectedComponent.mp hu) hr
    have he : (F t).append (p.subpath t u) = F u := by
      simp only [append, F, trans_assoc, Path.Homotopic.mk_subpath_trans_mk_subpath]
    change F u ∈ s
    exact mem_of_eq_of_mem he.symm (h (p.subpath t u) hh)
  refine ⟨⟨F, hc⟩, rfl, ?_, ?_⟩
  · change F 0 = _
    unfold F
    rw [Path.subpath_self, mk_refl, trans_refl, mk_cast_eq]
  · change F 1 = _
    unfold F
    rw [Path.subpath_zero_one, trans_cast_eq, mk_cast_eq]

instance : PathConnectedSpace (PathCover x) where
  nonempty := ⟨⟨x, .refl x⟩⟩
  joined := by
    rintro ⟨a, p⟩ ⟨b, q⟩
    obtain ⟨r, hr⟩ := Path.Homotopic.Quotient.mk_surjective (p.symm.trans q)
    obtain ⟨G, _, h₀, h₁⟩ := explicit_lift p r
    rw [hr, ← trans_assoc, trans_symm, refl_trans] at h₁
    exact ⟨⟨G, h₀, h₁⟩⟩

private lemma monodromy_eq (hp : IsCoveringMap (proj (x := x))) {a b : X}
    (q : Path.Homotopic.Quotient x a) (p : Path.Homotopic.Quotient a b) :
    (hp.monodromy p ⟨⟨a, q⟩, rfl⟩).val = ⟨b, q.trans p⟩ := by
  obtain ⟨p, rfl⟩ := Path.Homotopic.Quotient.mk_surjective p
  obtain ⟨G, hG, h₀, h₁⟩ := explicit_lift q p
  exact (hp.monodromy_eq_apply_one hG h₀).trans h₁

/-- The space of based path classes is simply connected whenever its endpoint
projection is a covering map. -/
theorem simplyConnected (hp : IsCoveringMap (proj (x := x))) :
    SimplyConnectedSpace (PathCover x) := by
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨inferInstance, ?_⟩
  rintro ⟨a, q⟩ ⟨b, r⟩
  refine ⟨fun p p' ↦ hp.injective_path_homotopic_map _ _ ?_⟩
  have h (p : Path.Homotopic.Quotient (PathCover.mk a q) (PathCover.mk b r)) :
      q.trans (p.map ⟨proj, hp.continuous⟩) = r := by
    have hh := congrArg Subtype.val (hp.monodromy_map p)
    have hq := (monodromy_eq hp q (p.map ⟨proj, hp.continuous⟩)).symm.trans hh
    exact eq_of_heq (PathCover.mk.inj hq).2
  have he := congrArg q.symm.trans ((h p).trans (h p').symm)
  rw [← trans_assoc, ← trans_assoc, symm_trans, refl_trans, refl_trans] at he
  exact he

end PathCover

end TopologyByExample.CWComplexes

end
end _Consolidated_007
