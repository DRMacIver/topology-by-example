/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup

/-!
# Orbits of irrational flows on the torus are all homeomorphic

For any two irrational numbers `α` and `β` the orbits `t ↦ (e^{it}, e^{iαt})` and
`t ↦ (e^{it}, e^{iβt})`, with their subspace topologies, are homeomorphic.

The homeomorphism is induced by an increasing piecewise linear bijection `h` of the line, with
integer breakpoints, such that an integer return time `n` of the first orbit which is close to `0`
is sent to a return time `h n` of the second orbit which is close to `0`, and
`h (n + t) = h n + h t` on a long interval of `t`; the same holds for the inverse. The map
`h` is built as an increasing
union of finite graphs. At each stage one inserts a translate of the previous central graph at every
new close return of either orbit, and fills the gaps by graphs of slope near `1`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1187

/-- The distance from `0` of the `n`-th multiple of the rotation `v`. -/
noncomputable def dn (v : UnitAddCircle) (n : ℤ) : ℝ := ‖n • v‖

lemma dn_zero (v : UnitAddCircle) : dn v 0 = 0 := by simp [dn]

lemma dn_neg (v : UnitAddCircle) (n : ℤ) : dn v (-n) = dn v n := by simp [dn, neg_smul]

lemma dn_nonneg (v : UnitAddCircle) (n : ℤ) : 0 ≤ dn v n := norm_nonneg _

lemma dn_add_le (v : UnitAddCircle) (m n : ℤ) : dn v (m + n) ≤ dn v m + dn v n := by
  simp only [dn, add_smul]
  exact norm_add_le _ _

lemma abs_dn_add_sub (v : UnitAddCircle) (n j : ℤ) : |dn v (n + j) - dn v j| ≤ dn v n := by
  have h1 := dn_add_le v n j
  have h2 := dn_add_le v (-n) (n + j)
  rw [dn_neg, neg_add_cancel_left] at h2
  rw [abs_le]
  constructor <;> linarith

lemma dn_pos {v : UnitAddCircle} (hv : ∀ n : ℤ, n • v = 0 → n = 0) {n : ℤ} (hn : n ≠ 0) :
    0 < dn v n :=
  norm_pos_iff.2 fun h => hn (hv n h)

/-- The data of one stage of the construction. -/
structure Lv where
  /-- Threshold below which a multiple of a rotation counts as a mark. -/
  a : ℝ
  /-- Distance which safe points keep from marks. -/
  R : ℤ
  /-- Lower bound for the gaps between marks. -/
  S : ℤ
  /-- Radius of the central graph. -/
  M : ℤ
  /-- Least length of a gap which can be joined. -/
  L : ℤ
  /-- The central graph. -/
  B : ℤ → ℝ

/-- The point `(x, y)` is far from all marks of levels `1` to `k`. -/
def Safe (v w : UnitAddCircle) (l : ℕ → Lv) (k : ℕ) (x y : ℤ) : Prop :=
  ∀ i, 1 ≤ i → i ≤ k →
    (∀ n, dn v n ≤ (l i).a → (l i).R < |x - n|) ∧ (∀ m, dn w m ≤ (l i).a → (l i).R < |y - m|)

/-- `F` on `[x0, x1]` contains the central graph of level `i - 1` translated to `(n, m)`. -/
def Copy (l : ℕ → Lv) (i : ℕ) (F : ℤ → ℝ) (x0 x1 n m : ℤ) : Prop :=
  x0 ≤ n - (l (i - 1)).M ∧ n + (l (i - 1)).M ≤ x1 ∧
    ∀ j, |j| ≤ (l (i - 1)).M → F (n + j) = m + (l (i - 1)).B j

/-- An increasing graph obeying the rules of levels `1` to `k`. -/
structure Adm (v w : UnitAddCircle) (l : ℕ → Lv) (k : ℕ) (F : ℤ → ℝ)
    (x0 x1 y0 y1 : ℤ) : Prop where
  /-- The graph is increasing. -/
  mono : StrictMonoOn F (Icc x0 x1)
  /-- Value at the left end. -/
  left : F x0 = y0
  /-- Value at the right end. -/
  right : F x1 = y1
  /-- Each horizontal mark carries a copy of a central graph. -/
  hor : ∀ i, 1 ≤ i → i ≤ k → ∀ n ∈ Icc x0 x1, dn v n ≤ (l i).a →
    ∃ m, dn w m < (1 / 2) ^ i ∧ Copy l i F x0 x1 n m
  /-- Each vertical mark carries a copy of a central graph. -/
  ver : ∀ i, 1 ≤ i → i ≤ k → ∀ m ∈ Icc y0 y1, dn w m ≤ (l i).a →
    ∃ n, dn v n < (1 / 2) ^ i ∧ Copy l i F x0 x1 n m

/-- The two points are far apart and the slope between them is close to `1`. -/
def Link (l : ℕ → Lv) (k : ℕ) (x0 y0 x1 y1 : ℤ) : Prop :=
  (l k).L ≤ x1 - x0 ∧
    |((y1 : ℝ) - y0) - ((x1 : ℝ) - x0)| ≤ (1 / 2) ^ (k + 2) * ((x1 : ℝ) - x0)

/-- Any two linked safe points are joined by an admissible graph. -/
def Joinable (v w : UnitAddCircle) (l : ℕ → Lv) (k : ℕ) : Prop :=
  ∀ x0 y0 x1 y1, Safe v w l k x0 y0 → Safe v w l k x1 y1 → Link l k x0 y0 x1 y1 →
    ∃ F, Adm v w l k F x0 x1 y0 y1

/-- The inductive hypothesis at level `k`. -/
structure Good (v w : UnitAddCircle) (l : ℕ → Lv) (k : ℕ) : Prop where
  /-- The radii grow. -/
  radius : ∀ i ≤ k, (i : ℤ) + 1 ≤ (l i).M
  /-- Central graphs fix the origin. -/
  center : ∀ i ≤ k, (l i).B 0 = 0
  /-- The joining length is positive. -/
  lpos : 1 ≤ (l k).L
  /-- Properties of the thresholds and spacings. -/
  marks : ∀ i, 1 ≤ i → i ≤ k →
    0 < (l i).a ∧ (∀ n, dn v n ≠ (l i).a) ∧ (∀ n, dn w n ≠ (l i).a) ∧ 0 ≤ (l i).R ∧
      2 ^ (i + 3) * (2 * (l i).R + 1) ≤ (l i).S ∧
      (∀ n n', dn v n ≤ (l i).a → dn v n' ≤ (l i).a → n ≠ n' → (l i).S < |n - n'|) ∧
      (∀ n n', dn w n ≤ (l i).a → dn w n' ≤ (l i).a → n ≠ n' → (l i).S < |n - n'|)
  /-- The central graphs are nested. -/
  nest : ∀ i < k, (l i).M ≤ (l (i + 1)).M ∧
    ∀ j, |j| ≤ (l i).M → (l (i + 1)).B j = (l i).B j
  /-- The corner of the central graph is safe. -/
  safe_top : Safe v w l k (l k).M (l k).M
  /-- The central graph is admissible. -/
  block : Adm v w l k (l k).B (-(l k).M) (l k).M (-(l k).M) (l k).M
  /-- Distant safe points can be joined. -/
  join : Joinable v w l k

variable {v w : UnitAddCircle} {l l' : ℕ → Lv} {k : ℕ}

lemma safe_congr (h : ∀ i ≤ k, l i = l' i) (x y : ℤ) :
    Safe v w l k x y ↔ Safe v w l' k x y := by
  refine forall_congr' fun i => imp_congr_right fun _ => imp_congr_right fun hi => ?_
  rw [h i hi]

lemma copy_congr (h : ∀ i ≤ k, l i = l' i) {i : ℕ} (hi : i ≤ k + 1) (F : ℤ → ℝ)
    (x0 x1 n m : ℤ) : Copy l i F x0 x1 n m ↔ Copy l' i F x0 x1 n m := by
  unfold Copy
  rw [h (i - 1) (by lia)]

lemma adm_congr (h : ∀ i ≤ k, l i = l' i) {F : ℤ → ℝ} {x0 x1 y0 y1 : ℤ}
    (hF : Adm v w l k F x0 x1 y0 y1) : Adm v w l' k F x0 x1 y0 y1 := by
  refine ⟨hF.mono, hF.left, hF.right, ?_, ?_⟩
  · intro i h1 hi n hn hd
    rw [← h i hi] at hd
    obtain ⟨m, hm, hc⟩ := hF.hor i h1 hi n hn hd
    exact ⟨m, hm, (copy_congr h (by lia) ..).1 hc⟩
  · intro i h1 hi m hm hd
    rw [← h i hi] at hd
    obtain ⟨n, hn, hc⟩ := hF.ver i h1 hi m hm hd
    exact ⟨n, hn, (copy_congr h (by lia) ..).1 hc⟩

lemma join_congr (h : ∀ i ≤ k, l i = l' i) (hj : Joinable v w l k) :
    Joinable v w l' k := by
  intro x0 y0 x1 y1 h0 h1 hL
  unfold Link at hL
  rw [← h k le_rfl] at hL
  obtain ⟨F, hF⟩ := hj x0 y0 x1 y1 ((safe_congr h ..).2 h0) ((safe_congr h ..).2 h1) hL
  exact ⟨F, adm_congr h hF⟩

lemma good_congr (h : ∀ i ≤ k, l i = l' i) (hg : Good v w l k) : Good v w l' k where
  radius i hi := h i hi ▸ hg.radius i hi
  center i hi := h i hi ▸ hg.center i hi
  lpos := h k le_rfl ▸ hg.lpos
  marks i h1 hi := h i hi ▸ hg.marks i h1 hi
  nest i hi := by
    rw [← h i hi.le, ← h (i + 1) hi]
    exact hg.nest i hi
  safe_top := by
    rw [← h k le_rfl]
    exact (safe_congr h ..).1 hg.safe_top
  block := by
    rw [← h k le_rfl]
    exact adm_congr h hg.block
  join := join_congr h hg.join

lemma safe_neg {x y : ℤ} (h : Safe v w l k x y) : Safe v w l k (-x) (-y) := by
  intro i h1 hi
  refine ⟨fun n hn => ?_, fun n hn => ?_⟩
  · have := (h i h1 hi).1 (-n) (by rwa [dn_neg])
    rwa [show -x - n = -(x - -n) by ring, abs_neg]
  · have := (h i h1 hi).2 (-n) (by rwa [dn_neg])
    rwa [show -y - n = -(y - -n) by ring, abs_neg]

lemma copy_left {i : ℕ} {F G : ℤ → ℝ} {x0 x1 x2 n m : ℤ} (h12 : x1 ≤ x2)
    (h : Copy l i F x0 x1 n m) : Copy l i (fun x => if x ≤ x1 then F x else G x) x0 x2 n m := by
  refine ⟨h.1, h.2.1.trans h12, fun j hj => ?_⟩
  have := (abs_le.1 hj).2
  have := h.2.1
  simp only [ite_eq_left (show n + j ≤ x1 by lia)]
  exact h.2.2 j hj

lemma copy_right {i : ℕ} {F G : ℤ → ℝ} {x0 x1 x2 n m : ℤ} (h01 : x0 ≤ x1)
    (hFG : F x1 = G x1) (h : Copy l i G x1 x2 n m) :
    Copy l i (fun x => if x ≤ x1 then F x else G x) x0 x2 n m := by
  refine ⟨h01.trans h.1, h.2.1, fun j hj => ?_⟩
  have := (abs_le.1 hj).1
  have := h.1
  rw [← h.2.2 j hj]
  dsimp only
  split_ifs with hx
  · rw [show n + j = x1 by lia, hFG]
  · rfl

lemma adm_glue {F G : ℤ → ℝ} {x0 x1 x2 y0 y1 y2 : ℤ}
    (hF : Adm v w l k F x0 x1 y0 y1) (hG : Adm v w l k G x1 x2 y1 y2)
    (h01 : x0 ≤ x1) (h12 : x1 ≤ x2) :
    Adm v w l k (fun x => if x ≤ x1 then F x else G x) x0 x2 y0 y2 := by
  have hFG : F x1 = G x1 := by rw [hF.right, hG.left]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i hi j hj hij
    dsimp only
    split_ifs with h1 h2 h2
    · exact hF.mono ⟨hi.1, h1⟩ ⟨hj.1, h2⟩ hij
    · have h3 : F i ≤ F x1 := hF.mono.monotoneOn ⟨hi.1, h1⟩ ⟨h01, le_rfl⟩ h1
      have h4 : G x1 < G j := hG.mono ⟨le_rfl, h12⟩ ⟨by lia, hj.2⟩ (by lia)
      linarith
    · lia
    · exact hG.mono ⟨by lia, hi.2⟩ ⟨by lia, hj.2⟩ hij
  · simp only [ite_eq_left h01, hF.left]
  · split_ifs with h
    · obtain rfl : x1 = x2 := le_antisymm h12 h
      rw [hFG, hG.right]
    · exact hG.right
  · intro i h1 hi n hn hd
    by_cases hn1 : n ≤ x1
    · obtain ⟨m, hm, hc⟩ := hF.hor i h1 hi n ⟨hn.1, hn1⟩ hd
      exact ⟨m, hm, copy_left h12 hc⟩
    · obtain ⟨m, hm, hc⟩ := hG.hor i h1 hi n ⟨by lia, hn.2⟩ hd
      exact ⟨m, hm, copy_right h01 hFG hc⟩
  · intro i h1 hi m hm hd
    by_cases hm1 : m ≤ y1
    · obtain ⟨n, hn, hc⟩ := hF.ver i h1 hi m ⟨hm.1, hm1⟩ hd
      exact ⟨n, hn, copy_left h12 hc⟩
    · obtain ⟨n, hn, hc⟩ := hG.ver i h1 hi m ⟨by lia, hm.2⟩ hd
      exact ⟨n, hn, copy_right h01 hFG hc⟩

/-- Inserting translated central graphs at a sparse set of centres and filling the gaps. -/
lemma chain (hM : 0 ≤ (l k).M) (hL : 1 ≤ (l k).L) (hj : Joinable v w l k)
    (C : Finset (ℤ × ℤ)) (x1 y1 : ℤ) (h1 : Safe v w l k x1 y1) :
    ∀ x0 y0 : ℤ, Safe v w l k x0 y0 →
      (∀ c ∈ C, Adm v w l k (fun x => c.2 + (l k).B (x - c.1))
          (c.1 - (l k).M) (c.1 + (l k).M) (c.2 - (l k).M) (c.2 + (l k).M) ∧
        Safe v w l k (c.1 - (l k).M) (c.2 - (l k).M) ∧
        Safe v w l k (c.1 + (l k).M) (c.2 + (l k).M)) →
      (C = ∅ → Link l k x0 y0 x1 y1) →
      (∀ c ∈ C, Link l k x0 y0 (c.1 - (l k).M) (c.2 - (l k).M)) →
      (∀ c ∈ C, Link l k (c.1 + (l k).M) (c.2 + (l k).M) x1 y1) →
      (∀ c ∈ C, ∀ c' ∈ C, c ≠ c' →
        Link l k (c.1 + (l k).M) (c.2 + (l k).M) (c'.1 - (l k).M) (c'.2 - (l k).M) ∨
        Link l k (c'.1 + (l k).M) (c'.2 + (l k).M) (c.1 - (l k).M) (c.2 - (l k).M)) →
      ∃ F, Adm v w l k F x0 x1 y0 y1 ∧ ∀ c ∈ C, Copy l (k + 1) F x0 x1 c.1 c.2 := by
  induction C using Finset.strongInduction with
  | H C ih =>
    intro x0 y0 h0 hblock he hstart hend hpair
    rcases C.eq_empty_or_nonempty with hC | hC
    · obtain ⟨F, hF⟩ := hj x0 y0 x1 y1 h0 h1 (he hC)
      exact ⟨F, hF, by simp [hC]⟩
    obtain ⟨c, hc, hmin'⟩ := C.exists_min_image Prod.fst hC
    set s := C.erase c with hs
    have hcs : c ∉ s := Finset.notMem_erase c C
    have hsub : ∀ d ∈ s, d ∈ C := fun d hd => Finset.mem_of_mem_erase hd
    have hmin : ∀ d ∈ s, c.1 ≤ d.1 := fun d hd => hmin' d (hsub d hd)
    obtain ⟨hB, hS1, hS2⟩ := hblock c hc
    obtain ⟨G1, hG1⟩ := hj _ _ _ _ h0 hS1 (hstart c hc)
    obtain ⟨G3, hG3, hcop⟩ := ih s (Finset.erase_ssubset hc) (c.1 + (l k).M) (c.2 + (l k).M) hS2
      (fun d hd => hblock d (hsub d hd)) (fun _ => hend c hc)
      (fun d hd => by
        have hne : c ≠ d := fun h => hcs (h ▸ hd)
        rcases hpair c hc d (hsub d hd) hne with h | h
        · exact h
        · have := h.1
          have := hmin d hd
          lia)
      (fun d hd => hend d (hsub d hd))
      (fun d hd e he => hpair d (hsub d hd) e (hsub e he))
    have o1 : x0 ≤ c.1 - (l k).M := by
      have := (hstart c hc).1
      lia
    have o2 : c.1 + (l k).M ≤ x1 := by
      have := (hend c hc).1
      lia
    have o3 : c.1 - (l k).M ≤ c.1 + (l k).M := by lia
    have h23 := adm_glue hB hG3 o3 o2
    have hFG : (c.2 : ℝ) + (l k).B (c.1 + (l k).M - c.1) = G3 (c.1 + (l k).M) := by
      rw [hB.right, hG3.left]
    have hjoin : G1 (c.1 - (l k).M) =
        (fun x => if x ≤ c.1 + (l k).M then (c.2 : ℝ) + (l k).B (x - c.1) else G3 x)
          (c.1 - (l k).M) := by
      exact hG1.right.trans h23.left.symm
    refine ⟨_, adm_glue hG1 h23 o1 (o3.trans o2), fun d hd => ?_⟩
    rcases eq_or_ne d c with rfl | hne
    · refine copy_right o1 hjoin (copy_left o2 ⟨?_, ?_, fun j _ => ?_⟩)
      · simp
      · simp
      · simp
    · exact copy_right o1 hjoin (copy_right o3 hFG (hcop d (Finset.mem_erase.2 ⟨hne, hd⟩)))

lemma exists_pos_le (s : Finset ℝ) (hs : ∀ x ∈ s, 0 < x) : ∃ ε > 0, ∀ x ∈ s, ε ≤ x := by
  induction s using Finset.induction with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a s _ ih =>
    obtain ⟨ε, hε, h⟩ := ih fun x hx => hs x (Finset.mem_insert_of_mem hx)
    refine ⟨min a ε, lt_min (hs a (Finset.mem_insert_self ..)) hε, fun x hx => ?_⟩
    rcases Finset.mem_insert.1 hx with rfl | hx
    · exact min_le_left ..
    · exact (min_le_right ..).trans (h x hx)

lemma exists_gap (v : UnitAddCircle) (N : ℤ) (C : Finset ℝ) :
    ∃ b > 0, ∀ j : ℤ, |j| ≤ N → ∀ c ∈ C, dn v j ≠ c → b ≤ |dn v j - c| := by
  obtain ⟨b, hb, h⟩ := exists_pos_le
    ((((Finset.Icc (-N) N) ×ˢ C).image fun p => |dn v p.1 - p.2|).filter (0 < ·))
    (fun x hx => (Finset.mem_filter.1 hx).2)
  refine ⟨b, hb, fun j hj c hc hne => h _ (Finset.mem_filter.2 ⟨?_, ?_⟩)⟩
  · exact Finset.mem_image.2
      ⟨(j, c), Finset.mem_product.2 ⟨Finset.mem_Icc.2 (abs_le.1 hj), hc⟩, rfl⟩
  · exact abs_pos.2 (sub_ne_zero.2 hne)

lemma exists_syndetic {v : UnitAddCircle} (hv : ∀ n : ℤ, n • v = 0 → n = 0) {b : ℝ}
    (hb : 0 < b) : ∃ H : ℤ, ∀ x : ℤ, ∃ j : ℤ, |j - x| ≤ H ∧ dn v j < b := by
  have hord : addOrderOf v = 0 := by
    rw [addOrderOf_eq_zero_iff']
    intro n hn h
    have := hv n (by rwa [natCast_zsmul])
    lia
  have hd : DenseRange fun n : ℤ => n • v := AddCircle.denseRange_zsmul_iff.2 hord
  have hcover : (univ : Set UnitAddCircle) ⊆ ⋃ j : ℤ, {z | ‖z + j • v‖ < b} := by
    intro z _
    obtain ⟨j, hj⟩ := hd.exists_dist_lt (-z) hb
    refine mem_iUnion.2 ⟨j, ?_⟩
    rw [dist_comm, dist_eq_norm, sub_neg_eq_add, add_comm] at hj
    exact hj
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _
    (fun j : ℤ => isOpen_lt (continuous_id.add continuous_const).norm continuous_const) hcover
  refine ⟨∑ j ∈ t, |j|, fun x => ?_⟩
  obtain ⟨j, hj, hz⟩ := mem_iUnion₂.1 (ht (mem_univ (x • v)))
  refine ⟨x + j, ?_, ?_⟩
  · rw [add_sub_cancel_left]
    exact Finset.single_le_sum (f := fun j : ℤ => |j|) (fun _ _ => abs_nonneg _) hj
  · rw [dn, add_smul]
    exact hz

lemma exists_syndetic_real {v : UnitAddCircle} (hv : ∀ n : ℤ, n • v = 0 → n = 0) {b : ℝ}
    (hb : 0 < b) : ∃ H : ℤ, 1 ≤ H ∧ ∀ H' : ℤ, H ≤ H' → ∀ x : ℝ,
      ∃ j : ℤ, |(j : ℝ) - x| ≤ H' ∧ dn v j < b := by
  obtain ⟨H, hH⟩ := exists_syndetic hv hb
  refine ⟨max 1 (H + 1), le_max_left .., fun H' hH' x => ?_⟩
  obtain ⟨j, hj, hd⟩ := hH ⌊x⌋
  refine ⟨j, ?_, hd⟩
  have h1 : |(j : ℝ) - ⌊x⌋| ≤ H := by exact_mod_cast hj
  have h2 : |(⌊x⌋ : ℝ) - x| ≤ 1 := by
    rw [abs_le]
    constructor <;> linarith [Int.floor_le x, Int.lt_floor_add_one x]
  have h3 : ((H + 1 : ℤ) : ℝ) ≤ H' := by exact_mod_cast (le_max_right 1 (H + 1)).trans hH'
  push_cast at h3
  linarith [abs_sub_le (j : ℝ) ⌊x⌋ x]

open Classical in
lemma card_bad (v : UnitAddCircle) {a : ℝ} {R S : ℤ} (hR : 0 ≤ R) (hS : 0 < S)
    (hsp : ∀ n n', dn v n ≤ a → dn v n' ≤ a → n ≠ n' → S < |n - n'|) {i : ℕ}
    (hRS : 2 ^ (i + 3) * (2 * R + 1) ≤ S) (N K : ℤ) (hK : 0 ≤ K) :
    ((((Finset.Icc N (N + K)).filter fun x => ∃ n, dn v n ≤ a ∧ |x - n| ≤ R).card : ℕ) : ℝ) ≤
      K * (1 / 2) ^ (i + 3) + 3 * R + 1 := by
  set P := (Finset.Icc (N - R) (N + K + R)).filter fun n => dn v n ≤ a with hP
  have hq : 0 ≤ (K + 2 * R) / S := Int.ediv_nonneg (by lia) hS.le
  have hPc : (P.card : ℤ) ≤ (K + 2 * R) / S + 1 := by
    have : P.card ≤ (Finset.Icc 0 ((K + 2 * R) / S)).card := by
      refine Finset.card_le_card_of_injOn (fun n => (n - (N - R)) / S) (fun n hn => ?_) ?_
      · rw [Finset.mem_coe, hP, Finset.mem_filter, Finset.mem_Icc] at hn
        rw [Finset.mem_coe, Finset.mem_Icc]
        exact ⟨Int.ediv_nonneg (by lia) hS.le, Int.ediv_le_ediv hS (by lia)⟩
      · intro n hn n' hn' he
        rw [Finset.mem_coe, hP, Finset.mem_filter] at hn hn'
        by_contra hne
        have h1 := hsp n n' hn.2 hn'.2 hne
        have e1 := Int.mul_ediv_add_emod (n - (N - R)) S
        have e2 := Int.mul_ediv_add_emod (n' - (N - R)) S
        have := Int.emod_nonneg (n - (N - R)) hS.ne'
        have := Int.emod_nonneg (n' - (N - R)) hS.ne'
        have := Int.emod_lt_of_pos (n - (N - R)) hS
        have := Int.emod_lt_of_pos (n' - (N - R)) hS
        dsimp only at he
        rw [he] at e1
        have : |n - n'| < S := abs_lt.2 ⟨by lia, by lia⟩
        lia
    rw [Int.card_Icc] at this
    lia
  have hsub : ((Finset.Icc N (N + K)).filter fun x => ∃ n, dn v n ≤ a ∧ |x - n| ≤ R) ⊆
      P.biUnion fun n => Finset.Icc (n - R) (n + R) := by
    intro x hx
    obtain ⟨hx1, n, hn, hxn⟩ := Finset.mem_filter.1 hx
    rw [Finset.mem_Icc] at hx1
    rw [abs_le] at hxn
    refine Finset.mem_biUnion.2 ⟨n, Finset.mem_filter.2 ⟨Finset.mem_Icc.2 (by lia), hn⟩, ?_⟩
    exact Finset.mem_Icc.2 (by lia)
  have hcard := (Finset.card_le_card hsub).trans
    (Finset.card_biUnion_le_card_mul P _ (2 * R + 1).toNat fun n _ => by
      rw [Int.card_Icc]
      exact le_of_eq (by congr 1; ring))
  have hZ : ((((Finset.Icc N (N + K)).filter fun x => ∃ n, dn v n ≤ a ∧ |x - n| ≤ R).card : ℕ) : ℤ)
      ≤ ((K + 2 * R) / S + 1) * (2 * R + 1) := by
    refine le_trans (Int.ofNat_le.2 hcard) ?_
    rw [Nat.cast_mul, Int.toNat_of_nonneg (by lia)]
    exact mul_le_mul_of_nonneg_right hPc (by lia)
  have hmain : (K + 2 * R) / S * (2 * R + 1) * 2 ^ (i + 3) ≤ K + 2 * R := by
    calc (K + 2 * R) / S * (2 * R + 1) * 2 ^ (i + 3)
        = (K + 2 * R) / S * (2 ^ (i + 3) * (2 * R + 1)) := by ring
      _ ≤ (K + 2 * R) / S * S := mul_le_mul_of_nonneg_left hRS hq
      _ ≤ K + 2 * R := Int.ediv_mul_le _ hS.ne'
  have hZr := (Int.cast_le (R := ℝ)).2 hZ
  have hmr := (Int.cast_le (R := ℝ)).2 hmain
  rw [Int.cast_natCast] at hZr
  refine hZr.trans ?_
  generalize (K + 2 * R) / S = q at hmr ⊢
  push_cast at hmr ⊢
  have hR' : (0 : ℝ) ≤ R := by exact_mod_cast hR
  have h2 : (0 : ℝ) < 2 ^ (i + 3) := by positivity
  have h8 : (8 : ℝ) ≤ 2 ^ (i + 3) := by
    calc (8 : ℝ) = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ (i + 3) := pow_le_pow_right₀ one_le_two (by lia)
  have key : (q : ℝ) * (2 * R + 1) ≤ K * (1 / 2) ^ (i + 3) + R := by
    rw [one_div_pow, mul_one_div, div_add' _ _ _ h2.ne', le_div_iff₀ h2]
    nlinarith [mul_le_mul_of_nonneg_left h8 hR']
  linear_combination key

lemma sum_half (k : ℕ) : ∑ i ∈ Finset.Icc 1 k, (1 / 2 : ℝ) ^ (i + 2) ≤ 1 / 4 := by
  have : ∀ k : ℕ, ∑ i ∈ Finset.Icc 1 k, (1 / 2 : ℝ) ^ (i + 2) = 1 / 4 - (1 / 2) ^ (k + 2) := by
    intro k
    induction k with
    | zero => norm_num
    | succ k ih =>
      rw [Finset.sum_Icc_succ_top (by lia), ih]
      ring
  rw [this]
  have : (0 : ℝ) ≤ (1 / 2) ^ (k + 2) := by positivity
  linarith

/-- There are arbitrarily large safe diagonal points. -/
lemma exists_safe (hg : Good v w l k) (N : ℤ) : ∃ M, N ≤ M ∧ Safe v w l k M M := by
  classical
  set E : ℤ := ∑ i ∈ Finset.Icc 1 k, (6 * (l i).R + 2) with hE
  have hE0 : 0 ≤ E := Finset.sum_nonneg fun i hi => by
    rw [Finset.mem_Icc] at hi
    have := (hg.marks i hi.1 hi.2).2.2.2.1
    lia
  set K := 2 * E + 2 with hK
  let bad (u : UnitAddCircle) (i : ℕ) : Finset ℤ :=
    (Finset.Icc N (N + K)).filter fun x => ∃ n, dn u n ≤ (l i).a ∧ |x - n| ≤ (l i).R
  set U := (Finset.Icc 1 k).biUnion fun i => bad v i ∪ bad w i with hU
  have hterm : ∀ i ∈ Finset.Icc 1 k, (((bad v i ∪ bad w i).card : ℕ) : ℝ) ≤
      K * (1 / 2) ^ (i + 2) + ((6 * (l i).R + 2 : ℤ) : ℝ) := by
    intro i hi
    rw [Finset.mem_Icc] at hi
    obtain ⟨-, -, -, hR, hRS, hsv, hsw⟩ := hg.marks i hi.1 hi.2
    have hS : 0 < (l i).S := lt_of_lt_of_le (mul_pos (by positivity) (by lia)) hRS
    have h1 := card_bad v hR hS hsv hRS N K (by lia)
    have h2 := card_bad w hR hS hsw hRS N K (by lia)
    have h3 := (Nat.cast_le (α := ℝ)).2 (Finset.card_union_le (bad v i) (bad w i))
    rw [Nat.cast_add] at h3
    refine h3.trans ((add_le_add h1 h2).trans (le_of_eq ?_))
    push_cast
    ring
  have hUc : ((U.card : ℕ) : ℝ) < K + 1 := by
    have h1 := (Nat.cast_le (α := ℝ)).2
      (Finset.card_biUnion_le (s := Finset.Icc 1 k) (t := fun i => bad v i ∪ bad w i))
    rw [Nat.cast_sum, ← hU] at h1
    have h2 := h1.trans (Finset.sum_le_sum hterm)
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Int.cast_sum, ← hE] at h2
    have hK' : (K : ℝ) = 2 * E + 2 := by exact_mod_cast hK
    have hK0 : (0 : ℝ) ≤ K := by exact_mod_cast (show (0 : ℤ) ≤ K by lia)
    have hE' : (0 : ℝ) ≤ E := by exact_mod_cast hE0
    have := mul_le_mul_of_nonneg_left (sum_half k) hK0
    linarith
  have : ¬ Finset.Icc N (N + K) ⊆ U := by
    intro h
    have h1 := Finset.card_le_card h
    rw [Int.card_Icc] at h1
    have h2 : (U.card : ℤ) < K + 1 := by exact_mod_cast hUc
    lia
  obtain ⟨M, hM, hMU⟩ := Finset.not_subset.1 this
  refine ⟨M, (Finset.mem_Icc.1 hM).1, fun i h1 hi => ?_⟩
  have hnot : ∀ u, (u = v ∨ u = w) → ∀ n, dn u n ≤ (l i).a → (l i).R < |M - n| := by
    intro u hu n hn
    by_contra hc
    apply hMU
    refine Finset.mem_biUnion.2 ⟨i, Finset.mem_Icc.2 ⟨h1, hi⟩, Finset.mem_union.2 ?_⟩
    have hb : M ∈ bad u i := Finset.mem_filter.2 ⟨hM, n, hn, not_lt.1 hc⟩
    rcases hu with h | h
    · exact .inl (h ▸ hb)
    · exact .inr (h ▸ hb)
  exact ⟨hnot v (.inl rfl), hnot w (.inr rfl)⟩

/-- Small translations of the central graph remain admissible with safe ends. -/
lemma translate (hg : Good v w l k) {N : ℤ} (hN : (l k).M ≤ N)
    (hNR : ∀ i, 1 ≤ i → i ≤ k → (l k).M + (l i).R ≤ N) {b : ℝ}
    (hsv : ∀ n j : ℤ, dn v n < b → |j| ≤ N → ∀ i, 1 ≤ i → i ≤ k →
      (dn v (n + j) ≤ (l i).a ↔ dn v j ≤ (l i).a) ∧
      (dn v j < (1 / 2) ^ i → dn v (n + j) < (1 / 2) ^ i))
    (hsw : ∀ n j : ℤ, dn w n < b → |j| ≤ N → ∀ i, 1 ≤ i → i ≤ k →
      (dn w (n + j) ≤ (l i).a ↔ dn w j ≤ (l i).a) ∧
      (dn w j < (1 / 2) ^ i → dn w (n + j) < (1 / 2) ^ i))
    (n m : ℤ) (hn : dn v n < b) (hm : dn w m < b) :
    Adm v w l k (fun x => m + (l k).B (x - n)) (n - (l k).M) (n + (l k).M)
        (m - (l k).M) (m + (l k).M) ∧
      Safe v w l k (n - (l k).M) (m - (l k).M) ∧ Safe v w l k (n + (l k).M) (m + (l k).M) := by
  set M := (l k).M with hMdef
  set B := (l k).B with hBdef
  have hM0 : 0 ≤ M := by
    have := hg.radius k le_rfl
    lia
  have hB := hg.block
  rw [← hMdef, ← hBdef] at hB
  have hMi : ∀ i, 1 ≤ i → i ≤ k → 0 ≤ (l (i - 1)).M := fun i _ hi => by
    have := hg.radius (i - 1) (by lia)
    lia
  have hBrange : ∀ x, -M ≤ x → x ≤ M → (-M : ℝ) ≤ B x ∧ B x ≤ M := by
    intro x h1 h2
    have a1 := hB.mono.monotoneOn ⟨le_rfl, by lia⟩ ⟨h1, h2⟩ h1
    have a2 := hB.mono.monotoneOn ⟨h1, h2⟩ ⟨by lia, le_rfl⟩ h2
    rw [hB.left] at a1
    rw [hB.right] at a2
    push_cast at a1 a2
    exact ⟨a1, a2⟩
  have hcen : ∀ i, 1 ≤ i → i ≤ k → ∀ p q, Copy l i B (-M) M p q → B p = q := by
    intro i h1 hi p q hc
    have := hc.2.2 0 (by simpa using hMi i h1 hi)
    rwa [add_zero, hg.center (i - 1) (by lia), add_zero] at this
  have hsafe : ∀ e : ℤ, (e = M ∨ e = -M) → Safe v w l k (n + e) (m + e) := by
    intro e he i h1 hi
    have hbase : Safe v w l k e e := by
      rcases he with rfl | rfl
      · exact hg.safe_top
      · exact safe_neg hg.safe_top
    have hR := hNR i h1 hi
    have he1 : |e| ≤ M := by rcases he with rfl | rfl <;> simp [abs_of_nonneg hM0]
    have key : ∀ (u : UnitAddCircle) (t : ℤ),
        (∀ j : ℤ, |j| ≤ N → (dn u (t + j) ≤ (l i).a → dn u j ≤ (l i).a)) →
        (∀ p, dn u p ≤ (l i).a → (l i).R < |e - p|) →
        ∀ p, dn u p ≤ (l i).a → (l i).R < |t + e - p| := by
      intro u t h1' h2' p hp
      by_contra hc
      rw [not_lt, abs_le] at hc
      rw [abs_le] at he1
      have hj : |p - t| ≤ N := abs_le.2 ⟨by lia, by lia⟩
      have := h2' (p - t) (h1' _ hj (by rwa [add_sub_cancel]))
      rw [lt_abs] at this
      lia
    exact ⟨key v n (fun j hj => (hsv n j hn hj i h1 hi).1.1) (hbase i h1 hi).1,
      key w m (fun j hj => (hsw m j hm hj i h1 hi).1.1) (hbase i h1 hi).2⟩
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · intro x hx y hy hxy
    have := hB.mono (a := x - n) ⟨by linarith [hx.1], by linarith [hx.2]⟩
      (b := y - n) ⟨by linarith [hy.1], by linarith [hy.2]⟩ (by lia)
    dsimp only
    linarith
  · rw [show n - M - n = -M by ring, hB.left]
    push_cast
    ring
  · rw [show n + M - n = M by ring, hB.right]
    push_cast
    ring
  · intro i h1 hi p hp hd
    have hj : |p - n| ≤ M := abs_le.2 ⟨by linarith [hp.1], by linarith [hp.2]⟩
    have hd' : dn v (p - n) ≤ (l i).a :=
      (hsv n (p - n) hn (hj.trans hN) i h1 hi).1.1 (by rwa [add_sub_cancel])
    obtain ⟨q, hq, hc⟩ := hB.hor i h1 hi (p - n) (abs_le.1 hj) hd'
    have hBq := hcen i h1 hi _ _ hc
    have hqM : |q| ≤ M := by
      have := hBrange (p - n) (abs_le.1 hj).1 (abs_le.1 hj).2
      rw [hBq] at this
      exact abs_le.2 ⟨by exact_mod_cast this.1, by exact_mod_cast this.2⟩
    refine ⟨m + q, (hsw m q hm (hqM.trans hN) i h1 hi).2 hq, ?_, ?_, fun t ht => ?_⟩
    · linarith [hc.1]
    · linarith [hc.2.1]
    · dsimp only
      rw [show p + t - n = p - n + t by ring, hc.2.2 t ht]
      push_cast
      ring
  · intro i h1 hi q hq hd
    have hj : |q - m| ≤ M := abs_le.2 ⟨by linarith [hq.1], by linarith [hq.2]⟩
    have hd' : dn w (q - m) ≤ (l i).a :=
      (hsw m (q - m) hm (hj.trans hN) i h1 hi).1.1 (by rwa [add_sub_cancel])
    obtain ⟨p, hp, hc⟩ := hB.ver i h1 hi (q - m) (abs_le.1 hj) hd'
    have hpM : |p| ≤ M := by
      have := hMi i h1 hi
      exact abs_le.2 ⟨by linarith [hc.1], by linarith [hc.2.1]⟩
    refine ⟨n + p, (hsv n p hn (hpM.trans hN) i h1 hi).2 hp, ?_, ?_, fun t ht => ?_⟩
    · linarith [hc.1]
    · linarith [hc.2.1]
    · dsimp only
      rw [show n + p + t - n = p + t by ring, hc.2.2 t ht]
      push_cast
      ring
  · exact hsafe (-M) (.inr rfl)
  · exact hsafe M (.inl rfl)

/-- The numerical estimate for a gap, in terms of the distance `D` between representatives. -/
lemma gap {s δ D du dv r H M T L X Y : ℝ} (hs : |s - 1| ≤ δ) (hδ : 0 < δ)
    (hδ8 : δ ≤ 1 / 8) (hH : 1 ≤ H) (hM : 0 ≤ M) (hT : L + 2 * H + 2 * M ≤ T)
    (hTδ : 5 * H + 2 * M + 4 * δ * (H + M) ≤ δ * T) (hD : T ≤ D)
    (hdu : |du| ≤ 2 * H) (hr : r ≤ 2 * M) (hL : 0 ≤ L)
    (hcase : |dv| ≤ 2 * H ∨ (50 * T ≤ δ * D ∧ |dv| ≤ 5 / 2 * T))
    (hX : X = D + du - r) (hY : Y = s * D + dv - r) :
    L ≤ X ∧ |Y - X| ≤ 2 * δ * X := by
  have h1 := abs_le.1 hdu
  have hXl : D - 2 * H - 2 * M ≤ X := by linarith
  refine ⟨by linarith, ?_⟩
  have hD0 : 0 ≤ D := by linarith
  have hT0 : 0 ≤ T := by linarith
  have hYX : |Y - X| ≤ δ * D + |dv| + 2 * H := by
    have h2 : Y - X = (s - 1) * D + dv - du := by rw [hX, hY]; ring
    have h3 : |(s - 1) * D| ≤ δ * D := by
      rw [abs_mul, abs_of_nonneg hD0]
      exact mul_le_mul_of_nonneg_right hs hD0
    rw [h2]
    linarith [abs_sub ((s - 1) * D + dv) du, abs_add_le ((s - 1) * D) dv]
  have h4 : 2 * δ * (D - 2 * H - 2 * M) ≤ 2 * δ * X :=
    mul_le_mul_of_nonneg_left hXl (by linarith)
  have hδT : δ * T ≤ 1 / 8 * T := mul_le_mul_of_nonneg_right hδ8 hT0
  have hδD : δ * T ≤ δ * D := mul_le_mul_of_nonneg_left hD hδ.le
  rcases hcase with h | ⟨h50, h⟩
  · linarith
  · have : 0 ≤ δ * (H + M) := mul_nonneg hδ.le (by linarith)
    linarith

/-- Multiples of an irrational rotation never have dyadic distance from `0`. -/
lemma dn_ne_half_pow {u : UnitAddCircle} (hu : ∀ n : ℤ, n • u = 0 → n = 0) (j : ℤ) {i : ℕ} :
    dn u j ≠ (1 / 2) ^ i := by
  intro h
  have hj0 : j ≠ 0 := by
    rintro rfl
    rw [dn_zero] at h
    exact (pow_pos (by norm_num : (0 : ℝ) < 1 / 2) i).ne h
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective u
  have h' : |(j : ℝ) * x - round ((j : ℝ) * x)| = (1 / 2) ^ i := by
    rw [← UnitAddCircle.norm_eq, ← h, dn, ← zsmul_eq_mul]
    rfl
  have h2 : ((2 ^ i * j : ℤ)) • (x : UnitAddCircle) = 0 := by
    rw [← AddCircle.coe_zsmul, AddCircle.coe_eq_zero_iff]
    have h3 : (2 : ℝ) ^ i * (1 / 2) ^ i = 1 := by
      rw [← mul_pow]
      norm_num
    rcases (abs_eq (by positivity)).1 h' with e | e
    · refine ⟨2 ^ i * round ((j : ℝ) * x) + 1, ?_⟩
      simp only [zsmul_eq_mul, mul_one]
      push_cast
      linear_combination (-(2 : ℝ) ^ i) * e - h3
    · refine ⟨2 ^ i * round ((j : ℝ) * x) - 1, ?_⟩
      simp only [zsmul_eq_mul, mul_one]
      push_cast
      linear_combination (-(2 : ℝ) ^ i) * e + h3
  have := hu _ h2
  exact (mul_ne_zero (pow_ne_zero i two_ne_zero) hj0) this

/-- Small phase shifts do not change the finitely many mark tests. -/
lemma shift {u : UnitAddCircle} (hu : ∀ n : ℤ, n • u = 0 → n = 0) {N : ℤ} {C : Finset ℝ} {b b' : ℝ}
    (hbb : b ≤ b') (hne : ∀ i, 1 ≤ i → i ≤ k → ∀ n, dn u n ≠ (l i).a)
    (hgap : ∀ j : ℤ, |j| ≤ N → ∀ c ∈ C, dn u j ≠ c → b' ≤ |dn u j - c|)
    (hC : ∀ i, 1 ≤ i → i ≤ k → (l i).a ∈ C ∧ (1 / 2 : ℝ) ^ i ∈ C) :
    ∀ n j : ℤ, dn u n < b → |j| ≤ N → ∀ i, 1 ≤ i → i ≤ k →
      (dn u (n + j) ≤ (l i).a ↔ dn u j ≤ (l i).a) ∧
      (dn u j < (1 / 2) ^ i → dn u (n + j) < (1 / 2) ^ i) := by
  intro n j hn hj i h1 hi
  have habs := abs_le.1 (abs_dn_add_sub u n j)
  have g1 := hgap j hj _ (hC i h1 hi).1 (hne i h1 hi j)
  have g2 := hgap j hj _ (hC i h1 hi).2 (dn_ne_half_pow hu j)
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, fun h => ?_⟩
  · by_contra hc
    rw [abs_of_pos (by linarith)] at g1
    linarith
  · rw [abs_of_nonpos (by linarith)] at g1
    linarith
  · rw [abs_of_neg (by linarith)] at g2
    linarith

/-- The position `q` represents the centre `c`, with errors `du` and `dv`, on the line of slope
`s` through `(x0, y0)`. -/
def Rep (s : ℝ) (x0 y0 x1 R H T : ℤ) (c : ℤ × ℤ) (q du dv : ℝ) : Prop :=
  (c.1 : ℝ) = q + du ∧ (c.2 : ℝ) = y0 + s * (q - x0) + dv ∧ 4 / 5 * (R : ℝ) ≤ q - x0 ∧
    4 / 5 * (R : ℝ) ≤ x1 - q ∧ |du| ≤ H ∧ |dv| ≤ 5 / 4 * T

/-- Two centres have well separated representatives. -/
def Sep (s : ℝ) (x0 y0 x1 R H T : ℤ) (c c' : ℤ × ℤ) : Prop :=
  ∃ q du dv q' du' dv', Rep s x0 y0 x1 R H T c q du dv ∧ Rep s x0 y0 x1 R H T c' q' du' dv' ∧
    (T : ℝ) ≤ |q - q'| ∧ ((|dv| ≤ H ∧ |dv'| ≤ H) ∨ (R : ℝ) / 2 ≤ |q - q'|)

/-- The scales chosen in the induction step. -/
structure Scales (v w : UnitAddCircle) (l : ℕ → Lv) (k : ℕ) (b : ℝ) (H T Q : ℤ) : Prop where
  /-- The gap between good phases is positive. -/
  hH : 1 ≤ H
  /-- Good phases of the first rotation are syndetic. -/
  sy1 : ∀ x : ℝ, ∃ j : ℤ, |(j : ℝ) - x| ≤ H ∧ dn v j < b
  /-- Good phases of the second rotation are syndetic. -/
  sy2 : ∀ x : ℝ, ∃ j : ℤ, |(j : ℝ) - x| ≤ H ∧ dn w j < b
  /-- The base length is long. -/
  hT1 : (l k).L + 2 * H + 2 * (l k).M ≤ T
  /-- The base length absorbs all the errors in slope. -/
  hT2 : 5 * (H : ℝ) + 2 * (l k).M + 4 * (1 / 2) ^ (k + 1 + 2) * (H + (l k).M) ≤
    (1 / 2) ^ (k + 1 + 2) * T
  /-- The multiplier is large. -/
  hQ1 : 800 ≤ Q
  /-- The multiplier beats the slope tolerance. -/
  hQ : 100 ≤ (1 / 2 : ℝ) ^ (k + 1 + 2) * Q

/-- Marks between two safe points are far from both of them. -/
lemma inside {u : UnitAddCircle} {a : ℝ} {x0 x1 R : ℤ} (h0 : ∀ n, dn u n ≤ a → R < |x0 - n|)
    (h1 : ∀ n, dn u n ≤ a → R < |x1 - n|) :
    ∀ n ∈ (Finset.Icc x0 x1).filter (fun n => dn u n ≤ a),
      dn u n ≤ a ∧ x0 + R < n ∧ n < x1 - R := by
  intro n hn
  rw [Finset.mem_filter, Finset.mem_Icc] at hn
  have e0 := h0 n hn.2
  have e1 := h1 n hn.2
  rw [abs_of_nonpos (by lia)] at e0
  rw [abs_of_nonneg (by lia)] at e1
  exact ⟨hn.2, by lia, by lia⟩

/-- The centres between two safe points: one for each mark of the new level. -/
lemma centres {b : ℝ} {H T Q : ℤ} (hsc : Scales v w l k b H T Q) (hM0 : 0 ≤ (l k).M)
    (hL0 : 1 ≤ (l k).L) {a : ℝ} (hab : a < b)
    (hspv : ∀ n n', dn v n ≤ a → dn v n' ≤ a → n ≠ n' → 10 * (Q * T) < |n - n'|)
    (hspw : ∀ n n', dn w n ≤ a → dn w n' ≤ a → n ≠ n' → 10 * (Q * T) < |n - n'|)
    {x0 y0 x1 y1 : ℤ}
    (h0v : ∀ n, dn v n ≤ a → Q * T < |x0 - n|) (h0w : ∀ m, dn w m ≤ a → Q * T < |y0 - m|)
    (h1v : ∀ n, dn v n ≤ a → Q * T < |x1 - n|) (h1w : ∀ m, dn w m ≤ a → Q * T < |y1 - m|)
    (hlen : Q * T ≤ x1 - x0) {s : ℝ} (hs1 : |s - 1| ≤ (1 / 2) ^ (k + 1 + 2))
    (hsmul : s * ((x1 : ℝ) - x0) = (y1 : ℝ) - y0) :
    ∃ Cs : Finset (ℤ × ℤ),
      (∀ c ∈ Cs, ∃ q du dv, Rep s x0 y0 x1 (Q * T) H T c q du dv ∧ dn v c.1 < b ∧ dn w c.2 < b) ∧
      (∀ c ∈ Cs, ∀ c' ∈ Cs, c ≠ c' → Sep s x0 y0 x1 (Q * T) H T c c') ∧
      (∀ n ∈ Icc x0 x1, dn v n ≤ a → ∃ m, (n, m) ∈ Cs) ∧
      (∀ m ∈ Icc y0 y1, dn w m ≤ a → ∃ n, (n, m) ∈ Cs) := by
  classical
  obtain ⟨hH, hsy1, hsy2, hT1, hT2, hQ1, -⟩ := hsc
  set M := (l k).M with hMdef
  set δ : ℝ := (1 / 2) ^ (k + 1 + 2) with hδdef
  have hδ8 : δ ≤ 1 / 8 := by
    calc δ ≤ (1 / 2) ^ 3 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by lia)
      _ = 1 / 8 := by norm_num
  have hT0 : 1 ≤ T := by lia
  set R' := Q * T with hR'
  have hR'T : 800 * T ≤ R' := mul_le_mul_of_nonneg_right hQ1 (by lia)
  have hlenr : (R' : ℝ) ≤ (x1 : ℝ) - x0 := by exact_mod_cast hlen
  have hR'r : (800 : ℝ) * T ≤ R' := by exact_mod_cast hR'T
  have hTr : (1 : ℝ) ≤ T := by exact_mod_cast hT0
  have hDx : (0 : ℝ) < (x1 : ℝ) - x0 := by linarith
  have hsb := abs_le.1 hs1
  have hs0 : 0 < s := by linarith
  set ℓ : ℝ → ℝ := fun t => y0 + s * (t - x0) with hℓ
  set p : ℤ → ℝ := fun m => x0 + ((m : ℝ) - y0) / s with hpdef
  have hℓp : ∀ m : ℤ, ℓ (p m) = m := by
    intro m
    simp only [hℓ, hpdef, add_sub_cancel_left]
    rw [mul_div_cancel₀ _ hs0.ne', add_sub_cancel]
  have hℓ1 : ℓ x1 = y1 := by
    simp only [hℓ, hsmul]
    ring
  have hℓsub : ∀ t t' : ℝ, ℓ t' - ℓ t = s * (t' - t) := by
    intro t t'
    simp only [hℓ]
    ring
  set Hm := (Finset.Icc x0 x1).filter fun n => dn v n ≤ a with hHm
  set Vm := (Finset.Icc y0 y1).filter fun m => dn w m ≤ a with hVm
  have hHmem : ∀ n ∈ Hm, dn v n ≤ a ∧ x0 + R' < n ∧ n < x1 - R' :=
    inside h0v h1v
  have hy : y0 ≤ y1 := by
    have : (0 : ℝ) ≤ (y1 : ℝ) - y0 := hsmul ▸ mul_nonneg hs0.le hDx.le
    exact_mod_cast sub_nonneg.1 this
  have hVmem : ∀ m ∈ Vm, dn w m ≤ a ∧ y0 + R' < m ∧ m < y1 - R' := inside h0w h1w
  have hdiv : ∀ z : ℝ, (R' : ℝ) ≤ z → 4 / 5 * (R' : ℝ) ≤ z / s := by
    intro z hz
    rw [le_div_iff₀ hs0]
    have : 4 / 5 * (R' : ℝ) * s ≤ 4 / 5 * R' * (5 / 4) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    linarith
  have hpV : ∀ m ∈ Vm, 4 / 5 * (R' : ℝ) ≤ p m - x0 ∧ 4 / 5 * (R' : ℝ) ≤ x1 - p m := by
    intro m hm
    obtain ⟨-, e0, e1⟩ := hVmem m hm
    have e0' : (y0 : ℝ) + R' < m := by exact_mod_cast e0
    have e1' : (m : ℝ) < y1 - R' := by exact_mod_cast e1
    constructor
    · simp only [hpdef, add_sub_cancel_left]
      exact hdiv _ (by linarith)
    · have : (x1 : ℝ) - p m = ((y1 : ℝ) - m) / s := by
        rw [eq_div_iff hs0.ne']
        have h := hℓsub (p m) x1
        rw [hℓ1, hℓp] at h
        linarith
      rw [this]
      exact hdiv _ (by linarith)
  have hsepV : ∀ m ∈ Vm, ∀ m' ∈ Vm, m ≠ m' → 8 * (R' : ℝ) ≤ |p m - p m'| := by
    intro m hm m' hm' hne
    have h := hspw m m' (hVmem m hm).1 (hVmem m' hm').1 hne
    have h' : (10 : ℝ) * R' ≤ |(m : ℝ) - m'| := by
      exact_mod_cast h.le
    have e : (m : ℝ) - m' = s * (p m - p m') := by
      rw [← hℓsub, hℓp, hℓp]
    rw [e, abs_mul, abs_of_pos hs0] at h'
    have : s * |p m - p m'| ≤ 5 / 4 * |p m - p m'| :=
      mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)
    linarith
  have hsepH : ∀ n ∈ Hm, ∀ n' ∈ Hm, n ≠ n' → 8 * (R' : ℝ) ≤ |(n : ℝ) - n'| := by
    intro n hn n' hn' hne
    have h := hspv n n' (hHmem n hn).1 (hHmem n' hn').1 hne
    have h' : (10 : ℝ) * R' ≤ |(n : ℝ) - n'| := by
      exact_mod_cast h.le
    linarith
  let near (n m : ℤ) : Prop := |(n : ℝ) - p m| ≤ T
  have hpartner : ∀ n : ℤ, ∃ m : ℤ, dn w m < b ∧
      (((∃ m' ∈ Vm, near n m') ∧ m ∈ Vm ∧ near n m) ∨
        ((¬ ∃ m' ∈ Vm, near n m') ∧ |(m : ℝ) - ℓ n| ≤ H)) := by
    intro n
    by_cases h : ∃ m' ∈ Vm, near n m'
    · obtain ⟨m, hm, hn⟩ := h
      exact ⟨m, lt_of_le_of_lt (hVmem m hm).1 hab,
        .inl ⟨⟨m, hm, hn⟩, hm, hn⟩⟩
    · obtain ⟨j, hj, hd⟩ := hsy2 (ℓ n)
      exact ⟨j, hd, .inr ⟨h, hj⟩⟩
  choose fm hfmb hfm using hpartner
  have hsingle : ∀ m : ℤ, ∃ n : ℤ, dn v n < b ∧ |(n : ℝ) - p m| ≤ H := fun m =>
    (hsy1 (p m)).imp fun _ h => h.symm
  choose fn hfnb hfn using hsingle
  set Vu := Vm.filter fun m => ¬ ∃ n ∈ Hm, near n m with hVu
  set Cs := Hm.image (fun n => (n, fm n)) ∪ Vu.image (fun m => (fn m, m)) with hCs
  have hHr : (1 : ℝ) ≤ H := by exact_mod_cast hH
  have hrepH : ∀ n ∈ Hm, Rep s x0 y0 x1 R' H T (n, fm n) n 0 (fm n - ℓ n) := by
    intro n hn
    obtain ⟨-, e0, e1⟩ := hHmem n hn
    have e0' : (x0 : ℝ) + R' < n := by exact_mod_cast e0
    have e1' : (n : ℝ) < x1 - R' := by exact_mod_cast e1
    refine ⟨by simp, by simp [hℓ], by linarith, by linarith, by simp; linarith, ?_⟩
    rcases hfm n with ⟨-, -, h⟩ | ⟨-, h⟩
    · have e : (fm n : ℝ) - ℓ n = s * (p (fm n) - n) := by
        rw [← hℓsub, hℓp]
      rw [e, abs_mul, abs_of_pos hs0, abs_sub_comm]
      exact mul_le_mul (by linarith) h (abs_nonneg _) (by norm_num)
    · have : (H : ℝ) ≤ T := by exact_mod_cast (show H ≤ T by lia)
      linarith
  have hrepV : ∀ m ∈ Vu, Rep s x0 y0 x1 R' H T (fn m, m) (p m) (fn m - p m) 0 := by
    intro m hm
    have hm' := (Finset.mem_filter.1 hm).1
    refine ⟨by ring, ?_, (hpV m hm').1, (hpV m hm').2, hfn m, ?_⟩
    · rw [add_zero]
      exact (hℓp m).symm
    rw [abs_zero]
    linarith
  have hrep : ∀ c ∈ Cs, ∃ q du dv,
      Rep s x0 y0 x1 R' H T c q du dv ∧ dn v c.1 < b ∧ dn w c.2 < b := by
    intro c hc
    rcases Finset.mem_union.1 hc with hc | hc
    · obtain ⟨n, hn, rfl⟩ := Finset.mem_image.1 hc
      exact ⟨_, _, _, hrepH n hn, lt_of_le_of_lt (hHmem n hn).1 hab,
        hfmb n⟩
    · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hc
      have hm' := (Finset.mem_filter.1 hm).1
      exact ⟨_, _, _, hrepV m hm, hfnb m,
        lt_of_le_of_lt (hVmem m hm').1 hab⟩
  have hsymm : ∀ c c', Sep s x0 y0 x1 R' H T c c' → Sep s x0 y0 x1 R' H T c' c := by
    rintro c c' ⟨q, du, dv, q', du', dv', h1, h2, h3, h4⟩
    rw [abs_sub_comm] at h3 h4
    exact ⟨q', du', dv', q, du, dv, h2, h1, h3, h4.imp_left And.symm⟩
  have hmixed : ∀ n ∈ Hm, ∀ m ∈ Vu, Sep s x0 y0 x1 R' H T (n, fm n) (fn m, m) := by
    intro n hn m hm
    obtain ⟨hmV, hun⟩ := Finset.mem_filter.1 hm
    have hfar : (T : ℝ) < |(n : ℝ) - p m| := lt_of_not_ge fun h => hun ⟨n, hn, h⟩
    refine ⟨_, _, _, _, _, _, hrepH n hn, hrepV m hm, hfar.le, ?_⟩
    rcases hfm n with ⟨-, hmem, h⟩ | ⟨-, h⟩
    · right
      have hne : fm n ≠ m := fun e => hun ⟨n, hn, e ▸ h⟩
      have h8 := hsepV _ hmem m hmV hne
      have := abs_sub_le (p (fm n)) n (p m)
      rw [abs_sub_comm (p (fm n)) n] at this
      change |(n : ℝ) - p (fm n)| ≤ T at h
      linarith
    · left
      exact ⟨h, by rw [abs_zero]; linarith⟩
  have hsep : ∀ c ∈ Cs, ∀ c' ∈ Cs, c ≠ c' → Sep s x0 y0 x1 R' H T c c' := by
    intro c hc c' hc' hne
    rcases Finset.mem_union.1 hc with hc | hc <;>
      rcases Finset.mem_union.1 hc' with hc' | hc'
    · obtain ⟨n, hn, rfl⟩ := Finset.mem_image.1 hc
      obtain ⟨n', hn', rfl⟩ := Finset.mem_image.1 hc'
      have h8 := hsepH n hn n' hn' fun e => hne (e ▸ rfl)
      exact ⟨_, _, _, _, _, _, hrepH n hn, hrepH n' hn', by linarith, .inr (by linarith)⟩
    · obtain ⟨n, hn, rfl⟩ := Finset.mem_image.1 hc
      obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hc'
      exact hmixed n hn m hm
    · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hc
      obtain ⟨n, hn, rfl⟩ := Finset.mem_image.1 hc'
      exact hsymm _ _ (hmixed n hn m hm)
    · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hc
      obtain ⟨m', hm', rfl⟩ := Finset.mem_image.1 hc'
      have h8 := hsepV m (Finset.mem_filter.1 hm).1 m' (Finset.mem_filter.1 hm').1
        fun e => hne (e ▸ rfl)
      exact ⟨_, _, _, _, _, _, hrepV m hm, hrepV m' hm', by linarith, .inr (by linarith)⟩
  refine ⟨Cs, hrep, hsep, fun n hn hd => ?_, fun m hm hd => ?_⟩
  · have hn' : n ∈ Hm := Finset.mem_filter.2 ⟨Finset.mem_Icc.2 hn, hd⟩
    exact ⟨fm n, Finset.mem_union_left _ (Finset.mem_image_of_mem (fun n => (n, fm n)) hn')⟩
  · have hm' : m ∈ Vm := Finset.mem_filter.2 ⟨Finset.mem_Icc.2 hm, hd⟩
    by_cases h : ∃ n ∈ Hm, near n m
    · obtain ⟨n, hn, hnear⟩ := h
      have hfmn : fm n = m := by
        rcases hfm n with ⟨-, hmem, h2⟩ | ⟨h2, -⟩
        · by_contra hne
          have h8 := hsepV _ hmem m hm' hne
          have := abs_sub_le (p (fm n)) n (p m)
          rw [abs_sub_comm (p (fm n)) n] at this
          change |(n : ℝ) - p (fm n)| ≤ T at h2
          change |(n : ℝ) - p m| ≤ T at hnear
          linarith
        · exact (h2 ⟨m, hm', hnear⟩).elim
      refine ⟨n, Finset.mem_union_left _ ?_⟩
      have := Finset.mem_image_of_mem (fun n => (n, fm n)) hn
      rwa [hfmn] at this
    · have hu : m ∈ Vu := Finset.mem_filter.2 ⟨hm', h⟩
      exact ⟨fn m, Finset.mem_union_right _ (Finset.mem_image_of_mem (fun m => (fn m, m)) hu)⟩

/-- Every gap between well separated centres satisfies the joining condition. -/
lemma links {b : ℝ} {H T Q : ℤ} (hsc : Scales v w l k b H T Q) (hM0 : 0 ≤ (l k).M)
    (hL0 : 1 ≤ (l k).L) {x0 y0 x1 y1 : ℤ} (hlen : Q * T ≤ x1 - x0) {s : ℝ}
    (hs1 : |s - 1| ≤ (1 / 2) ^ (k + 1 + 2))
    (hsmul : s * ((x1 : ℝ) - x0) = (y1 : ℝ) - y0) {Cs : Finset (ℤ × ℤ)}
    (hrep : ∀ c ∈ Cs, ∃ q du dv, Rep s x0 y0 x1 (Q * T) H T c q du dv)
    (hsep : ∀ c ∈ Cs, ∀ c' ∈ Cs, c ≠ c' → Sep s x0 y0 x1 (Q * T) H T c c') :
    Link l k x0 y0 x1 y1 ∧
    (∀ c ∈ Cs, Link l k x0 y0 (c.1 - (l k).M) (c.2 - (l k).M)) ∧
    (∀ c ∈ Cs, Link l k (c.1 + (l k).M) (c.2 + (l k).M) x1 y1) ∧
    (∀ c ∈ Cs, ∀ c' ∈ Cs, c ≠ c' →
      Link l k (c.1 + (l k).M) (c.2 + (l k).M) (c'.1 - (l k).M) (c'.2 - (l k).M) ∨
      Link l k (c'.1 + (l k).M) (c'.2 + (l k).M) (c.1 - (l k).M) (c.2 - (l k).M)) := by
  obtain ⟨hH, -, -, hT1, hT2, hQ1, hQ⟩ := hsc
  set M := (l k).M with hMdef
  set δ : ℝ := (1 / 2) ^ (k + 1 + 2) with hδdef
  have hδ : 0 < δ := by positivity
  have hδ2 : (1 / 2 : ℝ) ^ (k + 2) = 2 * δ := by
    rw [hδdef]
    ring
  have hδ8 : δ ≤ 1 / 8 := by
    calc δ ≤ (1 / 2) ^ 3 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by lia)
      _ = 1 / 8 := by norm_num
  have hT0 : 1 ≤ T := by lia
  set R' := Q * T with hR'
  have hR'T : 800 * T ≤ R' := mul_le_mul_of_nonneg_right hQ1 (by lia)
  have hlenr : (R' : ℝ) ≤ (x1 : ℝ) - x0 := by exact_mod_cast hlen
  have hR'r : (800 : ℝ) * T ≤ R' := by exact_mod_cast hR'T
  have hTr : (1 : ℝ) ≤ T := by exact_mod_cast hT0
  have hDx : (0 : ℝ) < (x1 : ℝ) - x0 := by linarith
  have hslope : |((y1 : ℝ) - y0) - ((x1 : ℝ) - x0)| ≤ δ * ((x1 : ℝ) - x0) := by
    have e : ((y1 : ℝ) - y0) - ((x1 : ℝ) - x0) = (s - 1) * ((x1 : ℝ) - x0) := by
      rw [← hsmul]
      ring
    rw [e, abs_mul, abs_of_pos hDx]
    exact mul_le_mul_of_nonneg_right hs1 hDx.le
  set ℓ : ℝ → ℝ := fun t => y0 + s * (t - x0) with hℓ
  have hℓ0 : ℓ x0 = y0 := by simp [hℓ]
  have hℓ1 : ℓ x1 = y1 := by
    simp only [hℓ, hsmul]
    ring
  have hℓsub : ∀ t t' : ℝ, ℓ t' - ℓ t = s * (t' - t) := by
    intro t t'
    simp only [hℓ]
    ring
  have hHr : (1 : ℝ) ≤ H := by exact_mod_cast hH
  have hMr : (0 : ℝ) ≤ M := by exact_mod_cast hM0
  have hLr : (1 : ℝ) ≤ (l k).L := by exact_mod_cast hL0
  have hT1r : ((l k).L : ℝ) + 2 * H + 2 * M ≤ T := by exact_mod_cast hT1
  -- The estimate for every gap.
  have h50 : ∀ D : ℝ, (R' : ℝ) / 2 ≤ D → 50 * (T : ℝ) ≤ δ * D := by
    intro D hD
    have h1 : δ * (R' / 2) ≤ δ * D := mul_le_mul_of_nonneg_left hD hδ.le
    have h2 : (R' : ℝ) = Q * T := by exact_mod_cast hR'
    have h3 : 100 * (T : ℝ) ≤ δ * Q * T := mul_le_mul_of_nonneg_right hQ (by linarith)
    rw [h2] at h1
    linarith
  have hlinkgap : ∀ (u0 z0 u1 z1 : ℤ) (D du dv r : ℝ), (T : ℝ) ≤ D → |du| ≤ 2 * H →
      0 ≤ r → r ≤ 2 * M → (|dv| ≤ 2 * H ∨ ((R' : ℝ) / 2 ≤ D ∧ |dv| ≤ 5 / 2 * T)) →
      (u1 : ℝ) - u0 = D + du - r → (z1 : ℝ) - z0 = s * D + dv - r →
      Link l k u0 z0 u1 z1 := by
    intro u0 z0 u1 z1 D du dv r hD hdu hr0 hr hcase hX hY
    have := gap (L := (l k).L) hs1 hδ hδ8 hHr hMr hT1r hT2 hD hdu hr (by linarith)
      (hcase.imp_right fun h => ⟨h50 D h.1, h.2⟩) hX hY
    refine ⟨by exact_mod_cast this.1, ?_⟩
    rw [hδ2]
    exact this.2
  have hsafe1 : ∀ c ∈ Cs, ∀ q du dv, Rep s x0 y0 x1 R' H T c q du dv →
      Link l k x0 y0 (c.1 - M) (c.2 - M) ∧ Link l k (c.1 + M) (c.2 + M) x1 y1 := by
    rintro c - q du dv ⟨e1, e2, e3, e4, e5, e6⟩
    have h5 := abs_le.1 e5
    have h6 := abs_le.1 e6
    have hHT : (H : ℝ) ≤ T := by linarith
    constructor
    · refine hlinkgap _ _ _ _ (q - x0) du dv M (by linarith) (by linarith) hMr (by linarith)
        (.inr ⟨by linarith, by linarith⟩) ?_ ?_
      · push_cast
        rw [e1]
        ring
      · have := hℓsub x0 q
        rw [hℓ0] at this
        push_cast
        rw [e2]
        linear_combination this
    · refine hlinkgap _ _ _ _ (x1 - q) (-du) (-dv) M (by linarith)
        (by rw [abs_neg]; linarith) hMr (by linarith)
        (.inr ⟨by linarith, by rw [abs_neg]; linarith⟩) ?_ ?_
      · push_cast
        rw [e1]
        ring
      · have := hℓsub q x1
        rw [hℓ1] at this
        push_cast
        rw [e2]
        linear_combination this
  have hpairlink : ∀ c ∈ Cs, ∀ c' ∈ Cs, c ≠ c' →
      Link l k (c.1 + M) (c.2 + M) (c'.1 - M) (c'.2 - M) ∨
      Link l k (c'.1 + M) (c'.2 + M) (c.1 - M) (c.2 - M) := by
    have key : ∀ (c c' : ℤ × ℤ) (q du dv q' du' dv' : ℝ), Rep s x0 y0 x1 R' H T c q du dv →
        Rep s x0 y0 x1 R' H T c' q' du' dv' →
        (T : ℝ) ≤ q' - q → ((|dv| ≤ H ∧ |dv'| ≤ H) ∨ (R' : ℝ) / 2 ≤ q' - q) →
        Link l k (c.1 + M) (c.2 + M) (c'.1 - M) (c'.2 - M) := by
      rintro c c' q du dv q' du' dv' ⟨e1, e2, -, -, e5, e6⟩ ⟨f1, f2, -, -, f5, f6⟩ hD hcase
      refine hlinkgap _ _ _ _ (q' - q) (du' - du) (dv' - dv) (2 * M) hD
        ((abs_sub _ _).trans (by linarith)) (by linarith) le_rfl ?_ ?_ ?_
      · rcases hcase with ⟨a1, a2⟩ | h
        · exact .inl ((abs_sub _ _).trans (by linarith))
        · exact .inr ⟨h, (abs_sub _ _).trans (by linarith)⟩
      · push_cast
        rw [e1, f1]
        ring
      · have := hℓsub q q'
        push_cast
        rw [e2, f2]
        linear_combination this
    intro c hc c' hc' hne
    obtain ⟨q, du, dv, q', du', dv', h1, h2, h3, h4⟩ := hsep c hc c' hc' hne
    rcases le_total q q' with h | h
    · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.2 h)] at h3 h4
      exact .inl (key c c' _ _ _ _ _ _ h1 h2 h3 h4)
    · rw [abs_of_nonneg (sub_nonneg.2 h)] at h3 h4
      exact .inr (key c' c _ _ _ _ _ _ h2 h1 h3 (h4.imp_left And.symm))
  have hempty : Link l k x0 y0 x1 y1 := by
    refine ⟨by lia, ?_⟩
    rw [hδ2]
    exact hslope.trans (mul_le_mul_of_nonneg_right (by linarith) hDx.le)
  refine ⟨hempty, fun c hc => ?_, fun c hc => ?_, hpairlink⟩
  · obtain ⟨q, du, dv, h⟩ := hrep c hc
    exact (hsafe1 c hc q du dv h).1
  · obtain ⟨q, du, dv, h⟩ := hrep c hc
    exact (hsafe1 c hc q du dv h).2

/-- Joining two safe points by a graph which also obeys the rules of the new marks. -/
lemma join_new {b : ℝ} {H T Q : ℤ} (hsc : Scales v w l k b H T Q) (hg : Good v w l k)
    (hM0 : 0 ≤ (l k).M)
    (htr : ∀ n m : ℤ, dn v n < b → dn w m < b →
      Adm v w l k (fun x => m + (l k).B (x - n)) (n - (l k).M) (n + (l k).M)
          (m - (l k).M) (m + (l k).M) ∧
        Safe v w l k (n - (l k).M) (m - (l k).M) ∧ Safe v w l k (n + (l k).M) (m + (l k).M))
    {a : ℝ} (hab : a < b)
    (hspv : ∀ n n', dn v n ≤ a → dn v n' ≤ a → n ≠ n' → 10 * (Q * T) < |n - n'|)
    (hspw : ∀ n n', dn w n ≤ a → dn w n' ≤ a → n ≠ n' → 10 * (Q * T) < |n - n'|)
    {x0 y0 x1 y1 : ℤ} (hs0 : Safe v w l k x0 y0) (hs1 : Safe v w l k x1 y1)
    (h0v : ∀ n, dn v n ≤ a → Q * T < |x0 - n|) (h0w : ∀ m, dn w m ≤ a → Q * T < |y0 - m|)
    (h1v : ∀ n, dn v n ≤ a → Q * T < |x1 - n|) (h1w : ∀ m, dn w m ≤ a → Q * T < |y1 - m|)
    (hlen : Q * T ≤ x1 - x0)
    (hslope : |((y1 : ℝ) - y0) - ((x1 : ℝ) - x0)| ≤ (1 / 2) ^ (k + 1 + 2) * ((x1 : ℝ) - x0)) :
    ∃ G, Adm v w l k G x0 x1 y0 y1 ∧
      (∀ n ∈ Icc x0 x1, dn v n ≤ a → ∃ m, dn w m < b ∧ Copy l (k + 1) G x0 x1 n m) ∧
      (∀ m ∈ Icc y0 y1, dn w m ≤ a → ∃ n, dn v n < b ∧ Copy l (k + 1) G x0 x1 n m) := by
  have hL0 := hg.lpos
  have hQT : 1 ≤ Q * T := by
    have h1 := hsc.hH
    have h2 := hsc.hT1
    have h3 : 1 ≤ T := by lia
    have h4 := hsc.hQ1
    have : 1 * 1 ≤ Q * T := mul_le_mul (by lia) h3 (by lia) (by lia)
    lia
  have hDx : (0 : ℝ) < (x1 : ℝ) - x0 := by
    have : x0 < x1 := by lia
    exact sub_pos.2 (by exact_mod_cast this)
  set s : ℝ := ((y1 : ℝ) - y0) / ((x1 : ℝ) - x0) with hsdef
  have hsmul : s * ((x1 : ℝ) - x0) = (y1 : ℝ) - y0 := div_mul_cancel₀ _ hDx.ne'
  have hs : |s - 1| ≤ (1 / 2) ^ (k + 1 + 2) := by
    rw [hsdef, div_sub_one hDx.ne', abs_div, abs_of_pos hDx, div_le_iff₀ hDx]
    exact hslope
  obtain ⟨Cs, hrep, hsep, hcv, hcw⟩ :=
    centres hsc hM0 hL0 hab hspv hspw h0v h0w h1v h1w hlen hs hsmul
  obtain ⟨he, hst, hen, hpair⟩ := links hsc hM0 hL0 hlen hs hsmul
    (fun c hc => by
      obtain ⟨q, du, dv, h, -⟩ := hrep c hc
      exact ⟨q, du, dv, h⟩) hsep
  obtain ⟨G, hG, hGc⟩ := chain (v := v) (w := w) hM0 hL0 hg.join Cs x1 y1 hs1 x0 y0 hs0
    (fun c hc => by
      obtain ⟨_, _, _, -, d1, d2⟩ := hrep c hc
      exact htr _ _ d1 d2)
    (fun _ => he) hst hen hpair
  refine ⟨G, hG, fun n hn hd => ?_, fun m hm hd => ?_⟩
  · obtain ⟨m, hm⟩ := hcv n hn hd
    obtain ⟨_, _, _, -, -, d2⟩ := hrep _ hm
    exact ⟨m, d2, hGc _ hm⟩
  · obtain ⟨n, hn⟩ := hcw m hm hd
    obtain ⟨_, _, _, -, d1, -⟩ := hrep _ hn
    exact ⟨n, d1, hGc _ hn⟩

/-- The next central graph, containing the previous one at the origin. -/
lemma exists_central (hg : Good v w l k) (hM0 : 0 ≤ (l k).M)
    (hzero : Adm v w l k (fun x => ((0 : ℤ) : ℝ) + (l k).B (x - 0)) (0 - (l k).M) (0 + (l k).M)
          (0 - (l k).M) (0 + (l k).M) ∧
        Safe v w l k (0 - (l k).M) (0 - (l k).M) ∧ Safe v w l k (0 + (l k).M) (0 + (l k).M))
    (R : ℤ) (hR : (l k).L ≤ R) :
    ∃ M' F, (l k).M + 2 * R + k + 2 ≤ M' ∧ Safe v w l k M' M' ∧
      Adm v w l k F (-M') M' (-M') M' ∧ Copy l (k + 1) F (-M') M' 0 0 := by
  have hL0 := hg.lpos
  obtain ⟨M', hM', hsafe'⟩ := exists_safe hg ((l k).M + 2 * R + k + 2)
  have hk0 : (0 : ℤ) ≤ k := by positivity
  set M := (l k).M with hMdef
  have hlink0 : ∀ x0 x1 : ℤ, (l k).L ≤ x1 - x0 → Link l k x0 x0 x1 x1 := by
    intro x0 x1 h
    refine ⟨h, ?_⟩
    have : (0 : ℝ) ≤ (x1 : ℝ) - x0 := by
      have : x0 ≤ x1 := by lia
      exact sub_nonneg.2 (by exact_mod_cast this)
    rw [sub_self, abs_zero]
    positivity
  obtain ⟨F, hF, hFc⟩ := chain (v := v) (w := w) hM0 hL0 hg.join {((0 : ℤ), (0 : ℤ))} M' M'
    hsafe' (-M') (-M') (safe_neg hsafe')
    (by simpa only [Finset.mem_singleton, forall_eq] using hzero)
    (by simp)
    (by
      simp only [Finset.mem_singleton, forall_eq, zero_sub]
      exact hlink0 _ _ (by lia))
    (by
      simp only [Finset.mem_singleton, forall_eq, zero_add]
      exact hlink0 _ _ (by lia))
    (by
      intro c hc c' hc' h
      rw [Finset.mem_singleton] at hc hc'
      exact (h (hc.trans hc'.symm)).elim)
  exact ⟨M', F, hM', hsafe', hF, hFc (0, 0) (Finset.mem_singleton_self _)⟩

/-- A new threshold, below which the only mark in a given range is `0`. -/
lemma exists_threshold (hv : ∀ n : ℤ, n • v = 0 → n = 0) (hw : ∀ n : ℤ, n • w = 0 → n = 0)
    (Z : ℤ) {b : ℝ} (hb : 0 < b) :
    ∃ a, 0 < a ∧ a < b ∧ (∀ n, dn v n ≠ a) ∧ (∀ n, dn w n ≠ a) ∧
      (∀ j, |j| ≤ Z → dn v j ≤ 2 * a → j = 0) ∧ (∀ j, |j| ≤ Z → dn w j ≤ 2 * a → j = 0) := by
  obtain ⟨ε, hε, hεle⟩ := exists_pos_le
    ((((Finset.Icc (-Z) Z).erase 0).image fun j => dn v j / 2) ∪
      (((Finset.Icc (-Z) Z).erase 0).image fun j => dn w j / 2) ∪ {b}) (by
      intro x hx
      simp only [Finset.mem_union, Finset.mem_image, Finset.mem_erase, Finset.mem_singleton] at hx
      rcases hx with (⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩) | rfl
      · exact half_pos (dn_pos hv hj.1)
      · exact half_pos (dn_pos hw hj.1)
      · exact hb)
  have hεb : ε ≤ b := hεle b (Finset.mem_union_right _ (Finset.mem_singleton_self _))
  obtain ⟨a', ha'mem, ha'0, ha'ε⟩ : ∃ a' ∈ ((range (dn v) ∪ range (dn w))ᶜ : Set ℝ),
      0 < a' ∧ a' < ε := by
    have hd := Set.Countable.dense_compl ℝ
      ((countable_range (dn v)).union (countable_range (dn w)))
    obtain ⟨x, hx, hx'⟩ := hd.exists_between hε
    exact ⟨x, hx, hx'.1, hx'.2⟩
  rw [mem_compl_iff, mem_union, not_or] at ha'mem
  have hsmall : ∀ (u : UnitAddCircle), (∀ j ∈ (Finset.Icc (-Z) Z).erase 0, ε ≤ dn u j / 2) →
      ∀ j, |j| ≤ Z → dn u j ≤ 2 * a' → j = 0 := by
    intro u h j hj hd
    by_contra h0
    have := h j (Finset.mem_erase.2 ⟨h0, Finset.mem_Icc.2 (abs_le.1 hj)⟩)
    linarith
  have hsmv := hsmall v fun j hj => hεle _ (Finset.mem_union_left _ (Finset.mem_union_left _
    (Finset.mem_image_of_mem (fun j => dn v j / 2) hj)))
  have hsmw := hsmall w fun j hj => hεle _ (Finset.mem_union_left _ (Finset.mem_union_right _
    (Finset.mem_image_of_mem (fun j => dn w j / 2) hj)))
  exact ⟨a', ha'0, ha'ε.trans_le hεb, fun n h => ha'mem.1 ⟨n, h⟩, fun n h => ha'mem.2 ⟨n, h⟩,
    hsmv, hsmw⟩

lemma spacing {u : UnitAddCircle} {a : ℝ} {S Z : ℤ} (hS : S ≤ Z)
    (h : ∀ j, |j| ≤ Z → dn u j ≤ 2 * a → j = 0) :
    ∀ n n', dn u n ≤ a → dn u n' ≤ a → n ≠ n' → S < |n - n'| := by
  intro n n' hn hn' hne
  by_contra hc
  have h1 := dn_add_le u n (-n')
  rw [dn_neg, ← sub_eq_add_neg] at h1
  have := h (n - n') ((not_lt.1 hc).trans hS) (by linarith)
  lia

lemma step (hv : ∀ n : ℤ, n • v = 0 → n = 0) (hw : ∀ n : ℤ, n • w = 0 → n = 0)
    (hg : Good v w l k) : ∃ x : Lv, Good v w (update l (k + 1) x) (k + 1) := by
  classical
  set M := (l k).M with hMdef
  have hM0 : 0 ≤ M := by
    have := hg.radius k le_rfl
    lia
  have hL0 : 1 ≤ (l k).L := hg.lpos
  -- A range containing all the finitely many tests.
  set N : ℤ := M + ∑ i ∈ Finset.Icc 1 k, (l i).R with hNdef
  have hRsum : ∀ i ∈ Finset.Icc 1 k, 0 ≤ (l i).R := fun i hi => by
    rw [Finset.mem_Icc] at hi
    exact (hg.marks i hi.1 hi.2).2.2.2.1
  have hNM : M ≤ N := by
    have := Finset.sum_nonneg hRsum
    lia
  have hNR : ∀ i, 1 ≤ i → i ≤ k → M + (l i).R ≤ N := fun i h1 hi => by
    have := Finset.single_le_sum hRsum (Finset.mem_Icc.2 ⟨h1, hi⟩)
    lia
  set C : Finset ℝ := (Finset.Icc 1 k).image (fun i => (l i).a) ∪
    (Finset.Icc 1 k).image (fun i => (1 / 2 : ℝ) ^ i) with hC
  obtain ⟨b1, hb1, hg1⟩ := exists_gap v N C
  obtain ⟨b2, hb2, hg2⟩ := exists_gap w N C
  set b : ℝ := min (min b1 b2) ((1 / 2) ^ (k + 2)) with hbdef
  have hb : 0 < b := lt_min (lt_min hb1 hb2) (by positivity)
  have hC' : ∀ i, 1 ≤ i → i ≤ k → (l i).a ∈ C ∧ (1 / 2 : ℝ) ^ i ∈ C := fun i h1 hi =>
    ⟨Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_Icc.2 ⟨h1, hi⟩)),
      Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_Icc.2 ⟨h1, hi⟩))⟩
  have hsv := shift (l := l) (k := k) hv
    (show b ≤ b1 from (min_le_left _ _).trans (min_le_left _ _))
    (fun i h1 hi => (hg.marks i h1 hi).2.1) hg1 hC'
  have hsw := shift (l := l) (k := k) hw
    (show b ≤ b2 from (min_le_left _ _).trans (min_le_right _ _))
    (fun i h1 hi => (hg.marks i h1 hi).2.2.1) hg2 hC'
  have htr := translate hg hNM hNR hsv hsw
  -- Bounded gaps of good phases.
  obtain ⟨H1, hH1, hsy1⟩ := exists_syndetic_real hv hb
  obtain ⟨H2, hH2, hsy2⟩ := exists_syndetic_real hw hb
  set H := max H1 H2 with hHdef
  have hH : 1 ≤ H := hH1.trans (le_max_left ..)
  replace hsy1 := hsy1 H (le_max_left ..)
  replace hsy2 := hsy2 H (le_max_right ..)
  set δ : ℝ := (1 / 2) ^ (k + 1 + 2) with hδdef
  have hδ : 0 < δ := by positivity
  have hδ2 : (1 / 2 : ℝ) ^ (k + 2) = 2 * δ := by
    rw [hδdef]
    ring
  have hδ8 : δ ≤ 1 / 8 := by
    calc δ ≤ (1 / 2) ^ 3 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by lia)
      _ = 1 / 8 := by norm_num
  obtain ⟨T, hT1, hT2⟩ : ∃ T : ℤ, (l k).L + 2 * H + 2 * M ≤ T ∧
      5 * (H : ℝ) + 2 * M + 4 * δ * (H + M) ≤ δ * T := by
    obtain ⟨n, hn⟩ := exists_nat_ge ((5 * (H : ℝ) + 2 * M + 4 * δ * (H + M)) / δ)
    refine ⟨max ((l k).L + 2 * H + 2 * M) n, le_max_left .., ?_⟩
    rw [div_le_iff₀' hδ] at hn
    refine hn.trans (mul_le_mul_of_nonneg_left ?_ hδ.le)
    exact_mod_cast le_max_right ((l k).L + 2 * H + 2 * M) n
  have hT0 : 1 ≤ T := by lia
  obtain ⟨Q, hQ1, hQ⟩ : ∃ Q : ℤ, 800 ≤ Q ∧ 100 ≤ δ * Q := by
    obtain ⟨n, hn⟩ := exists_nat_ge (100 / δ)
    refine ⟨max 800 n, le_max_left .., ?_⟩
    rw [div_le_iff₀' hδ] at hn
    refine hn.trans (mul_le_mul_of_nonneg_left ?_ hδ.le)
    exact_mod_cast le_max_right (800 : ℤ) n
  set R' := Q * T with hR'
  have hR'T : 800 * T ≤ R' := mul_le_mul_of_nonneg_right hQ1 (by lia)
  set S' := max (2 ^ (k + 1 + 3) * (2 * R' + 1)) (10 * R') with hS'
  have hS'10 : 10 * R' ≤ S' := le_max_right ..
  have hsc : Scales v w l k b H T Q := ⟨hH, hsy1, hsy2, hT1, hT2, hQ1, hQ⟩
  have hLR : (l k).L ≤ R' := by lia
  obtain ⟨M', F, hM', hsafe', hF, hF0⟩ := exists_central hg hM0
    (htr 0 0 (by rwa [dn_zero]) (by rwa [dn_zero])) R' hLR
  have hk0 : (0 : ℤ) ≤ k := by positivity
  set Z : ℤ := max S' (M' + R') with hZdef
  obtain ⟨a', ha'0, ha'b, hav, haw, hsmv, hsmw⟩ := exists_threshold hv hw Z hb
  have hspv := spacing (show S' ≤ Z from le_max_left ..) hsmv
  have hspw := spacing (show S' ≤ Z from le_max_left ..) hsmw
  set x : Lv := ⟨a', R', S', M', R', F⟩ with hx
  set l' := update l (k + 1) x with hl'
  have hsame : ∀ i ≤ k, l i = l' i := fun i hi => (update_of_ne (by lia) _ _).symm
  have htop : l' (k + 1) = x := update_self ..
  have hsafeup : ∀ p q : ℤ, Safe v w l k p q → (∀ n, dn v n ≤ a' → R' < |p - n|) →
      (∀ m, dn w m ≤ a' → R' < |q - m|) → Safe v w l' (k + 1) p q := by
    intro p q h h1 h2 i hi1 hi
    rcases Nat.le_succ_iff.1 hi with hi | rfl
    · rw [← hsame i hi]
      exact h i hi1 hi
    · rw [htop]
      exact ⟨h1, h2⟩
  have hsafedown : ∀ p q : ℤ, Safe v w l' (k + 1) p q → Safe v w l k p q := fun p q h =>
    (safe_congr hsame _ _).2 fun i h1 hi => h i h1 (by lia)
  -- Admissibility one level up.
  have hup : ∀ (G : ℤ → ℝ) (x0 x1 y0 y1 : ℤ), Adm v w l k G x0 x1 y0 y1 →
      (∀ n ∈ Icc x0 x1, dn v n ≤ a' →
        ∃ m, dn w m < b ∧ Copy l (k + 1) G x0 x1 n m) →
      (∀ m ∈ Icc y0 y1, dn w m ≤ a' →
        ∃ n, dn v n < b ∧ Copy l (k + 1) G x0 x1 n m) →
      Adm v w l' (k + 1) G x0 x1 y0 y1 := by
    intro G x0 x1 y0 y1 hG h1 h2
    have hG' := adm_congr hsame hG
    have hbk : b < (1 / 2) ^ (k + 1) :=
      lt_of_le_of_lt (min_le_right _ _)
        (pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) (by lia))
    refine ⟨hG'.mono, hG'.left, hG'.right, ?_, ?_⟩
    · intro i hi1 hi n hn hd
      rcases Nat.le_succ_iff.1 hi with hi | rfl
      · exact hG'.hor i hi1 hi n hn hd
      · rw [htop] at hd
        obtain ⟨m, hm, hc⟩ := h1 n hn hd
        exact ⟨m, hm.trans hbk, (copy_congr hsame le_rfl ..).1 hc⟩
    · intro i hi1 hi m hm hd
      rcases Nat.le_succ_iff.1 hi with hi | rfl
      · exact hG'.ver i hi1 hi m hm hd
      · rw [htop] at hd
        obtain ⟨n, hn, hc⟩ := h2 m hm hd
        exact ⟨n, hn.trans hbk, (copy_congr hsame le_rfl ..).1 hc⟩
  -- Joining at the new level.
  have hjoin : Joinable v w l' (k + 1) := by
    intro x0 y0 x1 y1 h0 h1 hlink
    have h0t := h0 (k + 1) (by lia) le_rfl
    have h1t := h1 (k + 1) (by lia) le_rfl
    rw [htop] at h0t h1t
    unfold Link at hlink
    rw [htop] at hlink
    obtain ⟨G, hG, hcv, hcw⟩ := join_new hsc hg hM0 htr ha'b
      (fun n n' a b c => lt_of_le_of_lt hS'10 (hspv n n' a b c))
      (fun n n' a b c => lt_of_le_of_lt hS'10 (hspw n n' a b c))
      (hsafedown _ _ h0) (hsafedown _ _ h1) h0t.1 h0t.2 h1t.1 h1t.2 hlink.1 hlink.2
    exact ⟨G, hup G x0 x1 y0 y1 hG hcv hcw⟩
  -- The new central graph is admissible at the new level.
  have hzero_only : ∀ (u : UnitAddCircle), (∀ j, |j| ≤ Z → dn u j ≤ 2 * a' → j = 0) →
      ∀ j, |j| ≤ M' + R' → dn u j ≤ a' → j = 0 := fun u h j hj hd =>
    h j (hj.trans (le_max_right ..)) (by linarith)
  have hblock : Adm v w l' (k + 1) F (-M') M' (-M') M' := by
    refine hup F _ _ _ _ hF (fun n hn hd => ?_) (fun m hm hd => ?_)
    · have : n = 0 := hzero_only v hsmv n (abs_le.2 ⟨by linarith [hn.1], by linarith [hn.2]⟩) hd
      subst this
      exact ⟨0, by rwa [dn_zero], hF0⟩
    · have : m = 0 := hzero_only w hsmw m (abs_le.2 ⟨by linarith [hm.1], by linarith [hm.2]⟩) hd
      subst this
      exact ⟨0, by rwa [dn_zero], hF0⟩
  have hsafetop : Safe v w l' (k + 1) M' M' := by
    have key : ∀ (u : UnitAddCircle), (∀ j, |j| ≤ Z → dn u j ≤ 2 * a' → j = 0) →
        ∀ n, dn u n ≤ a' → R' < |M' - n| := by
      intro u h n hn
      by_contra hc
      rw [not_lt, abs_le] at hc
      have := hzero_only u h n (abs_le.2 ⟨by lia, by lia⟩) hn
      lia
    exact hsafeup _ _ hsafe' (key v hsmv) (key w hsmw)
  refine ⟨x, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro i hi
    rcases Nat.le_succ_iff.1 hi with hi | rfl
    · rw [← hl', ← hsame i hi]
      exact hg.radius i hi
    · rw [← hl', htop]
      change _ ≤ M'
      push_cast
      lia
  · intro i hi
    rcases Nat.le_succ_iff.1 hi with hi | rfl
    · rw [← hl', ← hsame i hi]
      exact hg.center i hi
    · rw [← hl', htop]
      have := hF0.2.2 0 (by simpa using hM0)
      simpa [hg.center k le_rfl] using this
  · rw [← hl', htop]
    change 1 ≤ R'
    lia
  · intro i h1 hi
    rcases Nat.le_succ_iff.1 hi with hi | rfl
    · rw [← hl', ← hsame i hi]
      exact hg.marks i h1 hi
    · rw [← hl', htop]
      exact ⟨ha'0, hav, haw,
        show (0 : ℤ) ≤ R' by lia, le_max_left .., hspv, hspw⟩
  · intro i hi
    rw [← hl']
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · rw [← hsame i hi.le, ← hsame (i + 1) hi]
      exact hg.nest i hi
    · rw [← hsame i le_rfl, htop, ← hMdef]
      refine ⟨show M ≤ M' by lia, fun j hj => ?_⟩
      have := hF0.2.2 j hj
      simpa using this
  · rw [← hl', htop]
    exact hsafetop
  · rw [← hl', htop]
    exact hblock
  · exact hjoin

/-- The data of level `0`. -/
def lv0 : Lv := ⟨0, 0, 0, 1, 1, fun x => x⟩

lemma good_zero (v w : UnitAddCircle) : Good v w (fun _ => lv0) 0 where
  radius i hi := by
    obtain rfl : i = 0 := by lia
    simp [lv0]
  center _ _ := by simp [lv0]
  lpos := le_rfl
  marks i h1 hi := by lia
  nest i hi := by lia
  safe_top i h1 hi := by lia
  block := by
    refine ⟨fun x _ y _ h => show (x : ℝ) < y from Int.cast_lt.2 h, by simp [lv0], by simp [lv0],
      ?_, ?_⟩ <;>
    · intro i h1 hi
      lia
  join := by
    intro x0 y0 x1 y1 _ _ ⟨hlen, hslope⟩
    change 1 ≤ x1 - x0 at hlen
    have hD : (1 : ℝ) ≤ (x1 : ℝ) - x0 := by exact_mod_cast hlen
    have hD0 : (0 : ℝ) < (x1 : ℝ) - x0 := by linarith
    have hs : (0 : ℝ) < ((y1 : ℝ) - y0) / ((x1 : ℝ) - x0) := by
      refine div_pos ?_ hD0
      have := (abs_le.1 hslope).1
      norm_num at this
      linarith
    refine ⟨fun x => y0 + ((y1 : ℝ) - y0) / ((x1 : ℝ) - x0) * ((x : ℝ) - x0), ?_, by simp,
      ?_, ?_, ?_⟩
    · intro x _ y _ h
      have h' : (x : ℝ) < y := Int.cast_lt.2 h
      have := mul_lt_mul_of_pos_left (sub_lt_sub_right h' (x0 : ℝ)) hs
      dsimp only
      linarith
    · rw [div_mul_cancel₀ _ hD0.ne']
      ring
    all_goals
      intro i h1 hi
      lia

/-- The limit map at the integers, with its two return properties. -/
lemma exists_integer_map (hv : ∀ n : ℤ, n • v = 0 → n = 0)
    (hw : ∀ n : ℤ, n • w = 0 → n = 0) :
    ∃ F : ℤ → ℝ, StrictMono F ∧
      (∀ N : ℤ, ∃ M, N ≤ M ∧ 0 ≤ M ∧ F M = M ∧ F (-M) = -M) ∧
      ∀ ε > (0 : ℝ), ∀ N : ℤ, ∃ a > 0, ∃ M, N ≤ M ∧ F M = M ∧ F (-M) = -M ∧
        (∀ n, dn v n ≤ a → ∃ m, dn w m < ε ∧ ∀ j, |j| ≤ M → F (n + j) = m + F j) ∧
        (∀ m, dn w m ≤ a → ∃ n, dn v n < ε ∧ ∀ j, |j| ≤ M → F (n + j) = m + F j) := by
  choose next hnext using fun (k : ℕ) (p : {l : ℕ → Lv // Good v w l k}) => step hv hw p.property
  let f : (k : ℕ) → {l : ℕ → Lv // Good v w l k} := fun k =>
    Nat.rec ⟨fun _ => lv0, good_zero v w⟩
      (fun k p => ⟨update p.val (k + 1) (next k p), hnext k p⟩) k
  set l : ℕ → Lv := fun i => (f i).val i with hl
  have hagree : ∀ k, ∀ i ≤ k, (f k).val i = l i := by
    intro k
    induction k with
    | zero =>
      intro i hi
      obtain rfl : i = 0 := by lia
      rfl
    | succ k ih =>
      intro i hi
      rcases Nat.le_succ_iff.1 hi with hi | rfl
      · rw [← ih i hi]
        exact update_of_ne (by lia) _ _
      · rfl
  have hg : ∀ k, Good v w l k := fun k => good_congr (hagree k) (f k).property
  have hnest : ∀ k, ∀ i ≤ k, (l i).M ≤ (l k).M ∧ ∀ j, |j| ≤ (l i).M → (l k).B j = (l i).B j := by
    intro k
    induction k with
    | zero =>
      intro i hi
      obtain rfl : i = 0 := by lia
      exact ⟨le_rfl, fun _ _ => rfl⟩
    | succ k ih =>
      intro i hi
      rcases Nat.le_succ_iff.1 hi with hi | rfl
      · have h1 := ih i hi
        have h2 := (hg (k + 1)).nest k (by lia)
        refine ⟨h1.1.trans h2.1, fun j hj => ?_⟩
        rw [h2.2 j (hj.trans h1.1), h1.2 j hj]
      · exact ⟨le_rfl, fun _ _ => rfl⟩
  have hrad : ∀ i : ℕ, (i : ℤ) + 1 ≤ (l i).M := fun i => (hg i).radius i le_rfl
  have habs : ∀ (K : ℕ) (n : ℤ), n.natAbs ≤ K → |n| ≤ (l K).M := by
    intro K n hn
    have := hrad K
    rw [Int.abs_eq_natAbs]
    lia
  set F : ℤ → ℝ := fun n => (l n.natAbs).B n with hFdef
  have hF : ∀ (K : ℕ) (n : ℤ), |n| ≤ (l K).M → F n = (l K).B n := by
    intro K n hn
    rcases le_total n.natAbs K with h | h
    · exact ((hnest K _ h).2 n (habs _ n le_rfl)).symm
    · exact (hnest _ K h).2 n hn
  have hM0 : ∀ K, 0 ≤ (l K).M := fun K => by
    have := hrad K
    lia
  have hmono : StrictMono F := by
    intro x y hxy
    set K := max x.natAbs y.natAbs with hK
    have hx := habs K x (le_max_left ..)
    have hy := habs K y (le_max_right ..)
    rw [hF K x hx, hF K y hy]
    exact (hg K).block.mono (abs_le.1 hx) (abs_le.1 hy) hxy
  refine ⟨F, hmono, fun N => ?_, fun ε hε N => ?_⟩
  · refine ⟨(l N.natAbs).M, ?_, hM0 _, ?_, ?_⟩
    · have := hrad N.natAbs
      lia
    · rw [hF N.natAbs _ (abs_of_nonneg (hM0 _)).le]
      exact (hg _).block.right
    · rw [hF N.natAbs _ (by rw [abs_neg, abs_of_nonneg (hM0 _)]), (hg _).block.left]
      push_cast
      rfl
  · obtain ⟨n0, hn0⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    set k := max n0 N.natAbs with hk
    have hpow : (1 / 2 : ℝ) ^ (k + 1) < ε :=
      (pow_le_pow_of_le_one (by norm_num) (by norm_num)
        ((le_max_left n0 N.natAbs).trans (Nat.le_succ _))).trans_lt hn0
    have hmk := (hg (k + 1)).marks (k + 1) (by lia) le_rfl
    have hrest : ∀ (K : ℕ) (n m : ℤ), k + 1 ≤ K →
        Copy l (k + 1) (l K).B (-(l K).M) (l K).M n m →
        ∀ j, |j| ≤ (l k).M → F (n + j) = m + F j := by
      intro K n m hK hc j hj
      have h1 : -(l K).M ≤ n - (l k).M := hc.1
      have h2 : n + (l k).M ≤ (l K).M := hc.2.1
      have hjj := abs_le.1 hj
      have h3 : |n + j| ≤ (l K).M := abs_le.2 ⟨by lia, by lia⟩
      have h4 : (l K).B (n + j) = m + (l k).B j := hc.2.2 j hj
      rw [hF K _ h3, h4, hF k j hj]
    have hdiag : F (l k).M = (l k).M ∧ F (-(l k).M) = -(l k).M := by
      constructor
      · rw [hF k _ (abs_of_nonneg (hM0 _)).le]
        exact (hg _).block.right
      · rw [hF k _ (by rw [abs_neg, abs_of_nonneg (hM0 _)]), (hg _).block.left]
        push_cast
        rfl
    refine ⟨(l (k + 1)).a, hmk.1, (l k).M, ?_, hdiag.1, ?_, ?_, ?_⟩
    · have := hrad k
      lia
    · exact hdiag.2
    · intro n hn
      set K := max (k + 1) n.natAbs with hK
      obtain ⟨m, hm, hc⟩ := (hg K).block.hor (k + 1) (by lia) (le_max_left ..) n
        (abs_le.1 (habs K n (le_max_right ..))) hn
      exact ⟨m, hm.trans hpow, hrest K n m (le_max_left ..) hc⟩
    · intro m hm
      set K := max (k + 1) m.natAbs with hK
      obtain ⟨n, hn, hc⟩ := (hg K).block.ver (k + 1) (by lia) (le_max_left ..) m
        (abs_le.1 (habs K m (le_max_right ..))) hm
      exact ⟨n, hn.trans hpow, hrest K n m (le_max_left ..) hc⟩

/-- Piecewise linear interpolation of a map defined on the integers. -/
noncomputable def interp (F : ℤ → ℝ) (t : ℝ) : ℝ :=
  (1 - Int.fract t) * F ⌊t⌋ + Int.fract t * F (⌊t⌋ + 1)

lemma interp_int (F : ℤ → ℝ) (n : ℤ) : interp F n = F n := by simp [interp]

lemma interp_strictMono {F : ℤ → ℝ} (hF : StrictMono F) : StrictMono (interp F) := by
  intro s t hst
  have hs : F ⌊s⌋ < F (⌊s⌋ + 1) := hF (by lia)
  have ht : F ⌊t⌋ < F (⌊t⌋ + 1) := hF (by lia)
  have key : ∀ t : ℝ, interp F t = F ⌊t⌋ + Int.fract t * (F (⌊t⌋ + 1) - F ⌊t⌋) := by
    intro t
    unfold interp
    ring
  rw [key s, key t]
  rcases (Int.floor_le_floor hst.le).lt_or_eq with h | h
  · have h1 : F (⌊s⌋ + 1) ≤ F ⌊t⌋ := hF.monotone (by lia)
    have h2 := mul_lt_mul_of_pos_right (Int.fract_lt_one s) (sub_pos.2 hs)
    have h3 := mul_nonneg (Int.fract_nonneg t) (sub_pos.2 ht).le
    linarith
  · rw [h]
    have : Int.fract s < Int.fract t := by
      unfold Int.fract
      rw [h]
      linarith
    have := mul_lt_mul_of_pos_right this (sub_pos.2 ht)
    linarith

lemma interp_surjective {F : ℤ → ℝ} (hF : StrictMono F)
    (hunb : ∀ N : ℤ, ∃ M, N ≤ M ∧ 0 ≤ M ∧ F M = M ∧ F (-M) = -M) :
    Surjective (interp F) := by
  intro y
  obtain ⟨N, hN⟩ := exists_nat_gt |y|
  obtain ⟨M, hNM, -, h1, h2⟩ := hunb N
  have hy := abs_lt.1 hN
  have hMr : (N : ℝ) ≤ M := by exact_mod_cast hNM
  obtain ⟨n, hn, hmax⟩ := Int.exists_greatest_of_bdd (P := fun n => F n ≤ y)
    ⟨M, fun z hz => by
      by_contra hc
      have := hF (not_le.1 hc)
      rw [h1] at this
      linarith⟩ ⟨-M, by rw [h2]; linarith⟩
  have hlt : y < F (n + 1) := by
    by_contra hc
    have := hmax _ (not_lt.1 hc)
    lia
  have hd : 0 < F (n + 1) - F n := sub_pos.2 (hF (by lia))
  set u := (y - F n) / (F (n + 1) - F n) with hu
  have hu0 : 0 ≤ u := div_nonneg (sub_nonneg.2 hn) hd.le
  have hu1 : u < 1 := by
    rw [hu, div_lt_one hd]
    linarith
  have hfl : ⌊(n : ℝ) + u⌋ = n := by
    rw [Int.floor_intCast_add, Int.floor_eq_zero_iff.2 ⟨hu0, hu1⟩, add_zero]
  have hfr : Int.fract ((n : ℝ) + u) = u := by
    rw [Int.fract_intCast_add, Int.fract_eq_self.2 ⟨hu0, hu1⟩]
  refine ⟨n + u, ?_⟩
  have : u * (F (n + 1) - F n) = y - F n := div_mul_cancel₀ _ hd.ne'
  unfold interp
  rw [hfl, hfr]
  linear_combination this

lemma interp_shift {F : ℤ → ℝ} {n m M : ℤ} (h : ∀ j, |j| ≤ M → F (n + j) = m + F j)
    (t : ℝ) (ht : |t| < M) : interp F (n + t) = m + interp F t := by
  have ht' := abs_lt.1 ht
  have h1 : -M ≤ ⌊t⌋ := Int.le_floor.2 (by push_cast; linarith)
  have h2 : ⌊t⌋ < M := Int.floor_lt.2 ht'.2
  unfold interp
  rw [Int.floor_intCast_add, Int.fract_intCast_add, add_assoc,
    h ⌊t⌋ (abs_le.2 ⟨h1, h2.le⟩), h (⌊t⌋ + 1) (abs_le.2 ⟨by lia, by lia⟩)]
  ring

/-- The orbit of the flow of slope `α`, with time measured in turns of the first factor. -/
noncomputable def orb (α s : ℝ) : UnitAddCircle × UnitAddCircle :=
  ((s : UnitAddCircle), ((α * s : ℝ) : UnitAddCircle))

lemma coe_int_mul (α : ℝ) (n : ℤ) :
    ((α * n : ℝ) : UnitAddCircle) = n • (α : UnitAddCircle) := by
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, mul_comm]

lemma coe_int (n : ℤ) : ((n : ℝ) : UnitAddCircle) = 0 := by
  rw [AddCircle.coe_eq_zero_iff]
  exact ⟨n, by simp⟩

lemma irr_smul {α : ℝ} (hα : ∀ q : ℚ, (q : ℝ) ≠ α) (n : ℤ)
    (h : n • (α : UnitAddCircle) = 0) : n = 0 := by
  rw [← AddCircle.coe_zsmul, AddCircle.coe_eq_zero_iff] at h
  obtain ⟨m, hm⟩ := h
  rw [zsmul_eq_mul, zsmul_eq_mul, mul_one] at hm
  by_contra hn
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.2 hn
  apply hα (m / n)
  push_cast
  rw [hm, mul_div_cancel_left₀ _ hn']

lemma orb_injective {α : ℝ} (hα : ∀ q : ℚ, (q : ℝ) ≠ α) : Injective (orb α) := by
  intro s t h
  obtain ⟨h1, h2⟩ := Prod.mk.inj h
  have h1' : ((s - t : ℝ) : UnitAddCircle) = 0 := by rw [AddCircle.coe_sub, h1, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).1 h1'
  rw [zsmul_eq_mul, mul_one] at hn
  have : n • (α : UnitAddCircle) = 0 := by
    rw [← coe_int_mul, hn, mul_sub, AddCircle.coe_sub, h2, sub_self]
  rw [irr_smul hα n this, Int.cast_zero] at hn
  linarith

/-- A map of the line with the return property induces a continuous map between the orbits. -/
lemma continuous_orbit {α β : ℝ} (hα : ∀ q : ℚ, (q : ℝ) ≠ α) (h : ℝ → ℝ)
    (hc : Continuous h)
    (hret : ∀ ε > (0 : ℝ), ∀ N : ℤ, ∃ a > 0, ∃ M, N ≤ M ∧ ∀ n, dn (α : UnitAddCircle) n ≤ a →
      ∃ m, dn (β : UnitAddCircle) m < ε ∧ ∀ t : ℝ, |t| < M → h (n + t) = m + h t) :
    Continuous fun x : range (orb α) =>
      orb β (h ((Equiv.ofInjective _ (orb_injective hα)).symm x)) := by
  refine continuous_iff_seqContinuous.2 fun x x₀ hx => ?_
  set e := Equiv.ofInjective _ (orb_injective hα) with he
  set t : ℕ → ℝ := fun j => e.symm (x j) with ht
  set s := e.symm x₀ with hs
  have hval : ∀ y : range (orb α), orb α (e.symm y) = (y : UnitAddCircle × UnitAddCircle) :=
    fun y => Equiv.apply_ofInjective_symm (orb_injective hα) y
  have hx' : Tendsto (fun j => orb α (t j)) atTop (𝓝 (orb α s)) := by
    simp only [ht, hs, hval]
    exact (continuous_subtypeVal.tendsto x₀).comp hx
  have h1 : Tendsto (fun j => (t j : UnitAddCircle)) atTop (𝓝 (s : UnitAddCircle)) := hx'.fst_nhds
  have h2 : Tendsto (fun j => ((α * t j : ℝ) : UnitAddCircle)) atTop
      (𝓝 ((α * s : ℝ) : UnitAddCircle)) := hx'.snd_nhds
  set n : ℕ → ℤ := fun j => round (t j - s) with hn
  set u : ℕ → ℝ := fun j => t j - n j with hu
  have hmk : Continuous fun r : ℝ => (r : UnitAddCircle) := AddCircle.continuous_mk' 1
  have hus : Tendsto u atTop (𝓝 s) := by
    have h3 := tendsto_iff_norm_sub_tendsto_zero.1 h1
    have h4 : ∀ j, ‖(t j : UnitAddCircle) - (s : UnitAddCircle)‖ = ‖u j - s‖ := by
      intro j
      rw [← AddCircle.coe_sub, UnitAddCircle.norm_eq, Real.norm_eq_abs]
      congr 1
      simp only [hu, hn]
      ring
    simp only [h4] at h3
    exact tendsto_iff_norm_sub_tendsto_zero.2 h3
  have htu : ∀ j, t j = n j + u j := fun j => by simp [hu]
  have hnv : Tendsto (fun j => dn (α : UnitAddCircle) (n j)) atTop (𝓝 0) := by
    have h3 := h2.sub ((hmk.tendsto _).comp (hus.const_mul α))
    rw [sub_self] at h3
    have h4 := h3.norm
    rw [norm_zero] at h4
    refine h4.congr fun j => ?_
    simp only [comp_apply, dn]
    rw [← coe_int_mul, ← AddCircle.coe_sub]
    congr 2
    rw [htu j]
    ring
  have hhu : Tendsto (fun j => h (u j)) atTop (𝓝 (h s)) := (hc.tendsto s).comp hus
  -- Eventually the return property applies.
  have hev : ∀ ε > (0 : ℝ), ∀ᶠ j in atTop, ∃ m, dn (β : UnitAddCircle) m < ε ∧
      h (t j) = m + h (u j) := by
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (|s| + 1)
    obtain ⟨a, ha, M, hNM, hM⟩ := hret ε hε N
    have hMr : (N : ℝ) ≤ M := by exact_mod_cast hNM
    have e1 : ∀ᶠ j in atTop, dn (α : UnitAddCircle) (n j) < a :=
      hnv.eventually (eventually_lt_nhds ha)
    have e2 : ∀ᶠ j in atTop, |u j| < |s| + 1 :=
      hus.abs.eventually (eventually_lt_nhds (lt_add_one |s|))
    filter_upwards [e1, e2] with j j1 j2
    obtain ⟨m, hm, hsh⟩ := hM (n j) j1.le
    refine ⟨m, hm, ?_⟩
    rw [htu j]
    exact hsh _ (by linarith)
  have g1 : Tendsto (fun j => (h (t j) : UnitAddCircle)) atTop (𝓝 (h s : UnitAddCircle)) := by
    refine ((hmk.tendsto _).comp hhu).congr' ?_
    filter_upwards [hev 1 one_pos] with j ⟨m, _, hm⟩
    rw [comp_apply, hm, AddCircle.coe_add, coe_int, zero_add]
  have g2 : Tendsto (fun j => ((β * h (t j) : ℝ) : UnitAddCircle)) atTop
      (𝓝 ((β * h s : ℝ) : UnitAddCircle)) := by
    refine Metric.tendsto_nhds.2 fun ε hε => ?_
    have h3 := Metric.tendsto_nhds.1 ((hmk.tendsto _).comp (hhu.const_mul β)) (ε / 2) (half_pos hε)
    filter_upwards [h3, hev (ε / 2) (half_pos hε)] with j j1 ⟨m, hm, hm'⟩
    have h4 : ((β * h (t j) : ℝ) : UnitAddCircle) =
        m • (β : UnitAddCircle) + ((β * h (u j) : ℝ) : UnitAddCircle) := by
      rw [hm', mul_add, AddCircle.coe_add, coe_int_mul]
    rw [comp_apply] at j1
    rw [h4, dist_eq_norm, add_sub_assoc]
    rw [dist_eq_norm] at j1
    exact (norm_add_le _ _).trans_lt (by unfold dn at hm; linarith)
  exact g1.prodMk_nhds g2

lemma orbit_homeomorph {α β : ℝ} (hα : ∀ q : ℚ, (q : ℝ) ≠ α)
    (hβ : ∀ q : ℚ, (q : ℝ) ≠ β) : Nonempty (range (orb α) ≃ₜ range (orb β)) := by
  obtain ⟨F, hF, hunb, hret⟩ := exists_integer_map (irr_smul hα) (irr_smul hβ)
  set h : ℝ ≃o ℝ := StrictMono.orderIsoOfSurjective (interp F) (interp_strictMono hF)
    (interp_surjective hF hunb) with hh
  have happ : ∀ t, h t = interp F t := fun _ => rfl
  have hc : Continuous h := h.toHomeomorph.continuous
  have hc' : Continuous h.symm := h.symm.toHomeomorph.continuous
  have c1 := continuous_orbit (β := β) hα h hc (fun ε hε N => by
    obtain ⟨a, ha, M, hNM, -, -, h1, -⟩ := hret ε hε N
    refine ⟨a, ha, M, hNM, fun n hn => ?_⟩
    obtain ⟨m, hm, hs⟩ := h1 n hn
    exact ⟨m, hm, fun t ht => interp_shift hs t ht⟩)
  have c2 := continuous_orbit (β := α) hβ h.symm hc' (fun ε hε N => by
    obtain ⟨M0, hM0, -⟩ := hunb N
    obtain ⟨a, ha, M, hNM, hFM, hFneg, -, h2⟩ := hret ε hε M0
    refine ⟨a, ha, M, hM0.trans hNM, fun m hm => ?_⟩
    obtain ⟨n, hn, hs⟩ := h2 m hm
    refine ⟨n, hn, fun v hv => ?_⟩
    have hv' := abs_lt.1 hv
    have hsm : |h.symm v| < M := by
      refine abs_lt.2 ⟨h.lt_symm_apply.2 ?_, h.symm_apply_lt.2 ?_⟩
      · rw [happ, ← Int.cast_neg, interp_int, hFneg]
        exact hv'.1
      · rw [happ, interp_int, hFM]
        exact hv'.2
    apply h.injective
    rw [h.apply_symm_apply, happ, interp_shift hs _ hsm, ← happ, h.apply_symm_apply])
  let e1 := Equiv.ofInjective _ (orb_injective hα)
  let e2 := Equiv.ofInjective _ (orb_injective hβ)
  refine ⟨{ toEquiv := (e1.symm.trans h.toEquiv).trans e2
            continuous_toFun := c1.subtype_mk _
            continuous_invFun := c2.subtype_mk _ }⟩

public section

/-- **Aarts–Oversteegen Question 20**: all irrational flow orbits on the torus are
homeomorphic. -/
theorem proved : AartsOversteegenIrrationalTorusFlowOrbitsHomeomorphic := by
  intro α β hα hβ
  set φ : UnitAddCircle ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero with hφ
  set Φ := φ.prodCongr φ with hΦ
  have hrange : ∀ γ : ℝ, Φ '' range (orb γ) =
      range fun t : ℝ => (Circle.exp t, Circle.exp (γ * t)) := by
    intro γ
    have hsurj : Surjective fun s : ℝ => 2 * Real.pi * s := fun t =>
      ⟨t / (2 * Real.pi), mul_div_cancel₀ t (by positivity)⟩
    rw [← range_comp, ← hsurj.range_comp fun t : ℝ => (Circle.exp t, Circle.exp (γ * t))]
    congr 1
    funext s
    have h : ∀ r : ℝ, φ (r : UnitAddCircle) = Circle.exp (2 * Real.pi * r) := by
      intro r
      rw [hφ, AddCircle.homeomorphCircle_apply, AddCircle.toCircle_apply_mk, div_one]
    refine Prod.ext (h s) ((h (γ * s)).trans ?_)
    change _ = Circle.exp (γ * (2 * Real.pi * s))
    congr 1
    ring
  obtain ⟨e⟩ := orbit_homeomorph hα hβ
  exact ⟨(Homeomorph.setCongr (hrange α).symm).trans <| (Φ.image _).symm.trans <|
    e.trans <| (Φ.image _).trans <| Homeomorph.setCongr (hrange β)⟩

end

end TopologyByExample.OpenProblems.Resolved.TbeOp1187
