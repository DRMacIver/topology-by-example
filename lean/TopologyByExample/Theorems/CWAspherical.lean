/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems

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
  dsimp [f]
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
    dsimp [H]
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
    dsimp [H]
    rw [ite_eq_right (not_le.mpr (hab.trans_le ht)), hsb t ht, hK1]
  · intro v hv
    ext t
    change H (v, t) = _
    dsimp [H]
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
      simpa using h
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
