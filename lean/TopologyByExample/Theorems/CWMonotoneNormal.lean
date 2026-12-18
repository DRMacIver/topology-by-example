/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Normed.Module.Normalize
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Theorems.CWMonotoneNormal`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWOpenContraction
section _Consolidated_001

/-!
# Open contractible neighbourhoods in arbitrary CW complexes

In the cell of the basepoint use a small ball. In higher dimensions attach radial
collars whose outward segments lie in the supplied neighbourhood. Deform each collar
during a time window reserved for its dimension and then follow the previously
constructed contraction. The weak topology applies to maps into the path space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Set Topology Metric NormedSpace
open scoped unitInterval

namespace TopologyByExample.CWOpenContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

@[ext] private structure Route (X : Type*) where
  active : Prop
  walk : I → X

private def test (P : X → Route X) (W : Set C(I, X)) : Set X :=
  {y | (P y).active ∧ ∃ p ∈ W, ⇑p = (P y).walk}

private structure Good (P : X → Route X) (K : Set X) : Prop where
  path : ∀ y ∈ K, (P y).active → Continuous (P y).walk
  closed : ∀ W : Set C(I, X), IsOpen W → IsClosed (K \ test P W)

variable {P : X → Route X} {K : Set X}

private lemma Good.domain (h : Good P K) {f : Y → X} (hf : Continuous f)
    (hk : ∀ y, f y ∈ K) : IsOpen {y | (P (f y)).active} := by
  have hc := (h.closed _ isOpen_univ).preimage hf
  convert hc.isOpen_compl using 1
  ext y
  simp only [mem_ofPred_eq, mem_compl_iff, mem_preimage, mem_sdiff, hk, true_and, not_not]
  exact ⟨fun hy ↦ ⟨hy, ⟨_, h.path _ (hk y) hy⟩, trivial, rfl⟩, And.left⟩

private lemma Good.walk (h : Good P K) {f : Y → X} (hf : Continuous f)
    (hk : ∀ y, f y ∈ K) (ha : ∀ y, (P (f y)).active) :
    Continuous (fun z : Y × I ↦ (P (f z.1)).walk z.2) := by
  let g (y : Y) : C(I, X) := ⟨_, h.path _ (hk y) (ha y)⟩
  have hg : Continuous g := by
    apply continuous_def.mpr
    intro W hw
    convert ((h.closed W hw).preimage hf).isOpen_compl using 1
    ext y
    simp only [mem_compl_iff, mem_preimage, mem_sdiff, hk, true_and, not_not]
    exact ⟨fun hy ↦ ⟨ha y, g y, hy, rfl⟩, fun ⟨_, p, hp, he⟩ ↦
      (show p = g y from DFunLike.coe_injective he) ▸ hp⟩
  exact (hg.comp continuous_fst).eval continuous_snd

private lemma good_image [T2Space X] [CompactSpace Y] {f : Y → X} (hf : Continuous f)
    (hdom : IsOpen {y | (P (f y)).active})
    (hrun : Continuous (fun z : {y | (P (f y)).active} × I ↦ (P (f z.1.val)).walk z.2)) :
    Good P (range f) := by
  let A := {y | (P (f y)).active}
  let g : C(A, C(I, X)) := (⟨_, hrun⟩ : C(A × I, X)).curry
  constructor
  · rintro _ ⟨y, rfl⟩ hy
    exact (g ⟨y, hy⟩).continuous
  intro W hw
  let B := Subtype.val '' (g ⁻¹' W)
  have ho : IsOpen B := hdom.isOpenMap_subtypeVal _ (hw.preimage g.continuous)
  have he : range f \ test P W = f '' Bᶜ := by
    ext x
    constructor
    · rintro ⟨⟨y, rfl⟩, hn⟩
      refine ⟨y, ?_, rfl⟩
      rintro ⟨a, ha, rfl⟩
      exact hn ⟨a.property, g a, ha, rfl⟩
    rintro ⟨y, hy, rfl⟩
    refine ⟨mem_range_self y, ?_⟩
    rintro ⟨ha, p, hp, he⟩
    have heq : p = g ⟨y, ha⟩ := DFunLike.coe_injective he
    exact hy ⟨⟨y, ha⟩, by rw [mem_preimage, ← heq]; exact hp, rfl⟩
  rw [he]
  exact (ho.isClosed_compl.isCompact.image hf).isClosed

private def delay (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

private lemma delay_pos (n : ℕ) : 0 < delay n := by unfold delay; positivity

private lemma delay_mono : Antitone delay :=
  antitone_nat_of_succ_le fun n ↦ by
    have := delay_pos n
    rw [delay, pow_succ]
    unfold delay at *
    linarith

private def tick (n : ℕ) (t : I) : I :=
  Set.projIcc 0 1 zero_le_one ((t.val - delay (n + 1)) / delay (n + 1))

private lemma tick_continuous (n : ℕ) : Continuous (tick n) :=
  continuous_projIcc.comp (show Continuous fun t : I ↦
    (t.val - delay (n + 1)) / delay (n + 1) by fun_prop)

private lemma tick_zero {n : ℕ} {t : I} (h : (t : ℝ) ≤ delay (n + 1)) : tick n t = 0 := by
  apply Set.projIcc_of_le_left
  exact div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (delay_pos _).le

private lemma tick_one {n : ℕ} {t : I} (h : delay n ≤ (t : ℝ)) : tick n t = 1 := by
  apply Set.projIcc_of_right_le
  rw [le_div_iff₀ (delay_pos _)]
  unfold delay at *
  rw [pow_succ]
  linarith

private abbrev E (n : ℕ) := Fin n → ℝ

private def radial {n : ℕ} (v : E n) (t : I) := max ‖v‖ (t : ℝ) • normalize v

private lemma radial_zero {n : ℕ} (v : E n) : radial v 0 = v := by
  simp only [radial, Icc.coe_zero, norm_nonneg, sup_of_le_left, norm_smul_normalize]

private lemma radial_one {n : ℕ} {v : E n} (hv : v ∈ closedBall (0 : E n) 1) :
    radial v 1 = normalize v := by
  simp only [radial, Icc.coe_one, max_eq_right (mem_closedBall_zero_iff.mp hv), one_smul]

private lemma radial_sphere {n : ℕ} {v : E n} (hv : v ∈ sphere (0 : E n) 1) (t : I) :
    radial v t = v := by
  have h := mem_sphere_zero_iff_norm.mp hv
  rw [radial, h, max_eq_left t.property.2, one_smul, normalize_eq_self_of_norm_eq_one h]

private lemma radial_norm {n : ℕ} {v : E n} (hv : v ≠ 0) (t : I) :
    ‖radial v t‖ = max ‖v‖ (t : ℝ) := by
  rw [radial, norm_smul, norm_normalize_eq_one_iff.mpr hv, mul_one, Real.norm_of_nonneg]
  exact le_max_of_le_left (norm_nonneg v)

private lemma radial_mem {n : ℕ} {v : E n} (hv : v ≠ 0)
    (hb : v ∈ closedBall (0 : E n) 1) (t : I) : radial v t ∈ closedBall (0 : E n) 1 := by
  rw [mem_closedBall_zero_iff, radial_norm hv]
  exact max_le (mem_closedBall_zero_iff.mp hb) t.property.2

private lemma radial_dir {n : ℕ} {v : E n} (hv : v ≠ 0) (t : I) :
    normalize (radial v t) = normalize v :=
  by
    unfold radial
    rw [normalize_smul_of_pos (lt_max_of_lt_left (norm_pos_iff.mpr hv)), normalize_normalize]

private lemma radial_more {n : ℕ} {v : E n} (hv : v ≠ 0) (s t : I) :
    radial (radial v s) t = radial v (max s t) := by
  change max ‖radial v s‖ _ • normalize (radial v s) = _
  rw [radial_norm hv, radial_dir hv, max_assoc]
  rfl

open Topology.CWComplex

variable [CWComplex (univ : Set X)]

private abbrev Index (X : Type*) [TopologicalSpace X] [CWComplex (univ : Set X)] (n : ℕ) :=
  cell (univ : Set X) n

private abbrev phi {n : ℕ} (j : Index X n) := RelCWComplex.map n j

private theorem owner_exists (x : X) :
    ∃ a : Σ n, Index X n, x ∈ openCell a.1 a.2 := by
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    (show x ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  exact ⟨⟨n, i⟩, hi⟩

private def owner (x : X) := (owner_exists x).choose

private theorem owner_eq {x : X} {n : ℕ} {i : Index X n} (hx : x ∈ openCell n i) :
    owner x = ⟨n, i⟩ :=
  CWComplex.eq_of_not_disjoint_openCell
    (not_disjoint_iff.mpr ⟨x, (owner_exists x).choose_spec, hx⟩)

section Boundary

variable [T2Space X]

private lemma lower {n : ℕ} {y : X} (hy : y ∈ skeletonLT (univ : Set X) n) :
    (owner y).1 < n := by
  obtain ⟨m, hm, i, hi⟩ := CWComplex.mem_skeletonLT_iff.mp hy
  rw [owner_eq hi]
  exact ENat.natCast_lt_natCast.mp hm

private lemma boundary {n : ℕ} (i : Index X n) {v : E n} (hv : v ≠ 0) :
    phi i (normalize v) ∈ skeletonLT (univ : Set X) n :=
  cellFrontier_subset_skeletonLT n i
    ⟨_, mem_sphere_zero_iff_norm.mpr (norm_normalize_eq_one_iff.mpr hv), rfl⟩

end Boundary

private lemma inverse_mem {n : ℕ} {i : Index X n} {x : X} (hx : x ∈ openCell n i) :
    (phi i).symm x ∈ ball (0 : E n) 1 ∧ phi i ((phi i).symm x) = x := by
  obtain ⟨v, hv, rfl⟩ := hx
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  simp only [phi] at he ⊢
  rw [he]
  exact ⟨hv, rfl⟩

private structure Seed (X : Type*) [TopologicalSpace X] where
  x : X
  U : Set X
  mem : x ∈ U
  op : IsOpen U

variable (b : Seed X) {n : ℕ}

private lemma small_exists (i : Index X n) :
    ∃ A : Set (E n), IsOpen A ∧ Convex ℝ A ∧ A ⊆ ball 0 1 ∧ MapsTo (phi i) A b.U ∧
      (b.x ∈ openCell n i → (phi i).symm b.x ∈ A) ∧ (A.Nonempty → b.x ∈ openCell n i) := by
  by_cases h : b.x ∈ openCell n i
  · obtain ⟨hv, he⟩ := inverse_mem h
    have hc := (RelCWComplex.continuousOn n i).continuousAt
      (Filter.mem_of_superset (isOpen_ball.mem_nhds hv) ball_subset_closedBall)
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp
      (Filter.inter_mem (isOpen_ball.mem_nhds hv)
        (hc.preimage_mem_nhds (b.op.mem_nhds (he.symm ▸ b.mem))))
    exact ⟨_, isOpen_ball, convex_ball _ _, hs.trans inter_subset_left,
      hs.trans inter_subset_right, fun _ ↦ mem_ball_self hr, fun _ ↦ h⟩
  exact ⟨∅, isOpen_empty, convex_empty, empty_subset _, mapsTo_empty _ _, fun he ↦ (h he).elim,
    fun he ↦ (not_nonempty_empty he).elim⟩

private def small (i : Index X n) := (small_exists b i).choose

private def line (v w : E n) (t : I) := (1 - (t : ℝ)) • v + (t : ℝ) • w

private def seedRoute (i : Index X n) (v : E n) : Route X :=
  ⟨v ∈ small b i, fun t ↦ phi i (line v ((phi i).symm b.x) (tick n t))⟩

private def collar (i : Index X n) (v : E n) (q : Route X) : Route X :=
  ⟨v ≠ 0 ∧ q.active ∧ ∀ s, phi i (radial v s) ∈ b.U,
    fun t ↦ if t.val ≤ delay n then phi i (radial v (tick n t)) else q.walk t⟩

private def plan [T2Space X] (y : X) : Route X :=
  let i := (owner y).2
  let v := (phi i).symm y
  if (owner y).1 ≤ (owner b.x).1 then seedRoute b i v
  else if _hv : v ≠ 0 then collar b i v (plan (phi i (normalize v)))
  else ⟨False, fun _ ↦ y⟩
termination_by (owner y).1
decreasing_by exact lower (boundary i _hv)

variable [T2Space X]

private lemma plan_eq (i : Index X n) {v : E n} (hv : v ∈ ball (0 : E n) 1) :
    plan b (phi i v) =
      if n ≤ (owner b.x).1 then seedRoute b i v
      else if v ≠ 0 then collar b i v (plan b (phi i (normalize v)))
      else ⟨False, fun _ ↦ phi i v⟩ := by
  classical
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  rw [plan, ho]
  simp only [he, dite_eq_ite]

private lemma core_eq (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ ball (0 : E n) 1) :
    plan b (phi i v) = seedRoute b i v := by
  rw [plan_eq b i hv, ite_eq_left hn]

private lemma core_active (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ ball (0 : E n) 1) :
    (plan b (phi i v)).active ↔ v ∈ small b i := by
  rw [core_eq b i hn hv]
  rfl

private lemma collar_eq (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ ball (0 : E n) 1) (hne : v ≠ 0) :
    plan b (phi i v) = collar b i v (plan b (phi i (normalize v))) := by
  rw [plan_eq b i hv, ite_eq_right (not_le.mpr hn), ite_eq_left hne]

private lemma seed_mem : (plan b b.x).active := by
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    (show b.x ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  obtain ⟨hv, he⟩ := inverse_mem hi
  have hn : n ≤ (owner b.x).1 := by rw [owner_eq hi]
  have hh := (core_active b i hn hv).mpr ((small_exists b i).choose_spec.2.2.2.2.1 hi)
  rwa [he] at hh

private lemma inactive {y : X} (hy : (owner y).1 < (owner b.x).1) :
    ¬(plan b y).active := by
  obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
    (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  rw [ho] at hy
  intro ha
  have hx := (small_exists b i).choose_spec.2.2.2.2.2 ⟨v, (core_active b i hy.le hv).mp ha⟩
  rw [owner_eq hx] at hy
  exact (Nat.lt_irrefl _) hy

private lemma stationary {y : X} {t : I} (ht : t.val ≤ delay ((owner y).1 + 1)) :
    (plan b y).walk t = y := by
  obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
    (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  rw [owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩] at ht
  change t.val ≤ delay (n + 1) at ht
  have ht' := ht.trans (delay_mono (Nat.le_succ n))
  rw [plan_eq b i hv]
  split
  · simp only [seedRoute, line, tick_zero ht, Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero]
  split
  · simp only [collar, ne_eq, Subtype.forall, mem_Icc, forall_and_index, ht', ↓reduceIte,
      tick_zero ht, radial_zero]
  rfl

private lemma seed_lift (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    (plan b (phi i v)).active ↔ v ∈ small b i := by
  by_cases h : v ∈ ball (0 : E n) 1
  · exact core_active b i hn h
  have hs : v ∈ sphere (0 : E n) 1 :=
    mem_sphere_zero_iff_norm.mpr ((mem_closedBall_zero_iff.mp hv).antisymm
      (not_lt.mp (mt mem_ball_zero_iff.mpr h)))
  have hl := lower (cellFrontier_subset_skeletonLT n i ⟨v, hs, rfl⟩)
  exact iff_of_false (inactive b (hl.trans_le hn))
    (fun hm ↦ h ((small_exists b i).choose_spec.2.2.1 hm))

private lemma active_mem {y : X} (hy : (plan b y).active) : y ∈ b.U := by
  obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
    (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
      by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
  rw [plan_eq b i hv] at hy
  split at hy
  · exact (small_exists b i).choose_spec.2.2.2.1 hy
  split at hy
  · have h := hy.2.2 0
    rwa [radial_zero] at h
  exact hy.elim

private lemma collar_lift (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) (hne : v ≠ 0) :
    plan b (phi i v) = collar b i v (plan b (phi i (normalize v))) := by
  by_cases h : v ∈ ball (0 : E n) 1
  · exact collar_eq b i hn h hne
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hs := mem_sphere_zero_iff_norm.mpr he
  have hl : (owner (phi i v)).1 < n :=
    lower (cellFrontier_subset_skeletonLT n i ⟨v, hs, rfl⟩)
  rw [normalize_eq_self_of_norm_eq_one he]
  apply Route.ext
  · change _ = (v ≠ 0 ∧ _ ∧ ∀ s, phi i (radial v s) ∈ b.U)
    exact propext ⟨fun ha ↦ ⟨hne, ha, fun t ↦ by rw [radial_sphere hs]; exact active_mem b ha⟩,
      fun ha ↦ ha.2.1⟩
  funext t
  simp only [collar, radial_sphere hs]
  split
  · exact stationary b (‹t.val ≤ delay n›.trans (delay_mono hl))
  rfl

private lemma collar_active (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    (plan b (phi i v)).active ↔
      v ≠ 0 ∧ (plan b (phi i (normalize v))).active ∧ ∀ s, phi i (radial v s) ∈ b.U := by
  by_cases h : v ≠ 0
  · rw [collar_lift b i hn hv h]
    rfl
  rw [not_ne_iff.mp h, plan_eq b i (mem_ball_self one_pos)]
  simp only [not_le.mpr hn, ↓reduceIte, ne_eq, not_true_eq_false, normalize_zero_eq_zero,
      Subtype.forall, mem_Icc, forall_and_index, false_and]

omit [T2Space X] in
private lemma line_mem (i : Index X n) {v : E n} (hv : v ∈ small b i) (t : I) :
    line v ((phi i).symm b.x) t ∈ small b i := by
  obtain ⟨_, hcv, _, _, h₁, h₂⟩ := (small_exists b i).choose_spec
  exact hcv hv (h₁ (h₂ ⟨_, hv⟩)) (sub_nonneg.mpr t.property.2) t.property.1
    (sub_add_cancel _ _)

private lemma stays (y : X) (h : (plan b y).active) :
    (plan b y).walk 1 = b.x ∧ ∀ t, (plan b ((plan b y).walk t)).active := by
  induction y using (measure (fun z : X ↦ (owner z).1)).wf.induction with
  | h y ih =>
    obtain ⟨n, i, v, hv, rfl⟩ := mem_iUnion₂.mp
      (show y ∈ ⋃ n, ⋃ i : Index X n, openCell n i from
        by rw [CWComplex.iUnion_openCell_eq_complex]; exact mem_univ _)
    have hd : delay n ≤ (1 : I).val := delay_mono (Nat.zero_le n) |>.trans (by simp [delay])
    by_cases hn : n ≤ (owner b.x).1
    · have ha := (core_active b i hn hv).mp h
      rw [core_eq b i hn hv]
      constructor
      · have hx := (small_exists b i).choose_spec.2.2.2.2.2 ⟨_, ha⟩
        simpa only [seedRoute, line, tick_one hd, Icc.coe_one, sub_self, zero_smul, one_smul,
            zero_add] using (inverse_mem hx).2
      intro t
      have ht := line_mem b i ha (tick n t)
      exact (core_active b i hn ((small_exists b i).choose_spec.2.2.1 ht)).mpr ht
    have hl := not_le.mp hn
    obtain ⟨hne, hp, hu⟩ := (collar_active b i hl (ball_subset_closedBall hv)).mp h
    have he : (owner (phi i (normalize v))).1 < (owner (phi i v)).1 := by
      rw [owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩]
      exact lower (boundary i hne)
    obtain ⟨hend, hrest⟩ := ih _ he hp
    rw [collar_eq b i hl hv hne]
    constructor
    · have hlt : delay n < (1 : I).val := by
        have h₁ : 1 ≤ n := Nat.succ_le_of_lt ((Nat.zero_le _).trans_lt hl)
        exact (delay_mono h₁).trans_lt (by norm_num [delay])
      simpa only [collar, ite_eq_right (not_le.mpr hlt)] using hend
    intro t
    simp only [collar]
    split
    · apply (collar_active b i hl (radial_mem hne (ball_subset_closedBall hv) _)).mpr
      rw [radial_dir hne]
      refine ⟨norm_pos_iff.mp ?_, hp, fun s ↦ ?_⟩
      · rw [radial_norm hne]
        exact lt_max_of_lt_left (norm_pos_iff.mpr hne)
      rw [radial_more hne]
      exact hu _
    exact hrest _


private abbrev Disk (n : ℕ) := closedBall (0 : E n) 1

private def chart (i : Index X n) (v : Disk n) := phi i v.val

omit [T2Space X] in
private lemma chart_cont (i : Index X n) : Continuous (chart i) :=
  (RelCWComplex.continuousOn n i).comp_continuous continuous_subtypeVal fun v ↦ v.property

omit [T2Space X] in
private lemma chart_range (i : Index X n) : closedCell n i = range (chart i) := by
  ext x
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact ⟨⟨v, hv⟩, rfl⟩
  rintro ⟨v, rfl⟩
  exact ⟨_, v.property, rfl⟩

private abbrev Chosen (i : Index X n) := {v | (plan b (chart i v)).active}

private lemma good_base (i : Index X n) (hn : n ≤ (owner b.x).1) :
    Good (plan b) (closedCell n i) := by
  rw [chart_range]
  apply good_image (chart_cont i)
  · convert (small_exists b i).choose_spec.1.preimage
      (continuous_subtypeVal (p := fun v ↦ v ∈ closedBall (0 : E n) 1)) using 1
    ext v
    exact seed_lift b i hn v.property
  let A := Chosen b i
  have ha (v : A) : v.val.val ∈ small b i := (seed_lift b i hn v.val.property).mp v.property
  have hsub := (small_exists b i).choose_spec.2.2.1
  let f (z : A × I) := line z.1.val.val ((phi i).symm b.x) (tick n z.2)
  have hf : Continuous f := by
    have := tick_continuous n
    unfold f line
    fun_prop
  have hm (z : A × I) : f z ∈ closedBall (0 : E n) 1 :=
    ball_subset_closedBall (hsub (line_mem b i (ha z.1) _))
  apply ((RelCWComplex.continuousOn n i).comp_continuous hf hm).congr
  intro z
  change phi i (f z) = (plan b (phi i z.1.val.val)).walk z.2
  rw [core_eq b i hn (hsub (ha z.1))]
  rfl

private lemma direction_cont {f : Y → E n} (hf : Continuous f) (hne : ∀ y, f y ≠ 0) :
    Continuous (fun y ↦ normalize (f y)) :=
  (hf.norm.inv₀ (fun y ↦ norm_ne_zero_iff.mpr (hne y))).smul hf

private lemma radial_cont {f : Y → E n} (hf : Continuous f) (hne : ∀ y, f y ≠ 0)
    {s : Y → I} (hs : Continuous s) : Continuous (fun y ↦ radial (f y) (s y)) :=
  (hf.norm.max (continuous_subtypeVal.comp hs)).smul (direction_cont hf hne)

omit [T2Space X] in
private lemma target_cont (i : Index X n) {f : Y → E n} (hf : Continuous f)
    (hne : ∀ y, f y ≠ 0) : Continuous (fun y ↦ phi i (normalize (f y))) :=
  (RelCWComplex.continuousOn n i).comp_continuous (direction_cont hf hne) fun y ↦
    mem_closedBall_zero_iff.mpr (norm_normalize_eq_one_iff.mpr (hne y)).le

private lemma good_collar_open (i : Index X n) (hn : (owner b.x).1 < n)
    (h : Good (plan b) (skeletonLT (univ : Set X) n)) : IsOpen (Chosen b i) := by
  let D := {v : Disk n | v.val ≠ 0}
  have ho : IsOpen D := isOpen_ne_fun continuous_subtypeVal continuous_const
  let f (v : D) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have he (v : D) : f v ≠ 0 := v.property
  have hc := h.domain (target_cont i hf he) fun v ↦ boundary i (he v)
  have hr : Continuous (fun z : D × I ↦ phi i (radial (f z.1) z.2)) :=
    (RelCWComplex.continuousOn n i).comp_continuous
      (radial_cont (hf.comp continuous_fst) (fun z ↦ he z.1) continuous_snd)
      fun z ↦ radial_mem (he z.1) z.1.val.property z.2
  have hu : IsOpen {v : D | ∀ s, phi i (radial (f v) s) ∈ b.U} := by
    convert (isClosedMap_fst_of_compactSpace _ (b.op.isClosed_compl.preimage hr)).isOpen_compl
      using 1
    ext v
    simp only [Subtype.forall, mem_Icc, forall_and_index, mem_ofPred_eq, preimage_compl,
        mem_compl_iff, mem_image, mem_preimage, Prod.exists, exists_and_right, Subtype.exists,
        exists_eq_right, not_exists, not_not]
  convert ho.isOpenMap_subtypeVal _ (hc.inter hu) using 1
  ext v
  rw [show v ∈ Chosen b i ↔ _ from collar_active b i hn v.property]
  exact ⟨fun hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩, by
    rintro ⟨w, hw, rfl⟩
    exact ⟨w.property, hw⟩⟩

private lemma good_collar (i : Index X n) (hn : (owner b.x).1 < n)
    (h : Good (plan b) (skeletonLT (univ : Set X) n)) :
    Good (plan b) (closedCell n i) := by
  rw [chart_range]
  apply good_image (chart_cont i) (good_collar_open b i hn h)
  let A := Chosen b i
  let f (v : A) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have ha (v : A) := (collar_active b i hn v.val.property).mp v.property
  have he (v : A) : f v ≠ 0 := (ha v).1
  have hp := h.walk (target_cont i hf he) (fun v ↦ boundary i (he v)) fun v ↦ (ha v).2.1
  have hr : Continuous (fun z : A × I ↦ phi i (radial (f z.1) (tick n z.2))) :=
    (RelCWComplex.continuousOn n i).comp_continuous
      (radial_cont (hf.comp continuous_fst) (fun z ↦ he z.1)
        ((tick_continuous n).comp continuous_snd))
      fun z ↦ radial_mem (he z.1) z.1.val.property _
  have hw := hr.if_le hp (continuous_subtypeVal.comp continuous_snd)
    (continuous_const (y := delay n)) (by
      intro z hz
      change z.2.val = delay n at hz
      rw [tick_one hz.ge, radial_one z.1.val.property]
      exact (stationary b (hz.le.trans (delay_mono (lower (boundary i (he z.1)))))).symm)
  apply hw.congr
  intro z
  unfold chart
  rw [collar_lift b i hn z.1.val.property (he z.1)]
  rfl

private lemma good_of_cells (S : Set X)
    (hc : ∀ m (j : Index X m), (S ∩ openCell m j).Nonempty →
      closedCell m j ⊆ S ∧ Good (plan b) (closedCell m j)) :
    Good (plan b) S := by
  constructor
  · intro y hy
    have hv : y ∈ openCell (owner y).1 (owner y).2 := (owner_exists y).choose_spec
    exact (hc _ _ ⟨y, hy, hv⟩).2.path y (openCell_subset_closedCell _ _ hv)
  intro W hw
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
    (C := (univ : Set X)) (subset_univ _)
  intro n _ j
  by_cases h : (S ∩ openCell n j).Nonempty
  · obtain ⟨hs, hg⟩ := hc n j h
    right
    convert hg.closed W hw using 1
    ext y
    exact ⟨fun ⟨⟨_, ht⟩, hy⟩ ↦ ⟨hy, ht⟩, fun ⟨hy, ht⟩ ↦ ⟨⟨hs hy, ht⟩, hy⟩⟩
  exact .inl (Set.disjoint_left.mpr fun y hy hc ↦ h ⟨y, hy.1, hc⟩)

private lemma every_cell (n : ℕ) (i : Index X n) : Good (plan b) (closedCell n i) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n ≤ (owner b.x).1
    · exact good_base b i hn
    apply good_collar b i (not_le.mp hn)
    apply good_of_cells
    rintro m j ⟨y, hy, hj⟩
    have hm := lower hy
    rw [owner_eq hj] at hm
    change m < n at hm
    refine ⟨(closedCell_subset_skeletonLT m j).trans (skeletonLT_mono ?_), ih _ hm j⟩
    norm_cast

private theorem neighbourhood (x : X) {S : Set X} (hs : S ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsOpen V ∧ V ⊆ S ∧ ContractibleSpace V := by
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  let a : Seed X := ⟨x, U, hx, hu⟩
  let V := {y | (plan a y).active}
  have hv : Good (plan a) univ :=
    good_of_cells a univ fun n j _ ↦ ⟨subset_univ _, every_cell a n j⟩
  have ho : IsOpen V := hv.domain continuous_id fun y ↦ mem_univ _
  have he : x ∈ V := seed_mem a
  refine ⟨V, ho.mem_nhds he, ho, fun _ h ↦ hus (active_mem a h), ?_⟩
  have hr := hv.walk (continuous_subtypeVal (p := fun y ↦ y ∈ V)) (fun _ ↦ mem_univ _)
    fun y ↦ y.property
  apply (contractible_iff_id_nullhomotopic V).mpr
  refine ⟨⟨x, he⟩, ⟨?_⟩⟩
  exact {
    toFun := fun z ↦ ⟨(plan a z.2.val).walk z.1, (stays a _ z.2.property).2 z.1⟩
    continuous_toFun := (hr.comp continuous_swap).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (stationary a (delay_pos _).le)
    map_one_left := fun y ↦ Subtype.ext (stays a _ y.property).1 }

/-- Every CW complex has a basis of open contractible sets. -/
public theorem locallyContractible {Z : Type*} [TopologicalSpace Z] [h : CWComplexSpace Z] :
    LocalHomotopy.LocalContractible Z := by
  have := h.t2
  obtain ⟨hc⟩ := h.cw
  exact fun x _ hx ↦ neighbourhood x hx

end TopologyByExample.CWOpenContraction

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWMonotoneNormal
section _Consolidated_002

/-!
# Monotone normality of CW complexes

A neighbourhood on a cell extends radially into higher cells. The available
radius inside the original open set controls the extension, giving the cross
membership property by comparing distances at a common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Set Topology Metric NormedSpace
open Topology.CWComplex

namespace TopologyByExample
namespace CWMonotoneNormal

open CWOpenContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable [CWComplex (univ : Set X)] {n : ℕ} (b : Seed X)

private def safe (i : Index X n) (v : E n) (d : ℝ) : Prop :=
  ∃ (w : E n) (r : ℝ), dist v w + d < r ∧
    MapsTo (phi i) (ball w r ∩ closedBall 0 1) b.U

private lemma use_safe {i : Index X n} {v w : E n} {d : ℝ} (h : safe b i v d)
    (hw : w ∈ closedBall (0 : E n) 1) (hd : dist v w ≤ d) : phi i w ∈ b.U := by
  obtain ⟨p, r, hr, hsub⟩ := h
  apply hsub
  refine ⟨mem_ball.mpr ?_, hw⟩
  linarith [dist_triangle w v p, dist_comm w v]

private lemma safe_zero {i : Index X n} {v : E n} (hv : v ∈ closedBall (0 : E n) 1)
    (h : phi i v ∈ b.U) : safe b i v 0 := by
  have hh := (RelCWComplex.continuousOn n i) v hv (b.op.mem_nhds h)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhdsWithin_iff.mp hh
  exact ⟨v, r, by simpa using hr, hs⟩

private lemma safe_open (i : Index X n) {f : Y → E n} (hf : Continuous f)
    {d : Y → ℝ} (hd : Continuous d) : IsOpen {y | safe b i (f y) (d y)} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro y ⟨p, r, hr, h⟩
  exact ⟨_, fun z hz ↦ ⟨p, r, hz, h⟩,
    isOpen_lt ((hf.dist continuous_const).add hd) continuous_const, hr⟩

private def fresh (i : Index X n) (v : E n) : Prop :=
  b.x ∈ openCell n i ∧ dist v ((phi i).symm b.x) < 1 - ‖v‖ ∧
    safe b i v (dist v ((phi i).symm b.x))

private def accept [T2Space X] (z : X) : Prop :=
  let i := (owner z).2
  let v := (phi i).symm z
  if (owner z).1 ≤ (owner b.x).1 then fresh b i v
  else if _hv : v ≠ 0 then
    safe b i v (1 - ‖v‖) ∧ accept (phi i (normalize v))
  else False
termination_by (owner z).1
decreasing_by exact lower (boundary i _hv)

variable [T2Space X]

private lemma step (i : Index X n) {v : E n} (hv : v ∈ ball (0 : E n) 1) :
    accept b (phi i v) ↔
      if n ≤ (owner b.x).1 then fresh b i v
      else v ≠ 0 ∧ safe b i v (1 - ‖v‖) ∧ accept b (phi i (normalize v)) := by
  classical
  have ho := owner_eq (i := i) (x := phi i v) ⟨v, hv, rfl⟩
  have he : (phi i).symm (phi i v) = v := (phi i).left_inv (by rw [phi, source_eq]; exact hv)
  rw [accept, ho]
  simp only [he, dite_eq_ite]
  split
  · rfl
  split <;> simp_all

private lemma mem (z : X) (h : accept b z) : z ∈ b.U := by
  let i := (owner z).2
  have hz : z ∈ openCell (owner z).1 i := (owner_exists z).choose_spec
  obtain ⟨v, hv, he⟩ := hz
  rw [← he, step b i hv] at h
  rw [← he]
  split at h
  · exact use_safe b h.2.2 (ball_subset_closedBall hv)
      ((dist_self v).trans_le dist_nonneg)
  exact use_safe b h.2.1 (ball_subset_closedBall hv)
    ((dist_self v).trans_le (sub_nonneg.mpr (mem_ball_zero_iff.mp hv).le))

private lemma rank (z : X) (h : accept b z) : (owner b.x).1 ≤ (owner z).1 := by
  by_contra! he
  have hz : z ∈ openCell (owner z).1 (owner z).2 := (owner_exists z).choose_spec
  obtain ⟨v, hv, hl⟩ := hz
  have hs := (step b (owner z).2 hv).mp (hl.symm ▸ h)
  rw [ite_eq_left he.le] at hs
  have hm := congrArg Sigma.fst (owner_eq hs.1)
  exact he.ne hm.symm

private lemma centre : accept b b.x := by
  have h : b.x ∈ openCell (owner b.x).1 (owner b.x).2 := (owner_exists b.x).choose_spec
  obtain ⟨hv, he⟩ := inverse_mem h
  have hs := safe_zero b (i := (owner b.x).2) (ball_subset_closedBall hv)
    (he.symm ▸ b.mem)
  have hd := mem_ball_zero_iff.mp hv
  have ha : accept b (phi (owner b.x).2 ((phi (owner b.x).2).symm b.x)) := by
    rw [step b _ hv, ite_eq_left le_rfl]
    exact ⟨h, by rw [dist_self]; linarith, by rwa [dist_self]⟩
  rwa [he] at ha

private lemma seed_pull (i : Index X n) (hn : n ≤ (owner b.x).1) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    accept b (phi i v) ↔ fresh b i v := by
  by_cases h : v ∈ ball (0 : E n) 1
  · rw [step b i h, ite_eq_left hn]
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hl : (owner (phi i v)).1 < n :=
    lower (cellFrontier_subset_skeletonLT n i ⟨v, mem_sphere_zero_iff_norm.mpr he, rfl⟩)
  exact iff_of_false (fun h ↦ (hl.trans_le hn).not_ge (rank b _ h)) fun h ↦ by
    have := h.2.1
    linarith [dist_nonneg (x := v) (y := (phi i).symm b.x)]

private lemma collar_pull (i : Index X n) (hn : (owner b.x).1 < n) {v : E n}
    (hv : v ∈ closedBall (0 : E n) 1) :
    accept b (phi i v) ↔ v ≠ 0 ∧ safe b i v (1 - ‖v‖) ∧ accept b (phi i (normalize v)) := by
  by_cases h : v ∈ ball (0 : E n) 1
  · rw [step b i h, ite_eq_right hn.not_ge]
  have he := (mem_closedBall_zero_iff.mp hv).antisymm (not_lt.mp (mt mem_ball_zero_iff.mpr h))
  have hne : v ≠ 0 := norm_ne_zero_iff.mp (by rw [he]; exact one_ne_zero)
  rw [normalize_eq_self_of_norm_eq_one he, he, sub_self]
  exact ⟨fun h ↦ ⟨hne, safe_zero b hv (mem b _ h), h⟩, fun h ↦ h.2.2⟩

private lemma seed_open (i : Index X n) (hn : n ≤ (owner b.x).1) :
    IsOpen {v : Disk n | accept b (chart i v)} := by
  have hd : Continuous (fun v : Disk n ↦ dist v.val ((phi i).symm b.x)) :=
    continuous_subtypeVal.dist continuous_const
  have ho : IsOpen {v : Disk n | b.x ∈ openCell n i} := isOpen_const
  convert ho.inter ((isOpen_lt hd (continuous_const.sub continuous_subtypeVal.norm)).inter
    (safe_open b i continuous_subtypeVal hd)) using 1
  · ext v
    exact seed_pull b i hn v.property

private lemma collar_open (i : Index X n) (hn : (owner b.x).1 < n)
    (h : IsClosed (skeletonLT (univ : Set X) n \ {x | accept b x} : Set X)) :
    IsOpen {v : Disk n | accept b (chart i v)} := by
  let D := {v : Disk n | v.val ≠ 0}
  have ho : IsOpen D := isOpen_ne_fun continuous_subtypeVal continuous_const
  let f (v : D) := v.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have he (v : D) : f v ≠ 0 := v.property
  have hc : IsOpen {v : D | accept b (phi i (normalize (f v)))} := by
    convert (h.preimage (target_cont i hf he)).isOpen_compl using 1
    ext v
    have hb : phi i (normalize (f v)) ∈ skeletonLT (univ : Set X) n := boundary i (he v)
    simp only [mem_ofPred_eq, preimage_sdiff, preimage_ofPred_eq, mem_compl_iff, mem_sdiff,
        mem_preimage, SetLike.mem_coe, hb, true_and, not_not]
  have hs : IsOpen {v : D | safe b i (f v) (1 - ‖f v‖)} :=
    safe_open b i hf (continuous_const.sub hf.norm)
  convert ho.isOpenMap_subtypeVal _ (hs.inter hc) using 1
  ext v
  rw [show v ∈ {w | accept b (chart i w)} ↔ _ from collar_pull b i hn v.property]
  exact ⟨fun h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩, by
    rintro ⟨w, hw, rfl⟩
    exact ⟨w.property, hw⟩⟩

private lemma of_cells (S : Set X)
    (h : ∀ m (j : Index X m), (S ∩ openCell m j).Nonempty →
      closedCell m j ⊆ S ∧ IsClosed (closedCell m j \ {x | accept b x})) :
    IsClosed (S \ {x | accept b x}) := by
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
    (C := (univ : Set X)) (subset_univ _)
  intro n _ j
  by_cases he : (S ∩ openCell n j).Nonempty
  · obtain ⟨hs, hg⟩ := h n j he
    right
    convert hg using 1
    ext y
    exact ⟨fun ⟨⟨_, ht⟩, hy⟩ ↦ ⟨hy, ht⟩, fun ⟨hy, ht⟩ ↦ ⟨⟨hs hy, ht⟩, hy⟩⟩
  exact .inl (Set.disjoint_left.mpr fun y hy hc ↦ he ⟨y, hy.1, hc⟩)

private lemma each (n : ℕ) (i : Index X n) : IsClosed (closedCell n i \ {x | accept b x}) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have ho : IsOpen {v : Disk n | accept b (chart i v)} := by
      by_cases hn : n ≤ (owner b.x).1
      · exact seed_open b i hn
      apply collar_open b i (not_le.mp hn)
      apply of_cells
      rintro m j ⟨y, hy, hj⟩
      have hm := lower hy
      rw [owner_eq hj] at hm
      change m < n at hm
      refine ⟨(closedCell_subset_skeletonLT m j).trans (skeletonLT_mono ?_), ih _ hm j⟩
      norm_cast
    convert (ho.isClosed_compl.isCompact.image (chart_cont i)).isClosed using 1
    rw [chart_range]
    ext y
    constructor
    · rintro ⟨⟨v, rfl⟩, hv⟩
      exact ⟨v, hv, rfl⟩
    rintro ⟨v, hv, rfl⟩
    exact ⟨mem_range_self _, hv⟩

private lemma open_set : IsOpen {x | accept b x} := by
  have h := of_cells b univ fun n i _ ↦ ⟨subset_univ _, each b n i⟩
  rw [← compl_eq_univ_sdiff] at h
  exact isClosed_compl_iff.mp h


omit [T2Space X] in
private lemma hit (c : Seed X) {i : Index X n} {v : E n} {d : ℝ}
    (h : fresh b i v) (hs : safe c i v d) (hd : dist v ((phi i).symm b.x) ≤ d) :
    b.x ∈ c.U := by
  obtain ⟨hv, he⟩ := inverse_mem h.1
  exact he ▸ use_safe c hs (ball_subset_closedBall hv) hd

private lemma cross (c : Seed X) (z : X) (hb : accept b z) (hc : accept c z) :
    b.x ∈ c.U ∨ c.x ∈ b.U := by
  let i := (owner z).2
  have hz : z ∈ openCell (owner z).1 i := (owner_exists z).choose_spec
  obtain ⟨v, hv, he⟩ := hz
  have hb' := (step b i hv).mp (he.symm ▸ hb)
  have hc' := (step c i hv).mp (he.symm ▸ hc)
  split at hb' <;> split at hc'
  · rcases le_total (dist v ((phi i).symm b.x)) (dist v ((phi i).symm c.x)) with h | h
    · exact Or.inl (hit b c hb' hc'.2.2 h)
    exact Or.inr (hit c b hc' hb'.2.2 h)
  · exact Or.inl (hit b c hb' hc'.2.1 hb'.2.1.le)
  · exact Or.inr (hit c b hc' hb'.2.1 hc'.2.1.le)
  have hlt : (owner (phi i (normalize v))).1 < (owner z).1 := lower (boundary i hb'.1)
  exact cross c _ hb'.2.2 hc'.2.2
termination_by (owner z).1
decreasing_by exact hlt

private lemma operator : MonotonicallyNormalSpace X := by
  classical
  let m (x : X) (U : Set X) :=
    if h : IsOpen U ∧ x ∈ U then {z | accept ⟨x, U, h.2, h.1⟩ z} else ∅
  refine ⟨m, ?_, ?_⟩
  · intro x U ho hx
    unfold m
    rw [dite_eq_left (show IsOpen U ∧ x ∈ U from ⟨ho,hx⟩)]
    exact ⟨open_set _, centre _⟩
  intro x U ho hx y V hp hy h
  unfold m at h
  rw [dite_eq_left (show IsOpen U ∧ x ∈ U from ⟨ho,hx⟩),
    dite_eq_left (show IsOpen V ∧ y ∈ V from ⟨hp,hy⟩)] at h
  obtain ⟨z, hz, hz'⟩ := h
  exact cross ⟨x,U,hx,ho⟩ ⟨y,V,hy,hp⟩ z hz hz'

/-- Every CW complex is monotonically normal. -/
public theorem monotoneNormal {Z : Type*} [TopologicalSpace Z] [h : CWComplexSpace Z] :
    MonotonicallyNormalSpace Z := by
  have := h.t2
  obtain ⟨hc⟩ := h.cw
  exact operator

end CWMonotoneNormal

end TopologyByExample

end
end _Consolidated_002
