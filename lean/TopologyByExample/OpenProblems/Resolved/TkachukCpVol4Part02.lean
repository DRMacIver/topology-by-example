/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.Consolidated.TbeOp0449

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.TkachukCpVol4Part02`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0449/Blocks.lean
section _Consolidated_001

/-!
# Combining separated blocks of tests

A row discrepancy from an earlier block may be large. In this case we omit
the current block. This permits a direct triangular argument after thinning.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

/-- Extra input sheet on one branch. -/
def offset (b : Bool) : ℕ := if b then 0 else 1

/-- Both output branches start at zero. -/
def flat (_ : Bool) : ℕ := 0

/-- Index in the shared part, or a dummy value before the offset and on the remainder. -/
def pos : Sky d δ → ℕ
  | node b n _ => n - δ b
  | roof _ _ => 0

/-- Values on a finite block, with zero on the remainder. -/
def sample (F : ℕ → R → ℝ) : Sky d δ → ℝ
  | node b n t => if δ b ≤ n then F (n - δ b) t else 0
  | roof _ _ => 0

variable (T : Rep d δ flat) (r : R)

/-- Discrepancy on an arbitrary function, using the finite rows. -/
def gap (n : ℕ) (f : Sky d δ → ℝ) : ℝ :=
  (∑ x ∈ (T.a (node false n r)).support, T.a (node false n r) x * f x) -
    ∑ x ∈ (T.a (node true n r)).support, T.a (node true n r) x * f x

theorem gap_tendsto (f : CpSpace (Sky d δ)) : Tendsto (fun n => gap T r n f.val) atTop (𝓝 0) := by
  simpa [gap, seq, flat, T.ha] using seq_close (T.T f).property r

/-- Only finitely many coordinates matter at a given row. -/
def relevant (n : ℕ) : Finset (Sky d δ) := by
  classical
  exact (T.a (node false n r)).support ∪ (T.a (node true n r)).support

theorem mem_relevant (b : Bool) (n : ℕ) (x : Sky d δ)
    (hx : x ∈ (T.a (node b n r)).support) : x ∈ relevant T r n := by
  classical
  cases b
  · exact Finset.mem_union_left _ hx
  · exact Finset.mem_union_right _ hx

private theorem gap_sum (n : ℕ) (f : Sky d δ → ℝ) (s : Finset ℕ) (w : ℕ → ℝ)
    (g : ℕ → Sky d δ → ℝ) (h : ∀ x ∈ relevant T r n, f x = ∑ j ∈ s, w j * g j x) :
    gap T r n f = ∑ j ∈ s, w j * gap T r n (g j) := by
  have he (b : Bool) :
      (∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * f x) =
      ∑ j ∈ s, w j * ∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * g j x := by
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [h x (mem_relevant T r b n x hx), Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
  unfold gap
  rw [he false, he true]
  simp only [mul_sub, Finset.sum_sub_distrib]

private theorem weights (D : ℕ → ℕ → ℝ) (ε : ℝ) (hd : ∀ i, ε < |D i i|) (t : Set ℕ) :
    ∃ w : ℕ → ℝ, (∀ i, w i = 0 ∨ w i = 1) ∧ (∀ i ∉ t, w i = 0) ∧
      ∀ i ∈ t, ε / 2 ≤ |∑ j ∈ Finset.range (i + 1), w j * D i j| := by
  classical
  let step (i : ℕ) (u : ∀ j, j < i → ℝ) : ℝ :=
    if i ∈ t ∧ |∑ j : Fin i, u j j.isLt * D i j| < ε / 2 then 1 else 0
  let w := Nat.lt_wfRel.wf.fix (C := fun _ => ℝ) step
  have hw (i : ℕ) : w i = if i ∈ t ∧ |∑ j ∈ Finset.range i, w j * D i j| < ε / 2
      then 1 else 0 := by
    rw [← Fin.sum_univ_eq_sum_range (fun j => w j * D i j)]
    exact WellFounded.fix_eq _ step i
  refine ⟨w, fun i => ?_, fun i hi => ?_, fun i hi => ?_⟩
  · rw [hw]
    split <;> simp
  · simp [hw i, hi]
  · rw [Finset.sum_range_succ, hw i]
    split
    next h =>
      rw [one_mul]
      generalize ∑ j ∈ Finset.range i, w j * D i j = a at *
      have ht := abs_add_le (a + D i i) (-a)
      rw [show a + D i i + -a = D i i by ring, abs_neg] at ht
      linarith [hd i, h.2]
    next h => simpa using (le_of_not_gt fun h' => h ⟨hi, h'⟩)

private theorem block_index (M : ℕ → ℕ) (hm : StrictMono M) (hz : M 0 = 0) :
    ∃ q : ℕ → ℕ, Tendsto q atTop atTop ∧ ∀ m, M (q m) ≤ m ∧ m < M (q m + 1) := by
  have h (m : ℕ) : ∃ i, m < M (i + 1) := ⟨m, lt_of_lt_of_le (Nat.lt_succ_self _) (hm.id_le _)⟩
  let q (m : ℕ) := Nat.find (h m)
  have he (m : ℕ) : m < M (q m + 1) := Nat.find_spec (h m)
  refine ⟨q, tendsto_atTop.2 fun i => ?_, fun m => ⟨?_, he m⟩⟩
  · filter_upwards [eventually_ge_atTop (M i)] with m hmi
    exact Nat.le_of_lt_succ (hm.lt_iff_lt.mp (hmi.trans_lt (he m)))
  · rcases hq : q m with _ | i
    · simp [hz]
    · exact le_of_not_gt (Nat.find_min (h m) (show i < q m by omega))

private theorem choose_blocks (q : ℕ → ℕ) (hq : Tendsto q atTop atTop) :
    ∃ t : Set ℕ, t.Infinite ∧ ∀ n (u : Free) y, roof u y ∈ relevant T r n →
      ∀ᶠ m in (u.val : Filter ℕ), q m ∉ t := by
  let H (x : Sky d δ) : Free :=
    match x with
    | node .. => ⟨Ultrafilter.of atTop, Ultrafilter.of_le _⟩
    | roof u _ => u
  let G (u : Free) : Free := ⟨Ultrafilter.map q u.val, by
    rw [Ultrafilter.coe_map]
    exact hq.mono_left u.property⟩
  let s : Set (Sky d δ) := ⋃ n, ↑(relevant T r n)
  have hs : s.Countable := countable_iUnion fun n => (relevant T r n).countable_toSet
  obtain ⟨t, ht, h⟩ := thinning _ (hs.image (G ∘ H))
  refine ⟨t, ht, fun n u y hmem => ?_⟩
  have hm : G u ∈ (G ∘ H) '' s :=
    ⟨roof u y, mem_iUnion.mpr ⟨n, hmem⟩, rfl⟩
  have ha := h _ hm
  change ∀ᶠ m in (Ultrafilter.map q u.val : Filter ℕ), m ∉ t at ha
  rw [Ultrafilter.coe_map, eventually_map] at ha
  exact ha

/-- Data for a single discrepancy witnessed on input indices in a finite interval. -/
structure Block (ε : ℝ) (m k : ℕ) where
  /-- Output row. -/
  n : ℕ
  /-- The output rows must escape to infinity. -/
  hn : m ≤ n
  /-- The output rows see no later input coordinates. -/
  hk : ∀ x ∈ relevant T r n, pos x < k
  /-- Data on the common coordinates. -/
  F : ℕ → R → ℝ
  /-- Continuity for each label test. -/
  hc : ∀ j, Continuous (F j)
  /-- Uniform bound. -/
  hb : ∀ j t, |F j t| ≤ 1
  /-- Support condition. -/
  hs : ∀ j t, F j t ≠ 0 → m ≤ j ∧ j < k
  /-- The required lower bound on the discrepancy. -/
  hd : ε < |gap T r n (sample F)|

private theorem no_sequence {ε : ℝ} (he : 0 < ε) (M : ℕ → ℕ)
    (hm : StrictMono M) (hz : M 0 = 0)
    (p : ∀ i, Block T r ε (M i) (M (i + 1))) : False := by
  obtain ⟨q, ht, hq⟩ := block_index M hm hz
  obtain ⟨t, hti, ht'⟩ := choose_blocks T r q ht
  let D (i j : ℕ) := gap T r (p i).n (sample (p j).F)
  obtain ⟨w, hw, hzero, hw'⟩ := weights D ε (fun i => (p i).hd) t
  let F (m : ℕ) (y : R) := w (q m) * (p (q m)).F m y
  have hc (m) : Continuous (F m) := continuous_const.mul ((p (q m)).hc m)
  have hb (m y) : |F m y| ≤ 1 := by
    unfold F
    rcases hw (q m) with h | h
    · simp [h]
    · simpa [h] using (p (q m)).hb m y
  obtain ⟨f, hf, hf'⟩ := shared (d := d) δ F hc hb
  have eq (i) (x) (hx : x ∈ relevant T r (p i).n) :
      f.val x = ∑ j ∈ Finset.range (i + 1), w j * sample (p j).F x := by
    cases x with
    | roof u y =>
      have hl : ∀ᶠ m in (u.val : Filter ℕ), F m y = 0 := by
        filter_upwards [ht' _ u y hx] with m h
        simp [F, hzero _ h]
      simp [hf' u y 0 hl, sample]
    | node b n y =>
      rw [hf]
      by_cases h : δ b ≤ n
      · simp only [sample, ite_eq_left h]
        let m := n - δ b
        have hi : q m < i + 1 := hm.lt_iff_lt.mp ((hq m).1.trans_lt ((p i).hk _ hx))
        rw [Finset.sum_eq_single_of_mem (q m) (Finset.mem_range.mpr hi)]
        intro j _ hj
        have h0 : (p j).F m y = 0 := by
          by_contra hn
          obtain ⟨hl, hu⟩ := (p j).hs m y hn
          have h₁ := hm.lt_iff_lt.mp (hl.trans_lt (hq m).2)
          have h₂ := hm.lt_iff_lt.mp ((hq m).1.trans_lt hu)
          omega
        exact mul_eq_zero_of_right _ h0
      · simp [sample, h]
  have limit := (gap_tendsto T r f).abs
  rw [abs_zero] at limit
  obtain ⟨N, hN⟩ := eventually_atTop.mp (limit.eventually_lt_const (half_pos he))
  obtain ⟨i,hi,hNi⟩ := hti.exists_gt N
  have hlt := hN (p i).n ((hNi.le.trans (hm.id_le i)).trans (p i).hn)
  rw [gap_sum T r (p i).n f.val _ w (fun j => sample (p j).F) (eq i)] at hlt
  exact absurd (hw' i hi) (not_le_of_gt hlt)

theorem no_blocks {ε : ℝ} (he : 0 < ε)
    (h : ∀ m, ∃ k > m, Nonempty (Block T r ε m k)) : False := by
  choose k hk hp using h
  let M (i : ℕ) : ℕ := Nat.rec (motive := fun _ => ℕ) 0 (fun _ a => k a) i
  exact no_sequence T r he M (strictMono_nat_of_lt_succ (fun i => hk (M i))) rfl
    (fun i => (hp (M i)).some)

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_001

-- Source: TbeOp0449/Matrix.lean
section _Consolidated_002

/-!
# Invertibility on a single branch

The two-step condition identifies the intermediate support of a composite.
Interpolation at the finitely many input points involved in one row then
computes the composite on arbitrary bounded vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

variable {η : Bool → ℕ}

open BoundedContinuousFunction

/-- Coordinate space of the restricted operators. -/
abbrev V := ℕ →ᵇ ℝ

/-- Extend a vector by zero outside one branch at one label. -/
def spanLine (δ : Bool → ℕ) (b : Bool) (r : R) (v : V) : Sky d δ → ℝ :=
  extend (line δ b r) v (fun _ => 0)

theorem spanLine_apply (b : Bool) (r : R) (v : V) (m : ℕ) :
    spanLine (d := d) δ b r v (node b m r) = v m :=
  (injective_line b r).extend_apply v _ m

theorem spanLine_other (b : Bool) (r : R) (v : V) (x : Sky d δ)
    (h : x ∉ range (line δ b r)) : spanLine δ b r v x = 0 :=
  extend_apply' v _ x h

private theorem submatrix {X : Type} (a : ℕ → X →₀ ℝ) (u : ℕ → X)
    (hu : Injective u) (h : ∃ C, ∀ n, ∑ x ∈ (a n).support, |a n x| ≤ C) :
    ∃ M : V →L[ℝ] V, ∀ (v : V) n,
      M v n = ∑ x ∈ (a n).support, a n x * extend u v (fun _ => 0) x := by
  classical
  let b (n : ℕ) := Finsupp.comapDomain u (a n) hu.injOn
  have hs (n : ℕ) : (b n).support.image u ⊆ (a n).support := by
    intro x hx
    obtain ⟨m,hm,rfl⟩ := Finset.mem_image.mp hx
    simpa [Finsupp.mem_support_iff, b] using hm
  have hb : ∃ C, ∀ n, ∑ m ∈ (b n).support, |b n m| ≤ C := by
    obtain ⟨C,hc⟩ := h
    refine ⟨C, fun n => ?_⟩
    have he := Finset.sum_le_sum_of_subset_of_nonneg (f := fun x => |a n x|)
      (hs n) (fun _ _ _ => abs_nonneg _)
    rw [Finset.sum_image hu.injOn] at he
    exact he.trans (hc n)
  refine ⟨rows b hb, fun v n => ?_⟩
  rw [rows_apply, ← Finset.sum_subset (hs n) ?_, Finset.sum_image hu.injOn]
  · simp only [b, Finsupp.comapDomain_apply, hu.extend_apply]
  · intro x hx hnx
    rw [extend_apply' _ _ x ?_, mul_zero]
    rintro ⟨m, rfl⟩
    apply hnx
    exact Finset.mem_image.mpr ⟨m, by simpa [Finsupp.mem_support_iff, b] using hx, rfl⟩

theorem matrix (T : Rep d δ η) (b : Bool) (r : R) :
    ∃ M : V →L[ℝ] V, ∀ (v : V) n, M v n =
      ∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * spanLine δ b r v x :=
  submatrix (T.a ∘ line η b r) (line δ b r) (injective_line ..)
    (rows_bound T.T T.a T.ha (line η b r) (nodes_bound b r))

private theorem finite_test {X : Type} [TopologicalSpace X] [T35Space X]
    (s : Finset X) (g : X → ℝ) : ∃ f : CpSpace X, ∀ x ∈ s, f.val x = g x := by
  classical
  choose u hu hu0 hu1 using fun i => CompletelyRegularSpace.completely_regular i
    (↑(s.erase i) : Set X) (s.erase i).finite_toSet.isClosed (by simp)
  let f : C(X, ℝ) := ∑ i ∈ s, (⟨fun x => g i * (1 - (u i x : ℝ)),
    continuous_const.mul (continuous_const.sub (hu i).subtypeVal)⟩ : C(X, ℝ))
  refine ⟨⟨f, f.continuous⟩, fun x hx => ?_⟩
  change f x = _
  unfold f
  rw [ContinuousMap.sum_apply, Finset.sum_eq_single_of_mem x hx]
  · simp [hu0]
  intro i _ hi
  have he := hu1 i (show x ∈ (↑(s.erase i) : Set X) by simp [Ne.symm hi, hx])
  simp [he]

theorem matrix_inverse (T : Rep d δ η) (S : Rep d η δ)
    (ht : ∀ f, T.T (S.T f) = f) (b : Bool) (r : R) (h : Feedback T S r)
    (P Q : V →L[ℝ] V)
    (hp : ∀ (v : V) n, P v n =
      ∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * spanLine δ b r v x)
    (hq : ∀ (v : V) n, Q v n =
      ∑ x ∈ (S.a (node b n r)).support, S.a (node b n r) x * spanLine η b r v x) :
    LeftInverse P Q := by
  classical
  intro v
  ext n
  let y := node (d := d) (δ := η) b n r
  let s := (T.a y).support.biUnion fun x => (S.a x).support
  obtain ⟨f, hf⟩ := finite_test (insert y s) (spanLine η b r v)
  have hy : (T.T (S.T f)).val y = v n := by
    rw [ht, hf _ (Finset.mem_insert_self ..)]
    exact spanLine_apply ..
  rw [T.ha] at hy
  rw [hp]
  refine Eq.trans ?_ hy
  refine Finset.sum_congr rfl fun x hx => congrArg (_ * ·) ?_
  rw [S.ha]
  have he (z) (hz : z ∈ (S.a x).support) : f.val z = spanLine η b r v z :=
    hf _ (Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨x,hx,hz⟩))
  by_cases hm : x ∈ range (line δ b r)
  · obtain ⟨m,rfl⟩ := hm
    unfold line
    rw [spanLine_apply, hq]
    exact Finset.sum_congr rfl fun z hz => congrArg (_ * ·) (he z hz).symm
  rw [spanLine_other _ _ _ _ hm]
  symm
  refine Finset.sum_eq_zero fun z hz => ?_
  rw [he z hz, spanLine_other _ _ _ _ ?_, mul_zero]
  rintro ⟨m,rfl⟩
  exact hm (h b n x hx m hz)

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_002

-- Source: TbeOp0449/Rigid.lean
section _Consolidated_003

/-!
# Two graphs with a rigid pair for every countable family of tests

Code the partial maps by closed relations and include the diagonal as a test
so the two distinguished points are different. A test followed by an inverse
must preserve the label, and the one-way tests exclude changing sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open Rigid

/-- Some pair over a common label avoids every cross map, and a move from
the pair to either graph cannot be reversed unless it fixes the point. -/
theorem rigid : ∃ d : Bool → R → R,
    ∀ (ι : Type) [Countable ι] (s : ι → Set Z) (f : ∀ i, s i → Z),
      (∀ i, Continuous (f i)) → ∃ r, atGraph d false r ≠ atGraph d true r ∧
      (∀ i b (x : s i), x.val = atGraph d b r → f i x ≠ atGraph d (!b) r) ∧
      (∀ i j b c (x : s i) (y : s j) t, x.val = atGraph d b r → y.val = atGraph d c t →
        f i x = y.val → f j y = x.val → b = c ∧ r = t) := by
  obtain ⟨d, hd⟩ := graph_tests
  refine ⟨d, fun ι _ s f hf ↦ ?_⟩
  let diag : Code := ⟨diagonal Z, isClosed_diagonal⟩
  let F := fun i ↦ code (f i)
  obtain ⟨T, ht⟩ := ((countable_range F).insert diag).exists_eq_range
    ⟨diag, mem_insert _ _⟩
  obtain ⟨n, hn⟩ := (show diag ∈ range T from ht ▸ mem_insert _ _)
  have hcode (i : ι) : ∃ m, T m = code (f i) := by
    change F i ∈ range T
    rw [← ht]
    exact .inr (mem_range_self i)
  obtain ⟨r, hcross, hback⟩ := hd T
  have hne : atGraph d false r ≠ atGraph d true r := by
    intro he
    apply hcross n false
    rw [hn]
    change Reads diag (atGraph d false r) (atGraph d true r)
    rw [he]
    exact ⟨rfl, fun _ h ↦ Eq.symm h⟩
  have avoid (i b) (x : s i) (hx : x.val = atGraph d b r) (he : f i x = atGraph d (!b) r) :
      False := by
    obtain ⟨m, hm⟩ := hcode i
    apply hcross m b
    rw [hm, ← he, ← hx]
    exact reads_code (hf i) x
  refine ⟨r, hne, avoid, ?_⟩
  intro i j b c x y t hx hy hxy hyx
  obtain ⟨u, hu⟩ := hcode i
  obtain ⟨v, hv⟩ := hcode j
  have he : r = t := by
    apply hback u v b c
    · rw [hu, ← hx, ← hy, ← hxy]
      exact reads_code (hf i) x
    rw [hv, ← hx, ← hy, ← hyx]
    exact reads_code (hf j) y
  subst t
  refine ⟨?_, rfl⟩
  by_contra hbc
  have hc : c = !b := by cases b <;> cases c <;> first | rfl | exact (hbc rfl).elim
  exact avoid i b x hx (hxy.trans (hy.trans (by rw [hc])))

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_003

-- Source: TbeOp0449/Agreement.lean
section _Consolidated_004

/-!
# Agreement far out on the two branches

For paired inputs, a single pair of output rows can be tested by killing
all other labels in its support. The block argument makes this uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

open BoundedContinuousFunction

/-- Pad a vector by a zero in each unpaired position. -/
def pad (b : Bool) : V →L[ℝ] V :=
  rows (fun n => Finsupp.single (n - offset b) (if offset b ≤ n then 1 else 0)) (by
    refine ⟨1, fun n => ?_⟩
    by_cases h : offset b ≤ n <;> simp [h])

theorem pad_apply (b : Bool) (v : V) (n : ℕ) :
    pad b v n = if offset b ≤ n then v (n - offset b) else 0 := by
  unfold pad
  rw [rows_apply]
  by_cases h : offset b ≤ n <;> simp [h]

theorem injective_pad (b) : Injective (pad b) := by
  intro v w h
  ext n
  simpa [pad_apply] using congrArg (fun f : V => f (n + offset b)) h

theorem missed : ¬ Surjective (pad false) := by
  intro h
  obtain ⟨v,hv⟩ := h (BoundedContinuousFunction.const ℕ (1 : ℝ))
  have he := congrArg (fun f : V => f 0) hv
  simp [pad_apply, offset] at he

theorem onto : Surjective (pad true) := by
  intro v
  exact ⟨v, by ext n; simp [pad_apply, offset]⟩

variable (T : Rep d δ flat) (r : R)

private theorem single_label (s : Finset R) (r : R) :
    ∃ g : R → ℝ, Continuous g ∧ (∀ t, |g t| ≤ 1) ∧ g r = 1 ∧
      ∀ t ∈ s, t ≠ r → g t = 0 := by
  classical
  obtain ⟨g,hg,h0,h1⟩ := CompletelyRegularSpace.completely_regular r
    (↑(s.erase r) : Set R) (s.erase r).finite_toSet.isClosed (by simp)
  refine ⟨fun t => 1 - (g t : ℝ), continuous_const.sub hg.subtypeVal, fun t => ?_,
    by simp [h0], fun t ht hn => ?_⟩
  · rw [abs_of_nonneg (sub_nonneg.mpr (g t).property.2)]
    exact sub_le_self _ (g t).property.1
  · have he := h1 (show t ∈ (↑(s.erase r) : Set R) by simp [ht, hn])
    simp [he]

private theorem relevant_bound (m : ℕ) :
    ∃ k > m, ∀ n ≤ m, ∀ x ∈ relevant T r n, pos x < k := by
  classical
  let s := (Finset.range (m + 1)).biUnion (relevant T r)
  refine ⟨max m (s.sup pos) + 1, by omega, fun n hn x hx => ?_⟩
  have hm : x ∈ s := Finset.mem_biUnion.mpr ⟨n,Finset.mem_range.mpr (by omega),hx⟩
  exact Nat.lt_succ_of_le ((Finset.le_sup (f := pos) hm).trans (le_max_right ..))

variable (U : Rep d offset flat)

/-- One branch of the paired test on its corresponding output rows. -/
def value (U : Rep d offset flat) (r : R) (b : Bool) (v : V) (n : ℕ) :=
  ∑ x ∈ (U.a (node b n r)).support, U.a (node b n r) x * spanLine offset b r (pad b v) x

private theorem value_zero (b : Bool) (v : V) (n k : ℕ) (hv : ∀ j < k, v j = 0)
    (hk : ∀ x ∈ relevant U r n, pos x < k) : value U r b v n = 0 := by
  refine Finset.sum_eq_zero fun x hx => ?_
  have hp := hk x (mem_relevant U r b n x hx)
  by_cases hm : x ∈ range (line offset b r)
  · obtain ⟨m,rfl⟩ := hm
    unfold line
    rw [spanLine_apply, pad_apply, hv (m - offset b) hp]
    simp
  rw [spanLine_other _ _ _ _ hm, mul_zero]

private theorem witness (hs : Separate U r) (n : ℕ) (v : V) (hv : ‖v‖ ≤ 1)
    (m : ℕ) (hm : ∀ j < m, v j = 0) (hn : m ≤ n)
    {ε : ℝ} (hd : ε < |value U r false v n - value U r true v n|) :
    ∃ k > m, Nonempty (Block U r ε m k) := by
  classical
  obtain ⟨k,hk,hk'⟩ := relevant_bound U r n
  obtain ⟨g,hg,hb,hr,hz⟩ := single_label ((relevant U r n).image label) r
  let F (j : ℕ) (t : R) := if j < k then v j * g t else 0
  have eq (b : Bool) : value U r b v n =
      ∑ x ∈ (U.a (node b n r)).support, U.a (node b n r) x * sample F x := by
    refine Finset.sum_congr rfl fun x hx => congrArg (_ * ·) ?_
    have hy := mem_relevant U r b n x hx
    have ht := hk' _ le_rfl x hy
    cases x with
    | roof u t =>
      exact spanLine_other _ _ _ _ (by rintro ⟨j,hj⟩; cases hj)
    | node c a t =>
      by_cases h : t = r
      · subst t
        have he : c = b := by
          by_contra hne
          have hcb : c = !b := by cases b <;> cases c <;> simp_all only [Bool.not_false,
            Bool.not_true, not_true_eq_false]
          subst c
          exact hs b n a hx
        subst c
        change a - offset b < k at ht
        simp [spanLine_apply, pad_apply, sample, F, ht, hr]
      · have h0 := hz t (Finset.mem_image_of_mem label hy) h
        have hx' : node (d := d) (δ := offset) c a t ∉ range (line offset b r) := by
          rintro ⟨j,hj⟩
          exact h (node.inj hj).2.2.symm
        simp [spanLine_other _ _ _ _ hx', sample, F, h0]
  refine ⟨k,hn.trans_lt hk,⟨n, hn, hk' n le_rfl, F, fun j => ?_, fun j t => ?_,
    fun j t hj => ?_, ?_⟩⟩
  · by_cases h : j < k
    · simpa [F, h, Pi.mul_def] using (continuous_const (y := v j)).mul hg
    · simpa [F, h] using (continuous_const : Continuous fun _ : R => (0 : ℝ))
  · by_cases h : j < k
    · have hv' := (v.norm_coe_le_norm j).trans hv
      rw [Real.norm_eq_abs] at hv'
      simpa [F, h, abs_mul] using mul_le_mul hv' (hb t) (abs_nonneg _) zero_le_one
    · simp [F, h]
  · constructor
    · exact le_of_not_gt fun h => hj (by simp [F, hm j h])
    · exact lt_of_not_ge fun h => hj (by simp [F, not_lt.mpr h])
  · rw [eq false, eq true] at hd
    exact hd

theorem agreement (hs : Separate U r) (ε : ℝ) (he : 0 < ε) :
    ∃ m : ℕ, ∀ (v : V), ‖v‖ ≤ 1 → (∀ j < m, v j = 0) →
      ∀ n, |value U r false v n - value U r true v n| ≤ ε := by
  by_contra! h
  apply no_blocks U r he
  intro m
  obtain ⟨k,hk,hk'⟩ := relevant_bound U r m
  obtain ⟨v,hv,hv',n,hn⟩ := h k
  have hmn : m ≤ n := by
    by_contra! hnm
    rw [value_zero r U false v n k hv' (hk' n hnm.le),
      value_zero r U true v n k hv' (hk' n hnm.le), sub_self, abs_zero] at hn
    exact absurd hn (not_lt_of_ge he.le)
  exact witness r U hs n v hv m (fun j hj => hv' j (hj.trans hk)) hmn hn

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_004

-- Source: TbeOp0449/Matching.lean
section _Consolidated_005

/-!
# A common label for the two matrices

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open Topology TopologicalSpace

namespace Sky

variable {d : Bool → R → R} {δ η : Bool → ℕ}

private structure Test where
  dom : Set Z
  act : dom → Z
  cont : Continuous act

private def Hits (q : Test) (x y : Z) : Prop :=
  ∃ u : q.dom, u.val = x ∧ q.act u = y

private def single (z : Z) : Test := ⟨univ, fun _ => z, continuous_const⟩

private theorem fromSheet {b : Bool} {s : Set (Sheet d b)}
    (f : s → Sky d δ) (hf : Continuous f) (c : Bool) (m : ℕ) :
    ∃ q : Test, ∀ (v : s) (t : R), f v = node c m t →
      Hits q v.val.val (atGraph d c t) := by
  let A := {v | f v ∈ range (sheet (d := d) δ c m)}
  let p : A → Z := fun v => v.val.val.val
  have hp : IsEmbedding p :=
    IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  let e := hp.toHomeomorph
  let g : A → range (sheet (d := d) δ c m) := fun v => ⟨f v.val, v.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  let h := (isEmbedding_sheet (d := d) (δ := δ) c m).toHomeomorph
  refine ⟨⟨range p, fun z => (h.symm (g (e.symm z))).val,
    continuous_subtypeVal.comp (h.symm.continuous.comp (hg.comp e.symm.continuous))⟩, ?_⟩
  intro v t hv
  let x : Sheet d c := ⟨atGraph d c t, mem_range_self _⟩
  let u : A := ⟨v, x, hv.symm⟩
  refine ⟨e u, rfl, ?_⟩
  have he : g u = h x := Subtype.ext hv
  change (h.symm (g (e.symm (e u)))).val = _
  rw [e.symm_apply_apply, he, h.symm_apply_apply]

private def Records (T : Rep d δ η) (Q : Set Test) : Prop :=
  ∀ b n r c m t, node c m t ∈ (T.a (node b n r)).support →
    ∃ q ∈ Q, Hits q (atGraph d b r) (atGraph d c t)

private def Covers (T : Rep d δ η) (A : Set (Sky d δ)) : Prop :=
  ∀ b n r u t, roof u t ∈ (T.a (node b n r)).support → roof u t ∈ A

private def Selected (T : Rep d δ η) : Prop :=
  ∀ b n, ∃ (s : ℕ → Set (Sheet d b)) (f : ∀ k, s k → Sky d δ),
    (∀ k, Continuous (f k)) ∧ ∀ p x, x ∈ (T.a (sheet η b n p)).support →
      ∃ (k : ℕ) (v : s k), v.val = p ∧ f k v = x

private theorem tests (T : Rep d δ η) (hT : Selected T) :
    ∃ (Q : Set Test) (A : Set (Sky d δ)),
      Q.Countable ∧ A.Countable ∧ Records T Q ∧ Covers T A := by
  choose s f hf hr using hT
  choose q hq using fun b n k c m => fromSheet (f b n k) (hf b n k) c m
  let Q := range fun z : Bool × ℕ × ℕ × Bool × ℕ =>
    q z.1 z.2.1 z.2.2.1 z.2.2.2.1 z.2.2.2.2
  let A := ⋃ b, ⋃ n, ⋃ k, {x ∈ range (f b n k) | ∃ u r, x = roof u r}
  refine ⟨Q, A, countable_range _, countable_iUnion fun b => countable_iUnion fun n =>
    countable_iUnion fun k => countable_roof _ (hf b n k), ?_, ?_⟩
  · intro b n r c m t ht
    let z : Sheet d b := ⟨atGraph d b r, mem_range_self _⟩
    obtain ⟨k, v, hv, h⟩ := hr b n z (node c m t) ht
    refine ⟨q b n k c m, ⟨(b, n, k, c, m), rfl⟩, ?_⟩
    have h' := hq b n k c m v t h
    rw [hv] at h'
    exact h'
  · intro b n r u t ht
    let z : Sheet d b := ⟨atGraph d b r, mem_range_self _⟩
    obtain ⟨k, v, _, h⟩ := hr b n z (roof u t) ht
    exact mem_iUnion.mpr ⟨b, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, ⟨v, h⟩, u, t, rfl⟩⟩⟩

private def exclude (S : Rep d η δ) (A : Set (Sky d δ)) : Set Test :=
  ⋃ x ∈ A, ⋃ y ∈ (↑(S.a x).support : Set (Sky d η)),
    range (fun b => single (atGraph d b (label y)))

private theorem countable_exclude (S : Rep d η δ) {A : Set (Sky d δ)}
    (hA : A.Countable) : (exclude S A).Countable :=
  hA.biUnion fun x _ => (S.a x).support.countable_toSet.biUnion fun _ _ => countable_range _

private def Avoid (d : Bool → R → R) (Q : Set Test) (r : R) : Prop :=
  ∀ q ∈ Q, ∀ b, ¬ Hits q (atGraph d b r) (atGraph d (!b) r)

private def Back (d : Bool → R → R) (Q : Set Test) (r : R) : Prop :=
  ∀ q ∈ Q, ∀ p ∈ Q, ∀ b c t,
    Hits q (atGraph d b r) (atGraph d c t) → Hits p (atGraph d c t) (atGraph d b r) →
    b = c ∧ r = t

private theorem feedback_of_tests {T : Rep d δ η} {S : Rep d η δ}
    {Q : Set Test} {A : Set (Sky d δ)} {r : R} (ht : Records T Q) (hs : Records S Q)
    (hc : Covers T A) (he : exclude S A ⊆ Q) (ha : Avoid d Q r) (hb : Back d Q r) :
    Feedback T S r := by
  intro b n x hx m hm
  cases x with
  | node c k t =>
    obtain ⟨q, hq, hi⟩ := ht b n r c k t hx
    obtain ⟨p, hp, hj⟩ := hs c k t b m r hm
    obtain ⟨rfl, rfl⟩ := hb q hq p hp b c t hi hj
    exact ⟨k, rfl⟩
  | roof u t =>
    have hmem : single (atGraph d (!b) r) ∈ exclude S A :=
      mem_iUnion₂.mpr ⟨roof u t, hc b n r u t hx, mem_iUnion₂.mpr
        ⟨node b m r, hm, !b, rfl⟩⟩
    exact (ha _ (he hmem) b ⟨⟨atGraph d b r, mem_univ _⟩, rfl, rfl⟩).elim

private theorem selected (T : Rep d δ η) : Selected T :=
  fun b n => selections T.T T.a T.ha (sheet η b n) (continuous_sheet _ _)

/-- A rigid pair of graphs ensures that at some label there is no crossing and
every two-step return in the support relation stays on that branch and label. -/
theorem matching : ∃ d : Bool → R → R, ∀ (δ η : Bool → ℕ) (T : Rep d δ η) (S : Rep d η δ),
    ∃ r, Separate T r ∧ Feedback T S r ∧ Feedback S T r := by
  obtain ⟨d, hd⟩ := rigid
  refine ⟨d, fun δ η T S => ?_⟩
  obtain ⟨P, A, hp, ha, ht, hc⟩ := tests T (selected T)
  obtain ⟨Q, B, hq, hb, hs, hd'⟩ := tests S (selected S)
  let U := (P ∪ Q) ∪ (exclude S A ∪ exclude T B)
  have hu : U.Countable := (hp.union hq).union
    ((countable_exclude S ha).union (countable_exclude T hb))
  let := hu.to_subtype
  obtain ⟨r, _, hcross, hback⟩ :=
    hd U (fun i => i.val.dom) (fun i => i.val.act) (fun i => i.val.cont)
  have hav : Avoid d U r := by
    rintro q hq' b ⟨x, hx, he⟩
    exact hcross ⟨q, hq'⟩ b x hx he
  have hre : Back d U r := by
    rintro q hq' p hp' b c t ⟨x, hx, he⟩ ⟨y, hy, hf⟩
    exact hback ⟨q, hq'⟩ ⟨p, hp'⟩ b c x y t hx hy (he.trans hy.symm) (hf.trans hx.symm)
  have ht' : Records T U := by
    intro b n r c m t h
    obtain ⟨q, hq', hhit⟩ := ht b n r c m t h
    exact ⟨q, Or.inl (Or.inl hq'), hhit⟩
  have hs' : Records S U := by
    intro b n r c m t h
    obtain ⟨q, hq', hhit⟩ := hs b n r c m t h
    exact ⟨q, Or.inl (Or.inr hq'), hhit⟩
  refine ⟨r, ?_, feedback_of_tests ht' hs' hc (fun _ h => Or.inr (Or.inl h)) hav hre,
    feedback_of_tests hs' ht' hd' (fun _ h => Or.inr (Or.inr h)) hav hre⟩
  intro b n m h
  obtain ⟨q, hq', hhit⟩ := ht' b n r (!b) m r h
  exact hav q hq' b hhit

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_005

-- Source: TbeOp0449.lean
section _Consolidated_006

/-!
# Mutual linear embeddings need not imply linear equivalence

A counterexample to the general case of Tkachuk, volume 4, Problem 4.4.6.
The shift and the two asymptotically coupled families are inspired by
P. Koszmider, *A C(K) Banach space which does not have the Schroeder–Bernstein
property*, Studia Mathematica 212 (2012), arXiv:1106.2917. We use the finite
supports available for the pointwise topology, with two rigid graphs over an
interval. The argument makes no metrizability or compactness assertion.

Restricting the alleged isomorphism to each branch at a suitable label gives
two invertible matrices on bounded sequences. The first input branch has an
extra sheet. Padding by zero there leaves an injective operator missing one
dimension of its range. On the other hand the two resulting operators differ
by a compact operator, contrary to the Fredholm alternative.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449


open Sky TbeOp3216 TkachukCpVol4 TopologyByExample.CpLinear

private theorem obstruction {d : Bool → R → R} (T : Rep d offset flat) (S : Rep d flat offset)
    (ht : ∀ f, T.T (S.T f) = f) (hs : ∀ f, S.T (T.T f) = f) (r : R)
    (hsep : Separate T r) (h₁ : Feedback T S r) (h₂ : Feedback S T r) : False := by
  choose P hp using fun b => matrix T b r
  choose Q hq using fun b => matrix S b r
  have hbij (b) : Bijective (P b) :=
    ⟨(matrix_inverse S T hs b r h₂ _ _ (hq b) (hp b)).injective,
      (matrix_inverse T S ht b r h₁ _ _ (hp b) (hq b)).surjective⟩
  let A (b) := (P b).comp (pad b)
  have he (b v n) : A b v n = value T r b v n := hp b (pad b v) n
  apply operator_obstruction (A false) (A true)
  · exact (hbij false).1.comp (injective_pad false)
  · intro h
    refine missed fun v => ?_
    obtain ⟨w,hw⟩ := h (P false v)
    exact ⟨w, (hbij false).1 hw⟩
  · exact (hbij true).comp ⟨injective_pad true, onto⟩
  · intro ε hε
    simpa only [he] using agreement r T hsep ε hε

/-- The general Tychonoff case of the mutual linear embedding problem has a negative answer. -/
theorem not_mutualLEmbeddingImpliesLEquiv : ¬ MutualLEmbeddingImpliesLEquiv := by
  intro h
  obtain ⟨d, hd⟩ := matching
  have hx : HasLEmbedding (Sky d offset) (Sky d flat) :=
    embedding offset flat (fun b => if b then 1 else 0) 1 (by intro b; cases b <;> rfl)
  have hy : HasLEmbedding (Sky d flat) (Sky d offset) :=
    embedding flat offset offset 0 (by intro b; rfl)
  obtain ⟨e,hl⟩ := h _ _ inferInstance inferInstance hx hy
  have hl' : IsLinearCp e.symm := IsLinearCp.symm (e := e.toEquiv) hl
  obtain ⟨a,ha⟩ := has_rows e e.continuous hl
  obtain ⟨c,hc⟩ := has_rows e.symm e.symm.continuous hl'
  let T : Rep d offset flat := ⟨e,a,ha⟩
  let S : Rep d flat offset := ⟨e.symm,c,hc⟩
  obtain ⟨r,hsep,h₁,h₂⟩ := hd offset flat T S
  exact obstruction T S e.apply_symm_apply e.symm_apply_apply r hsep h₁ h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_006
