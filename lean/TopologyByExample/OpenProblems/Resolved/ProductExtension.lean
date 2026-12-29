/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic

/-!
# Extending unbounded functions on countable products

Choose two marked points in each factor. For each point of the product, varying
each coordinate independently between its actual value and the two marks gives
a compact set. We use the maximum absolute value of a function on this set and
the corresponding maxima when only the first few coordinates may retain their
actual values. Three bounded functions detect large maxima by oscillating on
tails. Their continuous extensions provide a continuous bound on the full product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.ProductExtension

section Stabilization

variable {Y : Type} [TopologicalSpace Y]

private theorem near_infty (F : C(Y × OnePoint ℕ, ℝ)) (x : Y) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, |F (y, (n : ℕ)) - F (x, ∞)| < ε := by
  have hnat : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 ∞) :=
    (OnePoint.continuous_iff_from_nat id).mp continuous_id
  have ht : Tendsto (fun p : Y × ℕ ↦ (p.1, (p.2 : OnePoint ℕ)))
      (𝓝 x ×ˢ atTop) (𝓝 (x, ∞)) :=
    tendsto_fst.prodMk_nhds (hnat.comp tendsto_snd)
  have h := (F.continuous.continuousAt.tendsto.comp ht).eventually
    (Metric.ball_mem_nhds _ hε)
  obtain ⟨U, hu, V, hv, hh⟩ := mem_prod_iff.mp h
  obtain ⟨N, hn⟩ := mem_atTop_sets.mp hv
  refine ⟨N, ?_⟩
  filter_upwards [hu] with y hy
  intro n hN
  exact Real.dist_eq _ _ ▸ (show dist (F (y, (n : ℕ))) (F (x, ∞)) < ε from
    hh (show (y, n) ∈ U ×ˢ V from ⟨hy, hn _ hN⟩))

private theorem stabilize (u : ℕ → C(Y, ℝ))
    (h : ∀ x, ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, u (n + 1) y = u n y) :
    ∃ g : C(Y, ℝ), ∀ y, ∀ᶠ n in atTop, g y = u n y := by
  have eq (y : Y) (N : ℕ) (hy : ∀ n ≥ N, u (n + 1) y = u n y) :
      ∀ n ≥ N, u N y = u n y := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ih.trans (hy n hn).symm
  have pt (y : Y) : ∃ r : ℝ, ∀ᶠ n in atTop, r = u n y := by
    obtain ⟨N, hn⟩ := h y
    exact ⟨u N y, eventually_atTop.mpr ⟨N, eq y N hn.self_of_nhds⟩⟩
  choose g hg using pt
  refine ⟨⟨g, continuous_iff_continuousAt.mpr ?_⟩, hg⟩
  intro x
  obtain ⟨N, hn⟩ := h x
  refine (u N).continuous.continuousAt.congr ?_
  filter_upwards [hn] with y hy
  obtain ⟨n, he, hn⟩ := ((hg y).and (eventually_ge_atTop N)).exists
  exact (eq y N hy n hn).trans he.symm

private theorem envelope (u : ℕ → C(Y, ℝ))
    (h : ∀ x, ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, u n y ≤ 0) :
    ∃ g : C(Y, ℝ), ∀ y, 0 ≤ g y ∧ (∀ n, u n y ≤ g y) ∧
      ∀ r : ℝ, 0 ≤ r → (∀ n, u n y ≤ r) → g y ≤ r := by
  let v : ℕ → C(Y, ℝ) := Nat.rec 0 (fun n w ↦ w ⊔ u n)
  have vs (n) (y) : v (n + 1) y = max (v n y) (u n y) := rfl
  have vp (n) (y) : 0 ≤ v n y := by
    induction n with
    | zero => exact le_rfl
    | succ n ih => exact ih.trans (le_max_left _ _)
  obtain ⟨g, hg⟩ := stabilize v fun x ↦ by
    obtain ⟨N, hn⟩ := h x
    refine ⟨N, ?_⟩
    filter_upwards [hn] with y hy
    exact fun n hN ↦ (vs n y).trans (max_eq_left ((hy n hN).trans (vp n y)))
  refine ⟨g, fun y ↦ ?_⟩
  obtain ⟨k, hk⟩ := (hg y).exists
  refine ⟨hk.symm ▸ vp k y, fun n ↦ ?_, fun r hr hu ↦ ?_⟩
  · have hm : Monotone fun j ↦ v j y := monotone_nat_of_le_succ fun _ ↦ le_max_left _ _
    obtain ⟨j, hj, hnj⟩ := ((hg y).and (eventually_gt_atTop n)).exists
    exact (le_max_right (v n y) (u n y)).trans ((hm hnj).trans_eq hj.symm)
  · rw [hk]
    clear hk
    induction k with
    | zero => exact hr
    | succ n ih => exact max_le ih (hu n)

end Stabilization

private def keep (i : ℕ) : OnePoint ℕ → Bool :=
  fun k ↦ k.elim true (fun n ↦ decide (i < n))

private theorem continuous_keep (i : ℕ) : Continuous (keep i) := by
  apply (OnePoint.continuous_iff_from_nat _).mpr
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [keep, hn]

private abbrev Keys := ℕ → Bool × Bool

variable {X : ℕ → Type} [∀ i, TopologicalSpace (X i)] {A : ∀ i, Set (X i)}

private structure Marks (A : ∀ i, Set (X i)) where
  z : Bool → ∀ i, X i
  mem : ∀ c i, z c i ∈ A i
  bit : ∀ i, C(X i, ℝ)
  bit_zero : ∀ i, bit i (z false i) = 0
  bit_one : ∀ i, bit i (z true i) = 1
  bounds : ∀ i x, bit i x ∈ Icc (0 : ℝ) 1

private abbrev Box (A : ∀ i, Set (X i)) := ↥(Set.pi univ A)

namespace Marks

variable (d : Marks A)

private def mask (x : ∀ i, X i) (p : Keys) : ∀ i, X i :=
  fun i ↦ if (p i).1 then x i else d.z (p i).2 i

private theorem mask_cont : Continuous (fun z : (∀ i, X i) × Keys ↦ d.mask z.1 z.2) := by
  refine continuous_pi fun i ↦ continuous_iff_continuousAt.mpr fun z ↦ ?_
  have hc : Continuous (fun y : (∀ i, X i) × Keys ↦
      if (z.2 i).1 then y.1 i else d.z (z.2 i).2 i) := by
    split <;> fun_prop
  apply hc.continuousAt.congr
  have h := ((continuous_apply i).comp
    (continuous_snd (X := (∀ i, X i)) (Y := Keys))).continuousAt (x := z)
  filter_upwards [h (isOpen_discrete {z.2 i} |>.mem_nhds (mem_singleton _))] with y hy
  change y.2 i = z.2 i at hy
  simp [mask, hy]

private def subMask (x : Box A) (p : Keys) : Box A :=
  ⟨d.mask x p, fun i _ ↦ by
    simp only [mask]
    split
    · exact x.property i trivial
    · exact d.mem _ _⟩

private theorem subMask_cont :
    Continuous (fun z : Box A × Keys ↦ d.subMask z.1 z.2) :=
  (d.mask_cont.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
    continuous_snd)).subtype_mk _

private def stop (x : Box A) (k : OnePoint ℕ) (c : Bool) : Box A :=
  ⟨fun i ↦ if keep i k then x.val i else d.z c i, fun i _ ↦ by
    dsimp only
    split
    · exact x.property i trivial
    · exact d.mem _ _⟩

private def fill (c : Bool) (x : ∀ i, X i) (k : OnePoint ℕ) : ∀ i, X i :=
  fun i ↦ if keep i k then x i else d.z c i

private theorem fill_cont (c : Bool) :
    Continuous (fun z : (∀ i, X i) × OnePoint ℕ ↦ d.fill c z.1 z.2) := by
  refine continuous_pi fun i ↦ continuous_iff_continuousAt.mpr fun z ↦ ?_
  have hc : Continuous (fun y : (∀ i, X i) × OnePoint ℕ ↦
      if keep i z.2 then y.1 i else d.z c i) := by
    split <;> fun_prop
  apply hc.continuousAt.congr
  have h := ((continuous_keep i).comp (continuous_snd (X := (∀ i, X i)))).continuousAt (x := z)
  filter_upwards [h (isOpen_discrete {keep i z.2} |>.mem_nhds (mem_singleton _))] with y hy
  change keep i y.2 = keep i z.2 at hy
  simp [fill, hy]

private theorem stop_cont (c : Bool) :
    Continuous (fun z : Box A × OnePoint ℕ ↦ d.stop z.1 z.2 c) :=
  ((d.fill_cont c).comp ((continuous_subtypeVal.comp continuous_fst).prodMk
    continuous_snd)).subtype_mk _

private theorem stop_at (x : Box A) (k : ℕ) (c : Bool) (i : ℕ) :
    (d.stop x k c).val i = if i < k then x.val i else d.z c i := by
  simp [stop, keep]

variable (f : C(Box A, ℝ))

private def panel : C(Box A, C(Keys, ℝ)) :=
  (⟨fun z : Box A × Keys ↦ f (d.subMask z.1 z.2),
    f.continuous.comp d.subMask_cont⟩ : C(Box A × Keys, ℝ)).curry

private def size : C(Box A, ℝ) :=
  ⟨fun x ↦ ‖d.panel f x‖, (d.panel f).continuous.norm⟩

private theorem size_ge (x : Box A) : |f x| ≤ d.size f x := by
  let p : Keys := fun _ ↦ (true, true)
  exact (d.panel f x).norm_coe_le_norm p

private def step : C(Box A × OnePoint ℕ, ℝ) :=
  ⟨fun z ↦ d.size f (d.stop z.1 z.2 false), (d.size f).continuous.comp (d.stop_cont _)⟩

private theorem size_le_of_tail (x y : Box A) (k : ℕ)
    (hp : ∀ i < k, x.val i = y.val i) (ht : ∀ i ≥ k, ∃ c, x.val i = d.z c i) :
    d.size f x ≤ d.size f y := by
  choose! c hc using ht
  apply (ContinuousMap.norm_le_of_nonempty _).mpr
  intro p
  let q : Keys := fun i ↦ if i < k then p i else
    (false, if (p i).1 then c i else (p i).2)
  have eq : d.subMask x p = d.subMask y q := by
    refine Subtype.ext (funext fun i ↦ ?_)
    by_cases hi : i < k
    · simp [subMask, mask, q, hp i hi, hi]
    · cases hb : (p i).1 <;> simp [subMask, mask, q, hi, hb, hc i (not_lt.mp hi)]
  change ‖f (d.subMask x p)‖ ≤ _
  rw [eq]
  exact (d.panel f _).norm_coe_le_norm q

private theorem size_cut (x y : Box A) (k : ℕ)
    (hp : ∀ i < k, y.val i = x.val i) (ht : ∀ i ≥ k, ∃ c, y.val i = d.z c i) :
    d.size f y = d.step f (x, k) := by
  have hp' (i : ℕ) (hi : i < k) : y.val i = (d.stop x k false).val i := by
    rw [d.stop_at, ite_eq_left hi, hp i hi]
  refine le_antisymm (d.size_le_of_tail f _ _ k hp' ht)
    (d.size_le_of_tail f _ _ k (fun i h ↦ (hp' i h).symm) ?_)
  exact fun i h ↦ ⟨false, by rw [d.stop_at, ite_eq_right h.not_gt]⟩

private theorem size_stop (x : Box A) (k : ℕ) (c : Bool) :
    d.size f (d.stop x k c) = d.step f (x, k) :=
  d.size_cut f x _ k (fun i h ↦ by rw [d.stop_at, ite_eq_left h])
    (fun i h ↦ ⟨c, by rw [d.stop_at, ite_eq_right h.not_gt]⟩)

private theorem step_stop (x : Box A) (k n : ℕ) (c : Bool) :
    d.step f (d.stop x k c, n) = d.step f (x, (min n k : ℕ)) := by
  refine d.size_cut f x (d.stop (d.stop x k c) n false) (min n k) ?_ ?_
  · intro i h
    rw [d.stop_at, ite_eq_left (lt_min_iff.mp h).1, d.stop_at, ite_eq_left (lt_min_iff.mp h).2]
  intro i h
  rw [d.stop_at]
  split
  · exact ⟨c, by rw [d.stop_at, ite_eq_right (by omega)]⟩
  · exact ⟨false, rfl⟩

/-- Read a marked bit near the index given by the size. -/
private theorem delay :
    ∃ g : C(Box A, ℝ), (∀ y, |g y| ≤ 1) ∧
      ∀ x (k : ℕ), (k : ℝ) + 1 ≤ d.step f (x, k) →
        1 ≤ g (d.stop x k true) - g (d.stop x k false) := by
  let u (n : ℕ) : C(Box A, ℝ) :=
    ⟨fun y ↦ d.bit n (y.val n) - max 0 (d.size f y - n - 1) - max 0 (n - d.size f y),
      by
        have : Continuous (fun y : Box A ↦ y.val n) :=
          (continuous_apply n).comp continuous_subtypeVal
        have hb : Continuous (fun y : Box A ↦ d.bit n (y.val n)) := (d.bit n).continuous.comp this
        fun_prop⟩
  obtain ⟨g, hg⟩ := envelope u fun x ↦ by
    obtain ⟨N, hn⟩ := exists_nat_gt (d.size f x + 1)
    refine ⟨N, ?_⟩
    filter_upwards [(d.size f).continuous.continuousAt
      (gt_mem_nhds (show d.size f x < N - 1 by linarith))] with y hy
    intro n h
    change d.size f y < N - 1 at hy
    simp only [u, ContinuousMap.coe_mk]
    linarith [(d.bounds n (y.val n)).2, (Nat.cast_le (α := ℝ)).mpr h,
      le_max_left 0 (d.size f y - n - 1), le_max_right 0 (n - d.size f y)]
  refine ⟨g, fun y ↦ ?_, fun x k hk ↦ ?_⟩
  · rw [abs_of_nonneg (hg y).1]
    refine (hg y).2.2 _ zero_le_one fun n ↦ ?_
    simp only [u, ContinuousMap.coe_mk]
    exact (sub_le_self _ (le_max_left _ _)).trans
      ((sub_le_self _ (le_max_left _ _)).trans (d.bounds _ _).2)
  have h0 : g (d.stop x k false) ≤ 0 := by
    apply (hg _).2.2 _ le_rfl
    intro n
    simp only [u, ContinuousMap.coe_mk, d.size_stop, d.stop_at]
    rcases lt_or_ge n k with h | h
    · rw [ite_eq_left h]
      have hn : (n : ℝ) + 1 ≤ k := by exact_mod_cast h
      linarith [(d.bounds n (x.val n)).2, le_max_right 0 (d.step f (x, k) - n - 1),
        le_max_left 0 (n - d.step f (x, k))]
    rw [ite_eq_right h.not_gt, d.bit_zero]
    linarith [le_max_left 0 (d.step f (x, k) - n - 1), le_max_left 0 (n - d.step f (x, k))]
  let n := ⌊d.step f (x, k)⌋₊
  have hk' : (k : ℝ) ≤ d.step f (x, k) := by linarith
  have hnk : k ≤ n := Nat.le_floor hk'
  have h1 := (hg (d.stop x k true)).2.1 n
  have hn : (n : ℝ) ≤ d.step f (x, k) := Nat.floor_le ((Nat.cast_nonneg k).trans hk')
  have hn' : d.step f (x, k) < n + 1 := Nat.lt_floor_add_one _
  simp only [u, ContinuousMap.coe_mk, d.size_stop, d.stop_at, ite_eq_right hnk.not_gt,
    d.bit_one, max_eq_left (show d.step f (x, k) - n - 1 ≤ 0 by linarith),
    max_eq_left (sub_nonpos.mpr hn)] at h1
  linarith

/-- A register that reads the bit following a jump and retains its value
whenever the increment does not exceed half a unit. -/
private theorem jump :
    ∃ g : C(Box A, ℝ), (∀ y, |g y| ≤ 1) ∧
      ∀ x (n : ℕ), d.step f (x, n) + 1 ≤ d.step f (x, (n + 1 : ℕ)) →
        1 ≤ g (d.stop x (n + 1 : ℕ) true) - g (d.stop x (n + 1 : ℕ) false) := by
  let t (n : ℕ) : C(Box A, ℝ) :=
    ⟨fun y ↦ 2 * (d.step f (y, (n + 1 : ℕ)) - d.step f (y, n)) - 1, by fun_prop⟩
  let update (n : ℕ) (v : C(Box A, ℝ)) : C(Box A, ℝ) :=
    ⟨fun y ↦ max (min (d.bit (n + 1) (y.val (n + 1))) (t n y)) (min (v y) (1 - t n y)),
      by
        have : Continuous (fun y : Box A ↦ y.val (n + 1)) :=
          (continuous_apply _).comp continuous_subtypeVal
        have hb : Continuous (fun y : Box A ↦ d.bit (n + 1) (y.val (n + 1))) :=
          (d.bit _).continuous.comp this
        fun_prop⟩
  let u : ℕ → C(Box A, ℝ) := Nat.rec 0 update
  have ub (y) (n) : u n y ∈ Icc (0 : ℝ) 1 := by
    induction n with
    | zero => exact ⟨le_rfl, zero_le_one⟩
    | succ n ih =>
      have hb := d.bounds (n + 1) (y.val (n + 1))
      change max _ (min (u n y) _) ∈ Icc _ _
      refine ⟨?_, max_le ((min_le_left _ _).trans hb.2) ((min_le_left _ _).trans ih.2)⟩
      rcases le_total 0 (t n y) with h | h
      · exact le_max_of_le_left (le_min hb.1 h)
      exact le_max_of_le_right (le_min ih.1 (by linarith))
  have idle (y n) (h : t n y ≤ 0) : u (n + 1) y = u n y := by
    change max (min _ (t n y)) (min (u n y) (1 - t n y)) = _
    rw [min_eq_left (show u n y ≤ 1 - t n y by linarith [(ub y n).2])]
    exact max_eq_right ((min_le_right _ _).trans (h.trans (ub y n).1))
  obtain ⟨g, hg⟩ := stabilize u fun x ↦ by
    obtain ⟨N, hn⟩ := near_infty (d.step f) x (show (0 : ℝ) < 1 / 4 by norm_num)
    refine ⟨N, ?_⟩
    filter_upwards [hn] with y hy
    intro n h
    apply idle
    simp only [t, ContinuousMap.coe_mk]
    linarith [(abs_lt.mp (hy n h)).1, (abs_lt.mp (hy (n + 1) (by omega))).2]
  refine ⟨g, fun y ↦ ?_, fun x n hn ↦ ?_⟩
  · obtain ⟨n, he⟩ := (hg y).exists
    rw [he, abs_of_nonneg (ub y n).1]
    exact (ub y n).2
  have read (c : Bool) : g (d.stop x (n + 1 : ℕ) c) = d.bit (n + 1) (d.z c (n + 1)) := by
    let y := d.stop x (n + 1 : ℕ) c
    have ht : 1 ≤ t n y := by
      simp only [t, y, ContinuousMap.coe_mk, d.step_stop, min_self,
        min_eq_left (Nat.le_succ n)]
      linarith
    obtain ⟨m, he, hm⟩ := ((hg y).and (eventually_gt_atTop n)).exists
    rw [show g (d.stop x (n + 1 : ℕ) c) = u m y from he]
    clear he
    induction m, hm using Nat.le_induction with
    | base =>
      change max (min (d.bit _ (y.val (n + 1))) (t n y)) (min _ (1 - t n y)) = _
      rw [min_eq_left ((d.bounds _ _).2.trans ht), max_eq_left
        ((min_le_right _ _).trans ((sub_nonpos.mpr ht).trans (d.bounds _ _).1))]
      simp [y, d.stop_at]
    | succ m hm ih =>
      rw [idle _ _ ?_, ih]
      simp only [t, y, ContinuousMap.coe_mk, d.step_stop,
        min_eq_right (show n + 1 ≤ m from hm), min_eq_right (show n + 1 ≤ m + 1 by omega)]
      norm_num
  rw [read, read, d.bit_zero, d.bit_one, sub_zero]

private theorem cross (x : Box A) (k : ℕ) (r : ℝ)
    (hs : d.step f (x, k) < r) (hl : r < d.size f x)
    (hj : ∀ n : ℕ, k ≤ n → d.step f (x, (n + 1 : ℕ)) < d.step f (x, n) + 1) :
    ∃ n : ℕ, k ≤ n ∧ d.step f (x, n) ∈ Icc r (r + 1) := by
  obtain ⟨N, hn⟩ := near_infty (d.step f) x (sub_pos.mpr hl)
  have hv := (abs_lt.mp (hn.self_of_nhds (max N k) (le_max_left N k))).1
  have hh : r ≤ d.step f (x, (max N k : ℕ)) := by
    rw [show d.step f (x, ∞) = d.size f x from rfl] at hv
    linarith
  have hm := le_max_right N k
  generalize max N k = m at hh hm
  induction m, hm using Nat.le_induction with
  | base => exact (hs.not_ge hh).elim
  | succ m h ih =>
    rcases lt_or_ge (d.step f (x, m)) r with hr | hr
    · exact ⟨m + 1, by omega, hh, (hj m h).le.trans (by linarith)⟩
    exact ih hr

/-- Trapezoidal pulses detect a sequence of small increments. -/
private theorem wave :
    ∃ g : C(Box A, ℝ), (∀ y, |g y| ≤ 1) ∧
      ∀ x (k : ℕ), (k : ℝ) + 20 < d.size f x → d.step f (x, k) < k + 1 →
        (∀ n : ℕ, k ≤ n → d.step f (x, (n + 1 : ℕ)) < d.step f (x, n) + 1) →
          ∃ n m : ℕ, k ≤ n ∧ k ≤ m ∧
            1 ≤ g (d.stop x n false) - g (d.stop x m false) := by
  let u (n : ℕ) : C(Box A, ℝ) :=
    ⟨fun y ↦ 1 - max 0 (d.size f y - 8 * n - 1) - max 0 (8 * n - d.size f y), by fun_prop⟩
  obtain ⟨g, hg⟩ := envelope u fun x ↦ by
    obtain ⟨N, hn⟩ := exists_nat_gt (d.size f x + 1)
    refine ⟨N, ?_⟩
    filter_upwards [(d.size f).continuous.continuousAt
      (gt_mem_nhds (show d.size f x < N - 1 by linarith))] with y hy
    intro n h
    change d.size f y < N - 1 at hy
    simp only [u, ContinuousMap.coe_mk]
    linarith [(Nat.cast_le (α := ℝ)).mpr h, Nat.cast_nonneg (α := ℝ) n,
      le_max_left 0 (d.size f y - 8 * n - 1), le_max_right 0 (8 * n - d.size f y)]
  refine ⟨g, fun y ↦ ?_, fun x k hx hk hj ↦ ?_⟩
  · rw [abs_of_nonneg (hg y).1]
    refine (hg y).2.2 _ zero_le_one fun n ↦ ?_
    simp only [u, ContinuousMap.coe_mk]
    linarith [le_max_left 0 (d.size f y - 8 * n - 1), le_max_left 0 (8 * n - d.size f y)]
  let j := k / 8 + 2
  have hjl : (k : ℝ) + 1 ≤ 8 * j := by exact_mod_cast (show k + 1 ≤ 8 * j by omega)
  have hju : (8 : ℝ) * j ≤ k + 16 := by exact_mod_cast (show 8 * j ≤ k + 16 by omega)
  obtain ⟨n, hn, hn₁, hn₂⟩ := d.cross f x k (8 * j) (by linarith) (by linarith) hj
  obtain ⟨m, hm, hm₁, hm₂⟩ := d.cross f x k (8 * j + 2) (by linarith) (by linarith) hj
  have hn' := (hg (d.stop x n false)).2.1 j
  simp only [u, ContinuousMap.coe_mk, d.size_stop,
    max_eq_left (show d.step f (x, n) - 8 * j - 1 ≤ 0 by linarith),
    max_eq_left (sub_nonpos.mpr hn₁)] at hn'
  have hm' : g (d.stop x m false) ≤ 0 := by
    apply (hg _).2.2 _ le_rfl
    intro i
    simp only [u, ContinuousMap.coe_mk, d.size_stop]
    rcases le_or_gt i j with h | h
    · linarith [(Nat.cast_le (α := ℝ)).mpr h, le_max_right 0 (d.step f (x, m) - 8 * i - 1),
        le_max_left 0 (8 * i - d.step f (x, m))]
    have hi : (j : ℝ) + 1 ≤ i := by exact_mod_cast h
    linarith [le_max_left 0 (d.step f (x, m) - 8 * i - 1),
      le_max_right 0 (8 * i - d.step f (x, m))]
  exact ⟨n, m, hn, hm, by linarith⟩

private theorem control (he : IsCStarEmbedded (Set.pi univ A))
    (g : C(Box A, ℝ)) (hg : ∀ x, |g x| ≤ 1) :
    ∃ B : C((∀ i, X i), ℝ), (∀ y, 0 ≤ B y) ∧
      ∀ x (k n m : ℕ) (c e : Bool), k ≤ n → k ≤ m →
        1 ≤ g (d.stop x n c) - g (d.stop x m e) → (k : ℝ) ≤ B x.val := by
  obtain ⟨G, hG⟩ := he g ⟨1, hg⟩
  let w (c : Bool) : C((∀ i, X i) × OnePoint ℕ, ℝ) :=
    ⟨fun z ↦ |G (d.fill c z.1 z.2) - G z.1|,
      ((G.continuous.comp (d.fill_cont c)).sub (G.continuous.comp continuous_fst)).abs⟩
  let v := w true ⊔ w false
  let u (n : ℕ) : C((∀ i, X i), ℝ) :=
    ⟨fun y ↦ (4 * v (y, n) - 1) * n, by fun_prop⟩
  obtain ⟨B, hB⟩ := envelope u fun x ↦ by
    obtain ⟨N, hn⟩ := near_infty v x (show (0 : ℝ) < 1 / 4 by norm_num)
    have heq : v (x, ∞) = 0 := by
      change max |G x - G x| |G x - G x| = 0
      simp
    refine ⟨N, ?_⟩
    filter_upwards [hn] with y hy
    intro n h
    have hv := (abs_lt.mp (hy n h)).2
    rw [heq] at hv
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (Nat.cast_nonneg n)
  refine ⟨B, fun y ↦ (hB y).1, fun x k n m c e hkn hkm h ↦ ?_⟩
  have bound (j : ℕ) (b : Bool) :
      |g (d.stop x j b) - G x.val| ≤ v (x.val, j) := by
    rw [← hG]
    change w b (x.val, j) ≤ max _ _
    cases b
    · exact le_max_right _ _
    · exact le_max_left _ _
  have high (j : ℕ) (hkj : k ≤ j) (hl : 1 / 2 ≤ v (x.val, j)) : (k : ℝ) ≤ B x.val := by
    apply le_trans _ ((hB x.val).2.1 j)
    exact (Nat.cast_le.mpr hkj).trans
      (le_mul_of_one_le_left (Nat.cast_nonneg j) (show 1 ≤ 4 * v (x.val, j) - 1 by linarith))
  rcases le_or_gt (1 / 2) (v (x.val, n)) with hn | hn
  · exact high n hkn hn
  exact high m hkm (by linarith [(abs_le.mp (bound n c)).2, (abs_le.mp (bound m e)).1])

include d in
private theorem majorant (he : IsCStarEmbedded (Set.pi univ A)) :
    ∃ B : C((∀ i, X i), ℝ), (∀ y, 0 ≤ B y) ∧ ∀ x, |f x| ≤ B x.val := by
  obtain ⟨g₁, h₁, hd⟩ := d.delay f
  obtain ⟨g₂, h₂, hj⟩ := d.jump f
  obtain ⟨g₃, h₃, hw⟩ := d.wave f
  obtain ⟨B₁, b₁, c₁⟩ := d.control he _ h₁
  obtain ⟨B₂, b₂, c₂⟩ := d.control he _ h₂
  obtain ⟨B₃, b₃, c₃⟩ := d.control he _ h₃
  let B : C((∀ i, X i), ℝ) := ⟨fun y ↦ B₁ y + B₂ y + B₃ y, by fun_prop⟩
  have hb (y) : 0 ≤ B y := add_nonneg (add_nonneg (b₁ y) (b₂ y)) (b₃ y)
  refine ⟨⟨fun y ↦ B y + 21, by fun_prop⟩, fun y ↦ add_nonneg (hb y) (by norm_num), fun x ↦ ?_⟩
  apply le_trans (d.size_ge f x)
  change d.size f x ≤ B x.val + 21
  by_contra! h
  let k := ⌊B x.val⌋₊ + 1
  have hkb : B x.val < k := by simpa [k] using Nat.lt_floor_add_one (B x.val)
  have hkp : (k : ℝ) + 20 < d.size f x := by
    simp only [k, Nat.cast_add, Nat.cast_one]
    linarith [Nat.floor_le (hb x.val)]
  simp only [B, ContinuousMap.coe_mk] at hkb
  rcases le_or_gt ((k : ℝ) + 1) (d.step f (x, k)) with hkd | hkd
  · linarith [c₁ x k k k true false le_rfl le_rfl (hd x k hkd), b₂ x.val, b₃ x.val]
  by_cases hkj : ∃ n : ℕ, k ≤ n ∧ d.step f (x, n) + 1 ≤ d.step f (x, (n + 1 : ℕ))
  · obtain ⟨n, hn, hnj⟩ := hkj
    have hn' : k ≤ n + 1 := by omega
    linarith [c₂ x k (n + 1) (n + 1) true false hn' hn' (hj x n hnj), b₁ x.val, b₃ x.val]
  push Not at hkj
  obtain ⟨n, m, hn, hm, hnm⟩ := hw x k hkp hkd hkj
  linarith [c₃ x k n m false false hn hm hnm, b₁ x.val, b₂ x.val]

end Marks

private theorem choose_marks (h : ∀ i, T35Space (X i) ∧ (A i).Nontrivial) :
    Nonempty (Marks A) := by
  have aux (i : ℕ) : ∃ (p q : X i) (b : C(X i, ℝ)), p ∈ A i ∧ q ∈ A i ∧
      b p = 0 ∧ b q = 1 ∧ ∀ y, b y ∈ Icc (0 : ℝ) 1 := by
    have := (h i).1
    obtain ⟨p, hp, q, hq, hn⟩ := (h i).2
    obtain ⟨b, hb, hb₀, hb₁⟩ := CompletelyRegularSpace.completely_regular p {q}
      isClosed_singleton (by simpa)
    refine ⟨p, q, ⟨fun y ↦ (b y).val, continuous_subtypeVal.comp hb⟩, hp, hq, ?_, ?_,
      fun y ↦ (b y).property⟩
    · exact congrArg Subtype.val hb₀
    exact congrArg Subtype.val (hb₁ (mem_singleton q))
  choose p q b hp hq hb₀ hb₁ hbb using aux
  exact ⟨⟨fun c ↦ if c then q else p, fun c ↦ by cases c <;> first | exact hp | exact hq,
    b, hb₀, hb₁, hbb⟩⟩

/-- For countably many nontrivial subsets of Tychonoff spaces, bounded real
extensions on the product suffice to extend every continuous real function. -/
public theorem extend (h : ∀ i, T35Space (X i) ∧ (A i).Nontrivial)
    (he : IsCStarEmbedded (Set.pi univ A)) : IsCEmbedded (Set.pi univ A) := by
  intro f
  obtain ⟨d⟩ := choose_marks h
  obtain ⟨B, hB, hb⟩ := d.majorant f he
  have hp (x) : 0 < B x + 1 := by linarith [hB x]
  let u : C(Box A, ℝ) := ⟨fun x ↦ f x / (B x.val + 1),
    f.continuous.div ((B.continuous.comp continuous_subtypeVal).add continuous_const)
      (fun x ↦ (hp x.val).ne')⟩
  obtain ⟨v, hv⟩ := he u ⟨1, fun x ↦ by
    simp only [u, ContinuousMap.coe_mk, abs_div, abs_of_pos (hp x.val)]
    exact (div_le_one (hp _)).mpr (by linarith [hb x])⟩
  refine ⟨⟨fun y ↦ v y * (B y + 1), by fun_prop⟩, fun x ↦ ?_⟩
  simp only [ContinuousMap.coe_mk, hv, u, div_mul_cancel₀ _ (hp x.val).ne']

/-- Property p(ω), Ohta and Yamazaki's Question 8 (TBE-OP-1040). -/
public theorem op1040 : Opit2Ch01To17.OhtaYamazakiCountableProductCStarEmbeddedImpliesCEmbedded :=
  fun _ _ _ h ↦ extend (fun i ↦ ⟨(h i).1, (h i).2.2⟩)

end TopologyByExample.OpenProblems.Resolved.ProductExtension
