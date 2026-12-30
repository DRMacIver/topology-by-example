/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.Theorems.SparseTwin006
import Mathlib.Topology.Algebra.ClopenNhdofOne
import Mathlib.Analysis.Convex.PathConnected

/-!
# Compact zero-dimensional groups act effectively on the pseudo-arc

Every compact metrizable zero-dimensional group `G` acts continuously and faithfully on the
pseudo-arc.

Write `G` as an inverse limit of finite groups `H n` and let `T n` be the star with one arm for
every element of `H n`, on which `H n` acts by permuting the arms. The pseudo-arc is obtained as an
inverse limit of the stars `T n` with equivariant bonding maps, so that `G` acts on the limit.

* At even stages the bonding map factors approximately through an interval. The interval path is
  a recursively defined walk in the star, and a synchronization argument shows that all of its
  relabellings can be traversed together. This makes the limit chainable.
* At odd stages the bonding map is crooked: it is a path which tours the star twice at each radius,
  precomposed with a crooked map of the interval. This makes the limit hereditarily
  indecomposable.

Bing's characterization of the pseudo-arc finishes the proof. The use of stars with permuted arms
follows W. Lewis, *Homeomorphism groups and homogeneous continua*, Topology Proceedings 6 (1981),
pages 335–338. Bing's theorem (R. H. Bing, *Concerning hereditarily indecomposable continua*,
Pacific J. Math. 1 (1951)) and the crooked integer walks are taken from the library.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0341

noncomputable section

/-! ### Stars -/

section Star

variable {H : Type} [Group H] [Fintype H] [DecidableEq H]

/-- The star with one unit arm for every element of `H`. -/
def Star (H : Type) : Set (H → ℝ) :=
  {x | (∀ h, x h ∈ Icc (0 : ℝ) 1) ∧ ∀ h k, h ≠ k → x h = 0 ∨ x k = 0}

/-- Permutation of the arms by left translation. -/
def rot (g : H) (x : H → ℝ) : H → ℝ := fun h ↦ x (g⁻¹ * h)

omit [Fintype H] [DecidableEq H] in
theorem rot_one (x : H → ℝ) : rot 1 x = x := by
  funext h
  simp [rot]

omit [Fintype H] [DecidableEq H] in
theorem rot_rot (g h : H) (x : H → ℝ) : rot g (rot h x) = rot (g * h) x := by
  funext k
  simp [rot, mul_assoc]

omit [Fintype H] in
theorem rot_single (g a : H) (r : ℝ) : rot g (Pi.single a r) = Pi.single (g * a) r := by
  funext h
  simp only [rot, Pi.single_apply, inv_mul_eq_iff_eq_mul]

omit [Fintype H] [DecidableEq H] in
theorem rot_zero (g : H) : rot g (0 : H → ℝ) = 0 := rfl

omit [Fintype H] [DecidableEq H] in
theorem rot_mem (g : H) {x : H → ℝ} (hx : x ∈ Star H) : rot g x ∈ Star H :=
  ⟨fun _ ↦ hx.1 _, fun _ _ hne ↦ hx.2 _ _ fun he ↦ hne (mul_left_cancel he)⟩

omit [DecidableEq H] in
theorem dist_rot_le (g : H) (x y : H → ℝ) : dist (rot g x) (rot g y) ≤ dist x y :=
  (dist_pi_le_iff dist_nonneg).2 fun h ↦ dist_le_pi_dist x y (g⁻¹ * h)

omit [Fintype H] [DecidableEq H] in
theorem continuous_rot (g : H) : Continuous (rot g : (H → ℝ) → (H → ℝ)) :=
  continuous_pi fun _ ↦ continuous_apply _

omit [Group H] [Fintype H] in
theorem single_mem (a : H) {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : Pi.single a r ∈ Star H := by
  refine ⟨fun h ↦ ?_, fun h k hne ↦ ?_⟩
  · rw [Pi.single_apply]
    split_ifs
    · exact ⟨h0, h1⟩
    · exact ⟨le_rfl, zero_le_one⟩
  · by_cases hh : h = a
    · right
      rw [Pi.single_apply, ite_eq_right fun hk : k = a ↦ hne (hh.trans hk.symm)]
    · left
      rw [Pi.single_apply, ite_eq_right hh]

omit [Fintype H] [Group H] in
theorem eq_single_of_ne_zero {x : H → ℝ} (hx : x ∈ Star H) {a : H} (ha : x a ≠ 0) :
    x = Pi.single a (x a) := by
  funext h
  by_cases hh : h = a
  · subst hh
    simp
  · rw [Pi.single_apply, ite_eq_right hh]
    exact (hx.2 h a hh).resolve_right ha

omit [Fintype H] in
theorem star_eq_single {x : H → ℝ} (hx : x ∈ Star H) : ∃ a, x = Pi.single a (x a) := by
  by_cases h : ∀ a, x a = 0
  · refine ⟨1, ?_⟩
    funext k
    simp [h]
  · obtain ⟨a, ha⟩ := not_forall.1 h
    exact ⟨a, eq_single_of_ne_zero hx ha⟩

omit [Group H] in
theorem dist_single_le (a b : H) {s t r : ℝ} (hs : |s| ≤ r) (ht : |t| ≤ r)
    (hst : a = b → |s - t| ≤ r) :
    dist (Pi.single a s : H → ℝ) (Pi.single b t) ≤ r := by
  have hr : 0 ≤ r := (abs_nonneg s).trans hs
  refine (dist_pi_le_iff hr).2 fun h ↦ ?_
  rw [Real.dist_eq, Pi.single_apply, Pi.single_apply]
  split_ifs with h1 h2 h2
  · exact hst (h1.symm.trans h2)
  · rwa [sub_zero]
  · rwa [zero_sub, abs_neg]
  · rwa [sub_zero, abs_zero]

omit [Group H] [Fintype H] [DecidableEq H] in
theorem isClosed_star : IsClosed (Star H) := by
  have h1 : IsClosed {x : H → ℝ | ∀ h, x h ∈ Icc (0 : ℝ) 1} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun h ↦ isClosed_Icc.preimage (continuous_apply h)
  have h2 : IsClosed {x : H → ℝ | ∀ h k, h ≠ k → x h = 0 ∨ x k = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun h ↦ isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      (isClosed_eq (continuous_apply h) continuous_const).union
        (isClosed_eq (continuous_apply k) continuous_const)
  exact h1.inter h2

omit [Group H] [Fintype H] [DecidableEq H] in
theorem isCompact_star : IsCompact (Star H) :=
  (isCompact_univ_pi fun _ : H ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
    isClosed_star fun _ hx h _ ↦ hx.1 h

omit [Fintype H] [DecidableEq H] in
theorem isPreconnected_star : IsPreconnected (Star H) := by
  classical
  have he : Star H = ⋃ a : H, (fun r : ℝ ↦ (Pi.single a r : H → ℝ)) '' Icc 0 1 := by
    ext x
    simp only [mem_iUnion, mem_image]
    constructor
    · intro hx
      obtain ⟨a, ha⟩ := star_eq_single hx
      exact ⟨a, x a, hx.1 a, ha.symm⟩
    · rintro ⟨a, r, hr, rfl⟩
      exact single_mem a hr.1 hr.2
  rw [he]
  refine isPreconnected_iUnion ⟨0, mem_iInter.2 fun a ↦ ⟨0, ⟨le_rfl, zero_le_one⟩, by simp⟩⟩
    fun a ↦ ?_
  have hc : Continuous fun r : ℝ ↦ (Pi.single a r : H → ℝ) :=
    continuous_single (A := fun _ : H ↦ ℝ) a
  exact isPreconnected_Icc.image _ hc.continuousOn

omit [Group H] [Fintype H] in
theorem mem_of_sides {C : Set (H → ℝ)} (hC : IsPreconnected C) (hCs : C ⊆ Star H) (k : H)
    {b : ℝ} (hb : 0 < b) (h1 : ∃ z ∈ C, z k < b) (h2 : ∃ z ∈ C, b < z k) :
    Pi.single k b ∈ C := by
  by_contra hn
  have hcov : C ⊆ {z | z k < b} ∪ {z | b < z k} := by
    intro z hz
    rcases lt_trichotomy (z k) b with h | h | h
    · exact Or.inl h
    · refine absurd ?_ hn
      have := eq_single_of_ne_zero (hCs hz) (a := k) (by rw [h]; exact hb.ne')
      rw [h] at this
      exact this ▸ hz
    · exact Or.inr h
  obtain ⟨z, -, hz1, hz2⟩ := hC _ _ (isOpen_lt (continuous_apply k) continuous_const)
    (isOpen_lt continuous_const (continuous_apply k)) hcov h1 h2
  exact lt_asymm (show z k < b from hz1) hz2

omit [Group H] [Fintype H] in
theorem mem_between {C : Set (H → ℝ)} (hC : IsPreconnected C) (hCs : C ⊆ Star H) (k : H)
    {a b c : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (h1 : Pi.single k a ∈ C) (h2 : Pi.single k c ∈ C) : Pi.single k b ∈ C := by
  rcases hab.eq_or_lt with rfl | hab
  · exact h1
  rcases hbc.eq_or_lt with rfl | hbc
  · exact h2
  exact mem_of_sides hC hCs k (ha.trans_lt hab) ⟨_, h1, by simpa⟩ ⟨_, h2, by simpa⟩

omit [Group H] [Fintype H] in
theorem mem_across {C : Set (H → ℝ)} (hC : IsPreconnected C) (hCs : C ⊆ Star H) {g k : H}
    (hgk : g ≠ k) {u s b : ℝ} (hu : 0 < u) (hb : 0 ≤ b) (hbs : b ≤ s)
    (h1 : Pi.single g u ∈ C) (h2 : Pi.single k s ∈ C) : Pi.single k b ∈ C := by
  rcases hbs.eq_or_lt with rfl | hbs
  · exact h2
  rcases hb.eq_or_lt with rfl | hb
  swap
  · exact mem_of_sides hC hCs k hb ⟨_, h1, by simpa [Pi.single_apply, Ne.symm hgk]⟩
      ⟨_, h2, by simpa⟩
  by_contra hn
  have hcov : C ⊆ {z | 0 < z g} ∪ ⋃ h ∈ {h : H | h ≠ g}, {z : H → ℝ | 0 < z h} := by
    intro z hz
    by_cases hz0 : ∀ h, z h = 0
    · refine absurd ?_ hn
      have : z = Pi.single k (0 : ℝ) := by
        funext h
        simp [hz0]
      exact this ▸ hz
    obtain ⟨h, hh⟩ := not_forall.1 hz0
    have hpos : 0 < z h := lt_of_le_of_ne ((hCs hz).1 h).1 (Ne.symm hh)
    by_cases hg : h = g
    · exact Or.inl (hg ▸ hpos)
    · exact Or.inr (mem_biUnion hg hpos)
  have hopen : IsOpen (⋃ h ∈ {h : H | h ≠ g}, {z : H → ℝ | 0 < z h}) :=
    isOpen_biUnion fun h _ ↦ isOpen_lt continuous_const (continuous_apply h)
  obtain ⟨z, hz, hz1, hz2⟩ := hC _ _ (isOpen_lt continuous_const (continuous_apply g)) hopen
    hcov ⟨_, h1, by simpa⟩ ⟨_, h2, mem_biUnion (Ne.symm hgk) (by simpa using hbs)⟩
  obtain ⟨h, hh, hzh⟩ := mem_iUnion₂.1 hz2
  rcases (hCs hz).2 h g hh with e | e
  · exact (ne_of_gt (show 0 < z h from hzh)) e
  · exact (ne_of_gt (show 0 < z g from hz1)) e

end Star

/-! ### Tents -/

/-- The tent of height one and half-width one. -/
def tent (x : ℝ) : ℝ := max 0 (1 - |x|)

theorem continuous_tent : Continuous tent :=
  continuous_const.max (continuous_const.sub continuous_abs)

theorem tent_of_le {x : ℝ} (h : 1 ≤ |x|) : tent x = 0 :=
  max_eq_left (by linarith)

theorem tent_left {x : ℝ} (h : x ≤ -1) : tent x = 0 :=
  tent_of_le (by rw [abs_of_nonpos (by linarith)]; linarith)

theorem tent_right {x : ℝ} (h : 1 ≤ x) : tent x = 0 :=
  tent_of_le (by rwa [abs_of_nonneg (by linarith)])

theorem tent_nonneg (x : ℝ) : 0 ≤ tent x := le_max_left _ _

theorem tent_le_one (x : ℝ) : tent x ≤ 1 :=
  max_le zero_le_one (by linarith [abs_nonneg x])

theorem tent_up {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : tent (x - 1) = x := by
  rw [tent, abs_of_nonpos (by linarith), max_eq_right (by linarith)]
  ring

theorem tent_down {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : tent x = 1 - x := by
  rw [tent, abs_of_nonneg h0, max_eq_right (by linarith)]

/-! ### The recursive walks -/

section Blocks

variable (H : Type) [Group H] [Fintype H] [DecidableEq H] (N : ℕ)

/-- The arms of the star in a fixed order. -/
def arm : Fin (Fintype.card H) ≃ H := (Fintype.equivFin H).symm

/-- Length of the `k`-th block. -/
def len : ℕ → ℝ
  | 0 => 0
  | k + 1 => (Fintype.card H + 1) * len k + 2 * Fintype.card H

omit [DecidableEq H] in
theorem len_nonneg (k : ℕ) : 0 ≤ len H k := by
  induction k with
  | zero => simp [len]
  | succ k ih =>
    rw [len]
    positivity

omit [DecidableEq H] [Group H] in
theorem len_succ (k : ℕ) :
    len H (k + 1) = Fintype.card H * (len H k + 2) + len H k := by
  rw [len]
  ring

/-- The walk `W k`: copies of `W (k - 1)` alternating with excursions of height `k / N`. -/
def W : ℕ → ℝ → H → ℝ
  | 0 => fun _ ↦ 0
  | k + 1 => fun t ↦
    (∑ i ∈ Finset.range (Fintype.card H + 1), W k (t - i * (len H k + 2))) +
      ∑ i : Fin (Fintype.card H),
        tent (t - ((i : ℕ) * (len H k + 2) + len H k + 1)) •
          Pi.single (arm H i) ((k + 1 : ℕ) / (N : ℝ))

omit [Group H] in
theorem continuous_W (k : ℕ) : Continuous (W H N k) := by
  induction k with
  | zero => exact continuous_const
  | succ k ih =>
    refine Continuous.add (continuous_finsetSum _ fun i _ ↦ ih.comp (by fun_prop)) ?_
    exact continuous_finsetSum _ fun i _ ↦
      (continuous_tent.comp (by fun_prop)).smul continuous_const

theorem W_support (k : ℕ) : ∀ t : ℝ, t ≤ 0 ∨ len H k ≤ t → W H N k t = 0 := by
  induction k with
  | zero => intro t _; rfl
  | succ k ih =>
    intro t ht
    have hL := len_nonneg H k
    have hP : (0 : ℝ) ≤ len H k + 2 := by linarith
    have h1 : ∀ i ∈ Finset.range (Fintype.card H + 1),
        W H N k (t - i * (len H k + 2)) = 0 := by
      intro i hi
      have hi' : (i : ℝ) ≤ Fintype.card H := by
        exact_mod_cast Nat.le_of_lt_succ (Finset.mem_range.1 hi)
      have h0 : (0 : ℝ) ≤ i * (len H k + 2) := mul_nonneg i.cast_nonneg hP
      have h2 := mul_le_mul_of_nonneg_right hi' hP
      apply ih
      rcases ht with ht | ht
      · left; linarith
      · right
        rw [len_succ] at ht
        linarith
    have h2 : ∀ i : Fin (Fintype.card H),
        tent (t - ((i : ℕ) * (len H k + 2) + len H k + 1)) = 0 := by
      intro i
      have hi' : ((i : ℕ) : ℝ) + 1 ≤ Fintype.card H := by exact_mod_cast i.isLt
      have h0 : (0 : ℝ) ≤ (i : ℕ) * (len H k + 2) := mul_nonneg (Nat.cast_nonneg _) hP
      have h3 := mul_le_mul_of_nonneg_right hi' hP
      rcases ht with ht | ht
      · exact tent_left (by linarith)
      · rw [len_succ] at ht
        exact tent_right (by linarith)
    simp only [W]
    rw [Finset.sum_eq_zero h1, Finset.sum_eq_zero fun i _ ↦ by rw [h2 i, zero_smul], add_zero]

theorem W_copy (k : ℕ) {i : ℕ} (hi : i ≤ Fintype.card H) {s : ℝ} (hs : s ∈ Icc 0 (len H k)) :
    W H N (k + 1) (i * (len H k + 2) + s) = W H N k s := by
  have hL := len_nonneg H k
  have hP : (0 : ℝ) ≤ len H k + 2 := by linarith
  have hlt : ∀ a b : ℕ, a < b → (a : ℝ) * (len H k + 2) + (len H k + 2) ≤ b * (len H k + 2) := by
    intro a b hab
    have : (a : ℝ) + 1 ≤ b := by exact_mod_cast hab
    have := mul_le_mul_of_nonneg_right this hP
    linarith
  simp only [W]
  rw [Finset.sum_eq_single i, Finset.sum_eq_zero, add_zero]
  · congr 1
    ring
  · intro j _
    rw [show tent ((i : ℝ) * (len H k + 2) + s - ((j : ℕ) * (len H k + 2) + len H k + 1)) = 0
      from ?_, zero_smul]
    rcases lt_or_ge (j : ℕ) i with h | h
    · have := hlt _ _ h
      exact tent_right (by linarith [hs.1])
    · have := mul_le_mul_of_nonneg_right (show (i : ℝ) ≤ (j : ℕ) by exact_mod_cast h) hP
      exact tent_left (by linarith [hs.2])
  · intro j _ hji
    apply W_support
    rcases lt_or_gt_of_ne hji with h | h
    · have := hlt _ _ h
      right; linarith [hs.1]
    · have := hlt _ _ h
      left; linarith [hs.2]
  · intro h
    exact absurd (Finset.mem_range.2 (Nat.lt_succ_of_le hi)) h

theorem W_exc (k : ℕ) (i : Fin (Fintype.card H)) {θ : ℝ} (hθ : θ ∈ Icc (0 : ℝ) 2) :
    W H N (k + 1) ((i : ℕ) * (len H k + 2) + len H k + θ) =
      tent (θ - 1) • Pi.single (arm H i) ((k + 1 : ℕ) / (N : ℝ)) := by
  have hL := len_nonneg H k
  have hP : (0 : ℝ) ≤ len H k + 2 := by linarith
  have hlt : ∀ a b : ℕ, a < b → (a : ℝ) * (len H k + 2) + (len H k + 2) ≤ b * (len H k + 2) := by
    intro a b hab
    have : (a : ℝ) + 1 ≤ b := by exact_mod_cast hab
    have := mul_le_mul_of_nonneg_right this hP
    linarith
  simp only [W]
  rw [Finset.sum_eq_zero, zero_add, Finset.sum_eq_single i]
  · congr 2
    ring
  · intro j _ hji
    have hne : (j : ℕ) ≠ i := fun h ↦ hji (Fin.ext h)
    rw [show tent (((i : ℕ) : ℝ) * (len H k + 2) + len H k + θ -
        ((j : ℕ) * (len H k + 2) + len H k + 1)) = 0 from ?_, zero_smul]
    rcases lt_or_gt_of_ne hne with h | h
    · have := hlt _ _ h
      exact tent_right (by linarith [hθ.1])
    · have := hlt _ _ h
      exact tent_left (by linarith [hθ.2])
  · simp
  · intro j _
    apply W_support
    rcases le_or_gt j i with h | h
    · have := mul_le_mul_of_nonneg_right (show (j : ℝ) ≤ (i : ℕ) by exact_mod_cast h) hP
      right; linarith [hθ.1]
    · have := hlt _ _ h
      left; linarith [hθ.2]

omit [DecidableEq H] in
theorem len_split (k : ℕ) {t : ℝ} (ht : t ∈ Icc 0 (len H (k + 1))) :
    (∃ i ≤ Fintype.card H, ∃ s ∈ Icc 0 (len H k), t = i * (len H k + 2) + s) ∨
      ∃ i : Fin (Fintype.card H), ∃ θ ∈ Icc (0 : ℝ) 2,
        t = (i : ℕ) * (len H k + 2) + len H k + θ := by
  classical
  have hL := len_nonneg H k
  have hP : (0 : ℝ) < len H k + 2 := by linarith
  set i := ⌊t / (len H k + 2)⌋₊ with hi
  have h1 : (i : ℝ) * (len H k + 2) ≤ t := by
    rw [← le_div_iff₀ hP]
    exact Nat.floor_le (div_nonneg ht.1 hP.le)
  have h2 : t < (i + 1) * (len H k + 2) := by
    rw [← div_lt_iff₀ hP]
    exact Nat.lt_floor_add_one _
  rcases lt_or_ge i (Fintype.card H) with h | h
  · rcases le_or_gt (t - i * (len H k + 2)) (len H k) with h' | h'
    · exact Or.inl ⟨i, h.le, _, ⟨by linarith, h'⟩, by ring⟩
    · exact Or.inr ⟨⟨i, h⟩, t - i * (len H k + 2) - len H k,
        ⟨by linarith, by linarith⟩, by simp only; ring⟩
  · have h3 := mul_le_mul_of_nonneg_right
      (show (Fintype.card H : ℝ) ≤ i by exact_mod_cast h) hP.le
    have h4 := ht.2
    rw [len_succ] at h4
    exact Or.inl ⟨_, le_rfl, t - Fintype.card H * (len H k + 2),
      ⟨by linarith, by linarith⟩, by ring⟩

theorem W_form (k : ℕ) : ∀ t ∈ Icc 0 (len H k),
    ∃ a : H, ∃ r : ℝ, 0 ≤ r ∧ r ≤ k / (N : ℝ) ∧ W H N k t = Pi.single a r := by
  induction k with
  | zero => exact fun t _ ↦ ⟨1, 0, le_rfl, by simp, by simp [W]⟩
  | succ k ih =>
    intro t ht
    have hmono : (k : ℝ) / N ≤ (k + 1 : ℕ) / (N : ℝ) := by
      gcongr
      simp
    rcases len_split H k ht with ⟨i, hi, s, hs, rfl⟩ | ⟨i, θ, hθ, rfl⟩
    · obtain ⟨a, r, h0, h1, he⟩ := ih s hs
      exact ⟨a, r, h0, h1.trans hmono, by rw [W_copy H N k hi hs, he]⟩
    · refine ⟨arm H i, tent (θ - 1) * ((k + 1 : ℕ) / (N : ℝ)),
        mul_nonneg (tent_nonneg _) (by positivity),
        mul_le_of_le_one_left (by positivity) (tent_le_one _), ?_⟩
      rw [W_exc H N k i hθ, ← Pi.single_smul, smul_eq_mul]

/-! ### Synchronization -/

/-- `[o, o + len k]` is a copy of `W k` inside `W n`. -/
def Sub (k n : ℕ) (o : ℝ) : Prop :=
  0 ≤ o ∧ o + len H k ≤ len H n ∧ ∀ s ∈ Icc 0 (len H k), W H N n (o + s) = W H N k s

/-- `p` is an end of a copy of `W k` inside `W n`. -/
def Anchor (k n : ℕ) (p : ℝ) : Prop :=
  ∃ o, Sub H N k n o ∧ (p = o ∨ p = o + len H k)

omit [Group H] in
theorem sub_self_zero (k : ℕ) : Sub H N k k 0 :=
  ⟨le_rfl, by simp, fun s _ ↦ by rw [zero_add]⟩

omit [Group H] in
theorem sub_trans {a b c : ℕ} {o o' : ℝ} (h : Sub H N a b o) (h' : Sub H N b c o') :
    Sub H N a c (o' + o) := by
  refine ⟨add_nonneg h'.1 h.1, by linarith [h.2.1, h'.2.1], fun s hs ↦ ?_⟩
  have hm : o + s ∈ Icc 0 (len H b) := ⟨add_nonneg h.1 hs.1, by linarith [h.2.1, hs.2]⟩
  rw [add_assoc, h'.2.2 _ hm, h.2.2 _ hs]

theorem sub_copy (k : ℕ) {i : ℕ} (hi : i ≤ Fintype.card H) :
    Sub H N k (k + 1) (i * (len H k + 2)) := by
  have hL := len_nonneg H k
  have hP : (0 : ℝ) ≤ len H k + 2 := by linarith
  refine ⟨mul_nonneg i.cast_nonneg hP, ?_, fun s hs ↦ W_copy H N k hi hs⟩
  rw [len_succ]
  have := mul_le_mul_of_nonneg_right (show (i : ℝ) ≤ Fintype.card H by exact_mod_cast hi) hP
  linarith

theorem anchor_down {k n : ℕ} {p : ℝ} (h : Anchor H N (k + 1) n p) : Anchor H N k n p := by
  obtain ⟨o, ho, rfl | rfl⟩ := h
  · exact ⟨_, sub_trans H N (sub_copy H N k (Nat.zero_le _)) ho, Or.inl (by simp)⟩
  · refine ⟨_, sub_trans H N (sub_copy H N k le_rfl) ho, Or.inr ?_⟩
    rw [len_succ]
    ring

theorem anchor_zero {k n : ℕ} {p : ℝ} (h : Anchor H N k n p) :
    p ∈ Icc 0 (len H n) ∧ W H N n p = 0 := by
  obtain ⟨o, ho, hp⟩ := h
  have hL := len_nonneg H k
  have key : ∀ s ∈ Icc 0 (len H k), (s ≤ 0 ∨ len H k ≤ s) →
      o + s ∈ Icc 0 (len H n) ∧ W H N n (o + s) = 0 := fun s hs he ↦
    ⟨⟨add_nonneg ho.1 hs.1, by linarith [ho.2.1, hs.2]⟩, by
      rw [ho.2.2 s hs, W_support H N k s he]⟩
  rcases hp with rfl | rfl
  · simpa using key 0 ⟨le_rfl, hL⟩ (Or.inl le_rfl)
  · exact key _ ⟨hL, le_rfl⟩ (Or.inr le_rfl)

variable {ι : Type} [DecidableEq ι]

/-- Positions of the parameters whose images in the star are close to each other. -/
def Sync (c : ι → H) (n : ι → ℕ) : Set (ι → ℝ) :=
  {z | (∀ i, z i ∈ Icc 0 (len H (n i))) ∧
    ∀ i i', dist (rot (c i) (W H N (n i) (z i))) (rot (c i') (W H N (n i') (z i'))) ≤ 1 / (N : ℝ)}

omit [DecidableEq ι] in
theorem sync_of_anchor (c : ι → H) (n : ι → ℕ) {z : ι → ℝ}
    (h : ∀ i, ∃ k, Anchor H N k (n i) (z i)) :
    z ∈ Sync H N c n := by
  classical
  have h0 : ∀ i, z i ∈ Icc 0 (len H (n i)) ∧ W H N (n i) (z i) = 0 := fun i ↦
    anchor_zero H N (h i).choose_spec
  refine ⟨fun i ↦ (h0 i).1, fun i i' ↦ ?_⟩
  rw [(h0 i).2, (h0 i').2, rot_zero, rot_zero, dist_self]
  positivity

omit [DecidableEq ι] in
theorem joined_line {S : Set (ι → ℝ)} {x y : ι → ℝ}
    (h : ∀ θ ∈ Icc (0 : ℝ) 1, (fun i ↦ (1 - θ) * x i + θ * y i) ∈ S) : JoinedIn S x y := by
  classical
  apply JoinedIn.of_segment_subset
  rw [segment_eq_image]
  rintro _ ⟨θ, hθ, rfl⟩
  exact h θ hθ

theorem move_one (c : ι → H) (n : ι → ℕ) (j : ι) (p : ι → ℝ) (o : ℝ)
    (hp : ∀ i, i ≠ j → Anchor H N 0 (n i) (p i)) (ho : Sub H N 1 (n j) o) {d : ℝ}
    (hd : d ∈ Icc 0 (len H 1)) :
    JoinedIn (Sync H N c n) (update p j o) (update p j (o + d)) := by
  apply joined_line
  intro θ hθ
  have hθd : θ * d ∈ Icc 0 (len H 1) :=
    ⟨mul_nonneg hθ.1 hd.1, (mul_le_of_le_one_left hd.1 hθ.2).trans hd.2⟩
  have hz : (fun i ↦ (1 - θ) * update p j o i + θ * update p j (o + d) i) =
      update p j (o + θ * d) := by
    funext i
    by_cases hi : i = j
    · subst hi
      simp only [update_self]
      ring
    · simp only [update_of_ne hi]
      ring
  rw [hz]
  have key : ∀ i, update p j (o + θ * d) i ∈ Icc 0 (len H (n i)) ∧
      ∃ a : H, ∃ r : ℝ, |r| ≤ 1 / (N : ℝ) ∧
        W H N (n i) (update p j (o + θ * d) i) = Pi.single a r := by
    intro i
    by_cases hi : i = j
    · subst hi
      rw [update_self]
      refine ⟨⟨add_nonneg ho.1 hθd.1, by linarith [ho.2.1, hθd.2]⟩, ?_⟩
      obtain ⟨a, r, h0, h1, he⟩ := W_form H N 1 _ hθd
      exact ⟨a, r, by rw [abs_of_nonneg h0]; simpa using h1, by rw [ho.2.2 _ hθd, he]⟩
    · rw [update_of_ne hi]
      obtain ⟨h1, h2⟩ := anchor_zero H N (hp i hi)
      exact ⟨h1, 1, 0, by simp, by rw [h2, Pi.single_zero]⟩
  refine ⟨fun i ↦ (key i).1, fun i i' ↦ ?_⟩
  obtain ⟨-, a, r, hr, he⟩ := key i
  obtain ⟨-, a', r', hr', he'⟩ := key i'
  rw [he, he', rot_single, rot_single]
  refine dist_single_le _ _ hr hr' fun _ ↦ ?_
  have h0 : ∀ i, ∀ a : H, ∀ r : ℝ, W H N (n i) (update p j (o + θ * d) i) = Pi.single a r →
      0 ≤ r := by
    intro i a r he
    by_cases hi : i = j
    · subst hi
      rw [update_self, ho.2.2 _ hθd] at he
      obtain ⟨b, s, hs, -, hb⟩ := W_form H N 1 _ hθd
      have := congrFun (hb.symm.trans he) a
      rw [Pi.single_eq_same] at this
      rw [← this, Pi.single_apply]
      split_ifs <;> linarith
    · rw [update_of_ne hi, (anchor_zero H N (hp i hi)).2] at he
      have := congrFun he a
      rw [Pi.single_eq_same] at this
      exact this.le
  have h1 := h0 i a r he
  have h2 := h0 i' a' r' he'
  rw [abs_of_nonneg h1] at hr
  rw [abs_of_nonneg h2] at hr'
  rw [abs_le]
  constructor <;> linarith

/-- The synchronization property of the walk `W (k + 1)`. -/
def Movable (c : ι → H) (k : ℕ) : Prop :=
  ∀ (n : ι → ℕ) (j : ι) (p : ι → ℝ) (o : ℝ),
    (∀ i, i ≠ j → Anchor H N k (n i) (p i)) → Sub H N (k + 1) (n j) o →
    ∀ i ≤ Fintype.card H, ∀ b : Bool,
      JoinedIn (Sync H N c n) (update p j o)
        (update p j (o + (i * (len H k + 2) + cond b (len H k) 0)))

/-- Move all the other parameters to chosen excursions of their blocks. -/
theorem move_others [Finite ι] (c : ι → H) (k : ℕ) (ih : Movable H N c k) (n : ι → ℕ) (j : ι)
    (p q o' : ι → ℝ) (idx : ι → Fin (Fintype.card H))
    (hp : ∀ i, i ≠ j → Anchor H N (k + 1) (n i) (p i))
    (hq : ∀ i, i ≠ j → Sub H N (k + 1) (n i) (o' i) ∧
      (p i = o' i ∨ p i = o' i + len H (k + 1)) ∧
      q i = o' i + ((idx i : ℕ) * (len H k + 2) + len H k))
    (x : ℝ) (hx : Anchor H N k (n j) x) :
    JoinedIn (Sync H N c n) (update p j x) (update q j x) := by
  have := Fintype.ofFinite ι
  have hqa : ∀ i : ι, i ≠ j → Anchor H N k (n i) (q i) := by
    intro i h
    obtain ⟨h1, -, h3⟩ := hq i h
    refine ⟨_, sub_trans H N (sub_copy H N k (idx i).isLt.le) h1, Or.inr ?_⟩
    rw [h3, add_assoc]
  have step : ∀ s : Finset ι, j ∉ s →
      JoinedIn (Sync H N c n) (update p j x) (update (s.piecewise q p) j x) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro _
      rw [Finset.piecewise_empty]
      apply JoinedIn.refl
      refine sync_of_anchor H N c n fun i' ↦ ⟨k, ?_⟩
      by_cases h : i' = j
      · subst h
        rwa [update_self]
      · rw [update_of_ne h]
        exact anchor_down H N (hp i' h)
    | insert b s hb ihs =>
      intro hjs
      rw [Finset.mem_insert, not_or] at hjs
      have hbj : b ≠ j := Ne.symm hjs.1
      refine (ihs hjs.2).trans ?_
      set r := update (s.piecewise q p) j x with hr
      have hrb : r b = p b := by
        rw [hr, update_of_ne hbj, Finset.piecewise_eq_of_notMem _ _ _ hb]
      have hr' : ∀ i', i' ≠ b → Anchor H N k (n i') (r i') := by
        intro i' _
        by_cases h : i' = j
        · subst h
          rwa [hr, update_self]
        rw [hr, update_of_ne h]
        by_cases hs : i' ∈ s
        · rw [Finset.piecewise_eq_of_mem _ _ _ hs]
          exact hqa i' h
        · rw [Finset.piecewise_eq_of_notMem _ _ _ hs]
          exact anchor_down H N (hp i' h)
      obtain ⟨h1, h2, h3⟩ := hq b hbj
      have m := ih n b r (o' b) hr' h1
      have from_p : JoinedIn (Sync H N c n) (update r b (o' b)) r := by
        have : update r b (p b) = r := by rw [← hrb, update_eq_self]
        rcases h2 with h2 | h2
        · have h4 := (m 0 (Nat.zero_le _) false).source_mem
          rw [← h2, this] at h4 ⊢
          exact JoinedIn.refl h4
        · have m1 := m _ le_rfl true
          rw [Bool.cond_true, ← len_succ, ← h2, this] at m1
          exact m1
      have to_q := m _ (idx b).isLt.le true
      rw [Bool.cond_true, ← h3] at to_q
      have e : update r b (q b) = update ((insert b s).piecewise q p) j x := by
        rw [hr, Finset.piecewise_insert, update_comm (Ne.symm hbj)]
      rw [e] at to_q
      exact from_p.symm.trans to_q
  have h := step (Finset.univ.erase j) (Finset.notMem_erase _ _)
  have e : update ((Finset.univ.erase j).piecewise q p) j x = update q j x := by
    funext i'
    by_cases h : i' = j
    · subst h
      simp
    · rw [update_of_ne h, update_of_ne h,
        Finset.piecewise_eq_of_mem _ _ _ (Finset.mem_erase.2 ⟨h, Finset.mem_univ _⟩)]
  rwa [e] at h

/-- While the distinguished parameter runs along an excursion of `W (k + 2)`, the other
parameters can follow it on the excursions of `W (k + 1)` along the same arm. -/
theorem sync_excursion (c : ι → H) (k : ℕ) (n : ι → ℕ) (j : ι) (q o' : ι → ℝ) (o : ℝ)
    (ho : Sub H N (k + 1 + 1) (n j) o) (i : Fin (Fintype.card H))
    (hq : ∀ i', i' ≠ j → Sub H N (k + 1) (n i') (o' i') ∧
      q i' = o' i' + (((arm H).symm ((c i')⁻¹ * (c j * arm H i)) : ℕ) * (len H k + 2) + len H k))
    (θ θ' T : ℝ) (hθ : θ ∈ Icc (0 : ℝ) 2) (hθ' : θ' ∈ Icc (0 : ℝ) 2) (hT : tent (θ - 1) = T)
    (hT' : tent (θ' - 1) = T) :
    update (fun i' ↦ q i' + θ') j (o + (i : ℕ) * (len H (k + 1) + 2) + len H (k + 1) + θ) ∈
      Sync H N c n := by
  have hL := len_nonneg H (k + 1)
  have hP : (0 : ℝ) ≤ len H (k + 1) + 2 := by linarith
  set a : H := c j * arm H i with ha
  set x0 := o + (i : ℕ) * (len H (k + 1) + 2) + len H (k + 1) with hx0
  set z : ℝ → ℝ → ι → ℝ := fun θ θ' ↦ update (fun i' ↦ q i' + θ') j (x0 + θ) with hz
  change z θ θ' ∈ Sync H N c n
  have hT0 : 0 ≤ T := hT ▸ tent_nonneg _
  have hT1 : T ≤ 1 := hT ▸ tent_le_one _
  have key : ∀ i' : ι, z θ θ' i' ∈ Icc 0 (len H (n i')) ∧
      ∃ r : ℝ, rot (c i') (W H N (n i') (z θ θ' i')) = Pi.single a r ∧
        (r = T * ((k + 1 : ℕ) / (N : ℝ)) ∨ r = T * ((k + 1 + 1 : ℕ) / (N : ℝ))) := by
    intro i'
    by_cases h : i' = j
    · subst h
      have e : z θ θ' i' = o + ((i : ℕ) * (len H (k + 1) + 2) + len H (k + 1) + θ) := by
        simp only [z, update_self, hx0]
        ring
      have hm : (i : ℕ) * (len H (k + 1) + 2) + len H (k + 1) + θ ∈
          Icc 0 (len H (k + 1 + 1)) := by
        have hi : ((i : ℕ) : ℝ) + 1 ≤ Fintype.card H := by exact_mod_cast i.isLt
        have := mul_le_mul_of_nonneg_right hi hP
        have h0 : (0 : ℝ) ≤ (i : ℕ) * (len H (k + 1) + 2) :=
          mul_nonneg (Nat.cast_nonneg _) hP
        rw [len_succ H (k + 1)]
        exact ⟨by linarith [hθ.1], by linarith [hθ.2]⟩
      refine ⟨?_, T * ((k + 1 + 1 : ℕ) / (N : ℝ)), ?_, Or.inr rfl⟩
      · rw [e]
        exact ⟨add_nonneg ho.1 hm.1, by linarith [ho.2.1, hm.2]⟩
      · rw [e, ho.2.2 _ hm, W_exc H N (k + 1) i hθ, hT, ← Pi.single_smul,
          smul_eq_mul, rot_single]
    · have e : z θ θ' i' = q i' + θ' := by simp only [z, update_of_ne h]
      obtain ⟨h1, h3⟩ := hq i' h
      set idx := (arm H).symm ((c i')⁻¹ * a) with hidx
      have hm : (idx : ℕ) * (len H k + 2) + len H k + θ' ∈ Icc 0 (len H (k + 1)) := by
        have hL' := len_nonneg H k
        have hP' : (0 : ℝ) ≤ len H k + 2 := by linarith
        have hi : ((idx : ℕ) : ℝ) + 1 ≤ Fintype.card H := by exact_mod_cast idx.isLt
        have := mul_le_mul_of_nonneg_right hi hP'
        have h0 : (0 : ℝ) ≤ (idx : ℕ) * (len H k + 2) := mul_nonneg (Nat.cast_nonneg _) hP'
        rw [len_succ H k]
        exact ⟨by linarith [hθ'.1], by linarith [hθ'.2]⟩
      have e' : z θ θ' i' = o' i' + ((idx : ℕ) * (len H k + 2) + len H k + θ') := by
        rw [e, h3]
        ring
      refine ⟨?_, T * ((k + 1 : ℕ) / (N : ℝ)), ?_, Or.inl rfl⟩
      · rw [e']
        exact ⟨add_nonneg h1.1 hm.1, by linarith [h1.2.1, hm.2]⟩
      · rw [e', h1.2.2 _ hm, W_exc H N k idx hθ', hT', ← Pi.single_smul,
          smul_eq_mul, rot_single, hidx, Equiv.apply_symm_apply, mul_inv_cancel_left]
  refine ⟨fun i' ↦ (key i').1, fun i1 i2 ↦ ?_⟩
  obtain ⟨-, r1, e1, h1⟩ := key i1
  obtain ⟨-, r2, e2, h2⟩ := key i2
  rw [e1, e2]
  have h12 : T * ((k + 1 + 1 : ℕ) / (N : ℝ)) - T * ((k + 1 : ℕ) / (N : ℝ)) =
      T * (1 / (N : ℝ)) := by
    push_cast
    ring
  have hb : T * (1 / (N : ℝ)) ≤ 1 / (N : ℝ) := mul_le_of_le_one_left (by positivity) hT1
  have hb0 : (0 : ℝ) ≤ T * (1 / (N : ℝ)) := mul_nonneg hT0 (by positivity)
  refine (dist_pi_le_iff (by positivity)).2 fun h ↦ ?_
  rw [Real.dist_eq, Pi.single_apply, Pi.single_apply]
  split_ifs
  · rw [abs_le]
    rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> constructor <;> linarith
  · rw [sub_zero, abs_zero]
    positivity

/-- The synchronization lemma: the distinguished parameter `j` can be moved to any cut of its
copy of `W (k + 1)` while the other parameters return to where they started. -/
theorem move [Finite ι] (c : ι → H) (k : ℕ) : Movable H N c k := by
  induction k with
  | zero =>
    intro n j p o hp ho i hi b
    apply move_one H N c n j p o hp ho
    have h0 : len H 0 = 0 := rfl
    have hb : cond b (len H 0) 0 = 0 := by cases b <;> simp [h0]
    rw [hb, h0, add_zero, zero_add]
    refine ⟨by positivity, ?_⟩
    rw [len_succ, h0, zero_add, add_zero]
    gcongr
  | succ k ih =>
    intro n j p o hp ho
    have hL := len_nonneg H (k + 1)
    have hP : (0 : ℝ) ≤ len H (k + 1) + 2 := by linarith
    have hmem : ∀ x, Anchor H N (k + 1) (n j) x → update p j x ∈ Sync H N c n := by
      intro x hx
      refine sync_of_anchor H N c n fun i ↦ ⟨k + 1, ?_⟩
      by_cases hi : i = j
      · subst hi
        rwa [update_self]
      · rw [update_of_ne hi]
        exact hp i hi
    have hcopy : ∀ i ≤ Fintype.card H,
        Sub H N (k + 1) (n j) (o + i * (len H (k + 1) + 2)) :=
      fun i hi ↦ sub_trans H N (sub_copy H N (k + 1) hi) ho
    have cross : ∀ i ≤ Fintype.card H,
        JoinedIn (Sync H N c n) (update p j (o + i * (len H (k + 1) + 2)))
          (update p j (o + i * (len H (k + 1) + 2) + len H (k + 1))) := by
      intro i hi
      have h := ih n j p _ (fun i hi ↦ anchor_down H N (hp i hi)) (hcopy i hi) _ le_rfl true
      rwa [Bool.cond_true, ← len_succ] at h
    have exc : ∀ i : Fin (Fintype.card H),
        JoinedIn (Sync H N c n)
          (update p j (o + (i : ℕ) * (len H (k + 1) + 2) + len H (k + 1)))
          (update p j (o + ((i : ℕ) + 1 : ℕ) * (len H (k + 1) + 2))) := by
      intro i
      set a : H := c j * arm H i with ha
      -- every other parameter goes to the excursion along the arm `a` of its block
      have hex : ∀ i' : ι, ∃ o' q : ℝ, i' ≠ j →
          Sub H N (k + 1) (n i') o' ∧ (p i' = o' ∨ p i' = o' + len H (k + 1)) ∧
          q = o' + (((arm H).symm ((c i')⁻¹ * a) : ℕ) * (len H k + 2) + len H k) := by
        intro i'
        by_cases h : i' = j
        · exact ⟨0, 0, fun h' ↦ absurd h h'⟩
        · obtain ⟨o', h1, h2⟩ := hp i' h
          exact ⟨o', _, fun _ ↦ ⟨h1, h2, rfl⟩⟩
      choose o' q hq using hex
      set x0 := o + (i : ℕ) * (len H (k + 1) + 2) + len H (k + 1) with hx0
      set x1 := o + ((i : ℕ) + 1 : ℕ) * (len H (k + 1) + 2) with hx1
      have hx01 : x1 = x0 + 2 := by
        rw [hx0, hx1]
        push_cast
        ring
      have hA0 : Anchor H N k (n j) x0 := anchor_down H N
        ⟨_, hcopy _ i.isLt.le, Or.inr hx0⟩
      have hA1 : Anchor H N k (n j) x1 := anchor_down H N
        ⟨_, hcopy _ (Nat.succ_le_of_lt i.isLt), Or.inl hx1⟩
      -- the excursions themselves
      let z : ℝ → ℝ → ι → ℝ := fun θ θ' ↦ update (fun i' ↦ q i' + θ') j (x0 + θ)
      have hz : ∀ θ θ' T : ℝ, θ ∈ Icc (0 : ℝ) 2 → θ' ∈ Icc (0 : ℝ) 2 → tent (θ - 1) = T →
          tent (θ' - 1) = T → z θ θ' ∈ Sync H N c n :=
        fun θ θ' T hθ hθ' hT hT' ↦ sync_excursion H N c k n j q o' o ho i
          (fun i' h ↦ ⟨(hq i' h).1, (hq i' h).2.2⟩) θ θ' T hθ hθ' hT hT'
      have s1 : JoinedIn (Sync H N c n) (update q j x0) (z 1 1) := by
        apply joined_line
        intro θ hθ
        have e : (fun i' ↦ (1 - θ) * update q j x0 i' + θ * z 1 1 i') = z θ θ := by
          funext i'
          by_cases h : i' = j
          · subst h
            simp only [z, update_self]
            ring
          · simp only [z, update_of_ne h]
            ring
        rw [e]
        have h2 : θ ∈ Icc (0 : ℝ) 2 := ⟨hθ.1, by linarith [hθ.2]⟩
        exact hz θ θ θ h2 h2 (tent_up hθ.1 hθ.2) (tent_up hθ.1 hθ.2)
      have s2 : JoinedIn (Sync H N c n) (z 1 1) (update q j x1) := by
        apply joined_line
        intro θ hθ
        have e : (fun i' ↦ (1 - θ) * z 1 1 i' + θ * update q j x1 i') = z (1 + θ) (1 - θ) := by
          funext i'
          by_cases h : i' = j
          · subst h
            simp only [z, update_self, hx01]
            ring
          · simp only [z, update_of_ne h]
            ring
        rw [e]
        refine hz _ _ (1 - θ) ⟨by linarith [hθ.1], by linarith [hθ.2]⟩
          ⟨by linarith [hθ.2], by linarith [hθ.1]⟩ ?_ ?_
        · rw [show 1 + θ - 1 = θ by ring, tent_down hθ.1 hθ.2]
        · exact tent_up (by linarith [hθ.2]) (by linarith [hθ.1])
      have prep := move_others H N c k ih n j p q o' _ hp hq
      exact (prep x0 hA0).trans ((s1.trans s2).trans (prep x1 hA1).symm)
    have reach : ∀ i ≤ Fintype.card H,
        JoinedIn (Sync H N c n) (update p j o) (update p j (o + i * (len H (k + 1) + 2))) := by
      intro i
      induction i with
      | zero =>
        intro _
        rw [Nat.cast_zero, zero_mul, add_zero]
        exact JoinedIn.refl (hmem o (anchor_down H N ⟨o, ho, Or.inl rfl⟩))
      | succ i ihi =>
        intro hi
        exact ((ihi (by omega)).trans (cross i (by omega))).trans (exc ⟨i, hi⟩)
    intro i hi b
    cases b with
    | false =>
      rw [Bool.cond_false, add_zero]
      exact reach i hi
    | true =>
      rw [Bool.cond_true, ← add_assoc]
      exact (reach i hi).trans (cross i hi)

end Blocks

/-! ### Properties of the interval factorization -/

section First

variable (H : Type) [Group H] [Fintype H] [DecidableEq H]

omit [DecidableEq H] in
theorem exists_chain_path (M : ℕ) :
    ∃ (L : ℝ) (a : ℝ → H → ℝ) (s : H → ℝ → ℝ), 0 < L ∧ Continuous a ∧ (∀ h, Continuous (s h)) ∧
      a 0 = 0 ∧ (∀ t, t ∈ Icc 0 L → a t ∈ Star H) ∧ (∀ h, s h 0 = 0) ∧
      (∀ h t, s h t ∈ Icc 0 L) ∧ s 1 1 = L ∧ (∀ z ∈ Star H, ∃ t ∈ Icc 0 L, a t = z) ∧
      ∀ h t, dist (rot h (a (s 1 t))) (a (s h t)) ≤ 1 / (M + 1 : ℕ) := by
  classical
  set N := M + 1 with hN
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  set n : H → ℕ := update (fun _ ↦ M) 1 N with hn
  have hn1 : n 1 = N := by simp [hn]
  have hnh : ∀ h : H, h ≠ 1 → n h = M := fun h hh ↦ by simp [hn, hh]
  have hsubN : Sub H N M N 0 := by simpa using sub_copy H N M (Nat.zero_le _)
  have hm := move H N (fun h : H ↦ h⁻¹) M n 1 0 0
    (fun h hh ↦ by
      rw [hnh h hh]
      exact ⟨0, sub_self_zero H N M, Or.inl rfl⟩)
    (by rw [hn1]; exact sub_self_zero H N N) _ le_rfl true
  rw [Bool.cond_true, ← len_succ, zero_add] at hm
  set γ := hm.somePath with hγ
  have hmem : ∀ t : ℝ, γ.extend t ∈ Sync H N (fun h : H ↦ h⁻¹) n := by
    intro t
    exact hm.somePath_mem (projIcc 0 1 zero_le_one t)
  have h0 : γ.extend 0 = 0 := by
    rw [γ.extend_zero]
    exact update_eq_self (1 : H) (0 : H → ℝ)
  have h1 : γ.extend 1 = update (0 : H → ℝ) 1 (len H N) := γ.extend_one
  have hLN : ∀ h t, γ.extend t h ∈ Icc 0 (len H N) := by
    intro h t
    have := (hmem t).1 h
    by_cases hh : h = 1
    · rw [hh, hn1] at this
      rwa [hh]
    · rw [hnh h hh] at this
      exact ⟨this.1, this.2.trans (by simpa using hsubN.2.1)⟩
  have hLpos : 0 < len H N := by
    have hc : (1 : ℝ) ≤ Fintype.card H := by
      exact_mod_cast Fintype.card_pos_iff.2 ⟨(1 : H)⟩
    have hL := len_nonneg H M
    rw [hN, len_succ]
    nlinarith
  refine ⟨len H N, W H N N, fun h t ↦ γ.extend t h, hLpos, continuous_W H N N,
    fun h ↦ (continuous_apply h).comp γ.continuous_extend, W_support H N N 0 (Or.inl le_rfl),
    ?_, fun h ↦ by simp only [h0, Pi.zero_apply], hLN, by simp only [h1, update_self], ?_, ?_⟩
  · intro t ht
    obtain ⟨a, r, hr0, hr1, he⟩ := W_form H N N t ht
    rw [he]
    exact single_mem a hr0 (by rwa [div_self hN0] at hr1)
  · intro z hz
    obtain ⟨a, ha⟩ := star_eq_single hz
    have hza := hz.1 a
    set i := (arm H).symm a with hi
    have hθ : z a ∈ Icc (0 : ℝ) 2 := ⟨hza.1, by linarith [hza.2]⟩
    refine ⟨(i : ℕ) * (len H M + 2) + len H M + z a, ?_, ?_⟩
    · have hL := len_nonneg H M
      have hP : (0 : ℝ) ≤ len H M + 2 := by linarith
      have hic : ((i : ℕ) : ℝ) + 1 ≤ Fintype.card H := by exact_mod_cast i.isLt
      have := mul_le_mul_of_nonneg_right hic hP
      have h0 : (0 : ℝ) ≤ (i : ℕ) * (len H M + 2) := mul_nonneg (Nat.cast_nonneg _) hP
      rw [hN, len_succ]
      exact ⟨by linarith [hza.1], by linarith [hza.2]⟩
    · rw [W_exc H N M i hθ, ← hN, div_self hN0, tent_up hza.1 hza.2, ← Pi.single_smul,
        smul_eq_mul, mul_one, hi, Equiv.apply_symm_apply, ← ha]
  · intro h t
    by_cases hh : h = 1
    · subst hh
      rw [rot_one, dist_self]
      positivity
    have hd := (hmem t).2 1 h
    have hsh : γ.extend t h ∈ Icc 0 (len H M) := by
      have := (hmem t).1 h
      rwa [hnh h hh] at this
    have hW : W H N N (γ.extend t h) = W H N M (γ.extend t h) := by
      simpa using hsubN.2.2 _ hsh
    simp only [hn1, hnh h hh, inv_one, rot_one, ← hW] at hd
    change dist (rot h (W H N N (γ.extend t 1))) (W H N N (γ.extend t h)) ≤ _
    refine le_trans ?_ hd
    have := dist_rot_le h (W H N N (γ.extend t 1)) (rot h⁻¹ (W H N N (γ.extend t h)))
    rwa [rot_rot, mul_inv_cancel, rot_one] at this

end First

/-! ### Equivariant maps between stars -/

section Maps

variable {F H : Type} [Group F] [Fintype F] [DecidableEq F] [Group H] [Fintype H] [DecidableEq H]

/-- The equivariant map of stars which is `P` on the arm of the identity. -/
def starMap (q : F →* H) (P : ℝ → H → ℝ) (x : F → ℝ) : H → ℝ :=
  ∑ u, rot (q u) (P (x u))

omit [DecidableEq F] [Fintype H] [DecidableEq H] in
theorem continuous_starMap (q : F →* H) {P : ℝ → H → ℝ} (hP : Continuous P) :
    Continuous (starMap q P) :=
  continuous_finsetSum _ fun u _ ↦ (continuous_rot _).comp (hP.comp (continuous_apply u))

omit [Fintype H] [DecidableEq H] in
theorem starMap_single (q : F →* H) {P : ℝ → H → ℝ} (h0 : P 0 = 0) (u : F) (t : ℝ) :
    starMap q P (Pi.single u t) = rot (q u) (P t) := by
  rw [starMap, Finset.sum_eq_single u]
  · rw [Pi.single_eq_same]
  · intro v _ hv
    rw [Pi.single_apply, ite_eq_right hv, h0, rot_zero]
  · simp

omit [DecidableEq F] [Fintype H] [DecidableEq H] in
theorem starMap_rot (q : F →* H) (P : ℝ → H → ℝ) (g : F) (x : F → ℝ) :
    starMap q P (rot g x) = rot (q g) (starMap q P x) := by
  have e : rot (q g) (starMap q P x) = ∑ v, rot (q g) (rot (q v) (P (x v))) := by
    funext h
    simp only [starMap, rot, Finset.sum_apply]
  rw [e, starMap]
  refine (Fintype.sum_equiv (Equiv.mulLeft g) _ _ fun v ↦ ?_).symm
  have hv : rot g x (g * v) = x v := by simp [rot]
  rw [rot_rot, Equiv.coe_mulLeft, map_mul, hv]

omit [Fintype H] [DecidableEq H] [DecidableEq F] in
theorem mapsTo_starMap (q : F →* H) {P : ℝ → H → ℝ} (h0 : P 0 = 0)
    (hP : ∀ t ∈ Icc (0 : ℝ) 1, P t ∈ Star H) : MapsTo (starMap q P) (Star F) (Star H) := by
  classical
  intro x hx
  obtain ⟨u, hu⟩ := star_eq_single hx
  rw [hu, starMap_single q h0]
  exact rot_mem _ (hP _ (hx.1 u))

omit [Fintype H] [DecidableEq H] [DecidableEq F] in
theorem surjOn_starMap (q : F →* H) {P : ℝ → H → ℝ} (h0 : P 0 = 0)
    (hP : ∀ z ∈ Star H, ∃ t ∈ Icc (0 : ℝ) 1, P t = z) :
    SurjOn (starMap q P) (Star F) (Star H) := by
  classical
  intro z hz
  obtain ⟨t, ht, rfl⟩ := hP z hz
  refine ⟨Pi.single 1 t, single_mem 1 ht.1 ht.2, ?_⟩
  rw [starMap_single q h0, map_one, rot_one]

omit [DecidableEq F] [DecidableEq H] [Fintype F] in
theorem bond_chain [Finite F] (q : F →* H) {η : ℝ} (hη : 0 < η) :
    ∃ f : (F → ℝ) → (H → ℝ), Continuous f ∧ MapsTo f (Star F) (Star H) ∧
      SurjOn f (Star F) (Star H) ∧ (∀ g x, f (rot g x) = rot (q g) (f x)) ∧
      ∃ b : (F → ℝ) → ℝ, Continuous b ∧ MapsTo b (Star F) (Icc 0 1) ∧
        SurjOn b (Star F) (Icc 0 1) ∧
        ∀ x ∈ Star F, ∀ y ∈ Star F, b x = b y → dist (f x) (f y) < η := by
  classical
  have := Fintype.ofFinite F
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt (half_pos hη)
  obtain ⟨L, a, s, hL, ha, hs, ha0, haS, hs0, hsL, hs1, hsur, hd⟩ := exists_chain_path H M
  set P : ℝ → H → ℝ := fun t ↦ a (s 1 t) with hP
  have hPc : Continuous P := ha.comp (hs 1)
  have hP0 : P 0 = 0 := by simp only [hP, hs0, ha0]
  have hivt : ∀ v ∈ Icc 0 L, ∃ t ∈ Icc (0 : ℝ) 1, s 1 t = v := by
    intro v hv
    have h := intermediate_value_Icc zero_le_one (hs 1).continuousOn
    rw [hs0, hs1] at h
    exact h hv
  set b : (F → ℝ) → ℝ := fun x ↦ (∑ u, s (q u) (x u)) / L with hb
  have hbs : ∀ u t, b (Pi.single u t) = s (q u) t / L := by
    intro u t
    simp only [hb]
    rw [Finset.sum_eq_single u]
    · rw [Pi.single_eq_same]
    · intro v _ hv
      rw [Pi.single_apply, ite_eq_right hv, hs0]
    · simp
  refine ⟨starMap q P, continuous_starMap q hPc,
    mapsTo_starMap q hP0 (fun t _ ↦ haS _ (hsL _ _)),
    surjOn_starMap q hP0 (fun z hz ↦ ?_), starMap_rot q P, b, ?_, ?_, ?_, ?_⟩
  · obtain ⟨v, hv, rfl⟩ := hsur z hz
    obtain ⟨t, ht, rfl⟩ := hivt v hv
    exact ⟨t, ht, rfl⟩
  · exact (continuous_finsetSum _ fun u _ ↦ (hs _).comp (continuous_apply u)).div_const L
  · intro x hx
    obtain ⟨u, hu⟩ := star_eq_single hx
    rw [hu, hbs]
    exact ⟨div_nonneg (hsL _ _).1 hL.le, (div_le_one hL).2 (hsL _ _).2⟩
  · intro v hv
    have hvL : v * L ∈ Icc 0 L := ⟨mul_nonneg hv.1 hL.le, mul_le_of_le_one_left hL.le hv.2⟩
    obtain ⟨t, ht, he⟩ := hivt _ hvL
    refine ⟨Pi.single 1 t, single_mem 1 ht.1 ht.2, ?_⟩
    rw [hbs, map_one, he, mul_div_cancel_right₀ _ hL.ne']
  · have key : ∀ x ∈ Star F, dist (starMap q P x) (a (b x * L)) ≤ 1 / (M + 1 : ℕ) := by
      intro x hx
      obtain ⟨u, hu⟩ := star_eq_single hx
      rw [hu, starMap_single q hP0, hbs, div_mul_cancel₀ _ hL.ne']
      exact hd (q u) (x u)
    intro x hx y hy he
    have h1 := key x hx
    have h2 := key y hy
    rw [he, dist_comm] at h1
    rw [dist_comm] at h2
    have h3 := dist_triangle_left (starMap q P x) (starMap q P y) (a (b y * L))
    have h4 : (1 : ℝ) / (M + 1 : ℕ) < η / 2 := by simpa using hM
    rw [dist_comm] at h1
    rw [dist_comm] at h2
    rw [dist_comm (a _), dist_comm (a _)] at h3
    linarith

end Maps

/-! ### The tours -/

section Tours

variable (H : Type) [Group H] [Fintype H] [DecidableEq H]

/-- The arm visited by the `K`-th excursion. -/
def armOf (K : ℕ) : H := arm H ⟨K % Fintype.card H, Nat.mod_lt _ Fintype.card_pos⟩

/-- Two tours of the substar of radius `j / m`, for `j = 1, …, m`. -/
def tours (m : ℕ) (t : ℝ) : H → ℝ :=
  ∑ K ∈ Finset.range (2 * Fintype.card H * m),
    tent (t - (2 * K + 1)) •
      Pi.single (armOf H K) (((K / (2 * Fintype.card H) : ℕ) + 1 : ℝ) / m)

theorem continuous_tours (m : ℕ) : Continuous (tours H m) :=
  continuous_finsetSum _ fun _ _ ↦ (continuous_tent.comp (by fun_prop)).smul continuous_const

theorem tours_eval (m : ℕ) {K : ℕ} (hK : K < 2 * Fintype.card H * m) {θ : ℝ}
    (hθ : θ ∈ Icc (0 : ℝ) 2) :
    tours H m (2 * K + θ) = Pi.single (armOf H K)
      (tent (θ - 1) * ((((K / (2 * Fintype.card H) : ℕ)) + 1 : ℝ) / m)) := by
  rw [tours, Finset.sum_eq_single K]
  · rw [← Pi.single_smul, smul_eq_mul]
    congr 3
    ring
  · intro J _ hJ
    rw [show tent (2 * (K : ℝ) + θ - (2 * J + 1)) = 0 from ?_, zero_smul]
    rcases lt_or_gt_of_ne hJ with h | h
    · have : (J : ℝ) + 1 ≤ K := by exact_mod_cast h
      exact tent_right (by linarith [hθ.1])
    · have : (K : ℝ) + 1 ≤ J := by exact_mod_cast h
      exact tent_left (by linarith [hθ.2])
  · intro h
    exact absurd (Finset.mem_range.2 hK) h

omit [DecidableEq H] in
theorem tours_split (m : ℕ) (hm : 0 < m) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) (2 * (2 * Fintype.card H * m : ℕ))) :
    ∃ θ ∈ Icc (0 : ℝ) 2,
      t = 2 * (min (2 * Fintype.card H * m - 1) ⌊t / 2⌋₊ : ℕ) + θ := by
  classical
  set T := 2 * Fintype.card H * m with hT
  have hT0 : 0 < T := by
    have : 0 < Fintype.card H := Fintype.card_pos
    positivity
  have h1 : (⌊t / 2⌋₊ : ℝ) ≤ t / 2 := Nat.floor_le (by linarith [ht.1])
  have h2 : t / 2 < ⌊t / 2⌋₊ + 1 := Nat.lt_floor_add_one _
  refine ⟨t - 2 * (min (T - 1) ⌊t / 2⌋₊ : ℕ), ⟨?_, ?_⟩, by ring⟩
  · have : ((min (T - 1) ⌊t / 2⌋₊ : ℕ) : ℝ) ≤ ⌊t / 2⌋₊ := by exact_mod_cast min_le_right _ _
    linarith
  · rcases le_total (T - 1) ⌊t / 2⌋₊ with h | h
    · rw [min_eq_left h, Nat.cast_sub hT0, Nat.cast_one]
      linarith [ht.2]
    · rw [min_eq_right h]
      linarith

theorem tours_zero (m : ℕ) : tours H m 0 = 0 := by
  refine Finset.sum_eq_zero fun K _ ↦ ?_
  rw [tent_left (by have := K.cast_nonneg (α := ℝ); linarith), zero_smul]

omit [DecidableEq H] [Group H] in
theorem tours_radius (m : ℕ) (hm : 0 < m) {K : ℕ} (hK : K < 2 * Fintype.card H * m) :
    (((K / (2 * Fintype.card H) : ℕ)) + 1 : ℝ) / m ≤ 1 := by
  classical
  rw [div_le_one (by exact_mod_cast hm)]
  exact_mod_cast Nat.div_lt_of_lt_mul hK

/-- The value of the tours at time `t`. -/
theorem tours_form (m : ℕ) (hm : 0 < m) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) (2 * (2 * Fintype.card H * m : ℕ))) :
    ∃ a : H, ∃ r : ℝ, 0 ≤ r ∧
      r ≤ ((((min (2 * Fintype.card H * m - 1) ⌊t / 2⌋₊) / (2 * Fintype.card H) : ℕ)) + 1 : ℝ) / m ∧
      r ≤ 1 ∧ tours H m t = Pi.single a r := by
  obtain ⟨θ, hθ, he⟩ := tours_split H m hm ht
  set K := min (2 * Fintype.card H * m - 1) ⌊t / 2⌋₊ with hK
  have hKT : K < 2 * Fintype.card H * m := by
    have : 0 < 2 * Fintype.card H * m := by
      have : 0 < Fintype.card H := Fintype.card_pos
      positivity
    omega
  have h1 : tent (θ - 1) * ((((K / (2 * Fintype.card H) : ℕ)) + 1 : ℝ) / m) ≤
      (((K / (2 * Fintype.card H) : ℕ)) + 1 : ℝ) / m :=
    mul_le_of_le_one_left (by positivity) (tent_le_one _)
  refine ⟨armOf H K, _, mul_nonneg (tent_nonneg _) (by positivity), h1,
    h1.trans (tours_radius H m hm hKT), ?_⟩
  rw [he, tours_eval H m hKT hθ]

theorem tours_surj (m : ℕ) (hm : 0 < m) (z : H → ℝ) (hz : z ∈ Star H) :
    ∃ t ∈ Icc (0 : ℝ) (2 * (2 * Fintype.card H * m : ℕ)), tours H m t = z := by
  obtain ⟨a, ha⟩ := star_eq_single hz
  have hza := hz.1 a
  obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
  set i := (arm H).symm a with hi
  set K := i.val + 2 * Fintype.card H * m' with hK
  have hn : 0 < Fintype.card H := Fintype.card_pos
  have hiK := i.isLt
  have hKT : K < 2 * Fintype.card H * (m' + 1) := by
    rw [Nat.mul_add, hK]
    omega
  have hθ : z a ∈ Icc (0 : ℝ) 2 := ⟨hza.1, by linarith [hza.2]⟩
  refine ⟨2 * K + z a, ⟨by have := hza.1; positivity, ?_⟩, ?_⟩
  · have : (K : ℝ) + 1 ≤ (2 * Fintype.card H * (m' + 1) : ℕ) := by exact_mod_cast hKT
    linarith [hza.2]
  · have h1 : K / (2 * Fintype.card H) = m' := by
      rw [hK, Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega), zero_add]
    have h2 : armOf H K = a := by
      have : K % Fintype.card H = i.val := by
        rw [hK, mul_comm 2, mul_assoc, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hiK]
      simp only [armOf, this, Fin.eta, hi, Equiv.apply_symm_apply]
    rw [tours_eval H _ hKT hθ, h1, h2, tent_up hza.1 hza.2]
    rw [show ((m' : ℝ) + 1) / ((m' + 1 : ℕ) : ℝ) = 1 by
      push_cast
      exact div_self (by positivity), mul_one, ← ha]

theorem tours_return (m : ℕ) (hm : 0 < m) {t1 t2 : ℝ} (h1 : 0 ≤ t1) (h12 : t1 ≤ t2)
    (h2 : t2 ≤ 2 * (2 * Fintype.card H * m : ℕ)) (h : H) :
    ∃ α β : ℝ, 0 ≤ α ∧ α ≤ β ∧ β ≤ t2 ∧ dist (tours H m α) (tours H m t2) ≤ 1 / m ∧
      dist (tours H m β) (rot h (tours H m t1)) ≤ 1 / m := by
  have ht1 : t1 ∈ Icc (0 : ℝ) (2 * (2 * Fintype.card H * m : ℕ)) := ⟨h1, h12.trans h2⟩
  have ht2 : t2 ∈ Icc (0 : ℝ) (2 * (2 * Fintype.card H * m : ℕ)) := ⟨h1.trans h12, h2⟩
  obtain ⟨a1, r1, r10, r1b, -, e1⟩ := tours_form H m hm ht1
  obtain ⟨a2, r2, r20, r2b, -, e2⟩ := tours_form H m hm ht2
  set n := Fintype.card H with hn
  have hn0 : 0 < n := Fintype.card_pos
  set K1 := min (2 * n * m - 1) ⌊t1 / 2⌋₊ with hK1
  set K2 := min (2 * n * m - 1) ⌊t2 / 2⌋₊ with hK2
  have hK12 : K1 ≤ K2 := min_le_min le_rfl (Nat.floor_le_floor (by linarith))
  set j := K2 / (2 * n) with hj
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have r1j : r1 ≤ ((j : ℝ) + 1) / m := by
    refine r1b.trans ?_
    gcongr
    exact_mod_cast Nat.div_le_div_right hK12
  have r2j : r2 ≤ ((j : ℝ) + 1) / m := r2b
  rw [e1, e2, rot_single]
  rcases Nat.eq_zero_or_pos j with hj0 | hj0
  · rw [hj0, Nat.cast_zero, zero_add] at r1j r2j
    refine ⟨0, 0, le_rfl, le_rfl, h1.trans h12, ?_, ?_⟩
    · rw [tours_zero, ← Pi.single_zero a2]
      refine dist_single_le _ _ (by simp) (by rwa [abs_of_nonneg r20]) fun _ ↦ ?_
      rwa [zero_sub, abs_neg, abs_of_nonneg r20]
    · rw [tours_zero, ← Pi.single_zero (h * a1)]
      refine dist_single_le _ _ (by simp) (by rwa [abs_of_nonneg r10]) fun _ ↦ ?_
      rwa [zero_sub, abs_neg, abs_of_nonneg r10]
  have hj' : (0 : ℝ) < j := by exact_mod_cast hj0
  have hjm : j < m := Nat.div_lt_of_lt_mul (by
    have : 0 < 2 * n * m := by positivity
    omega)
  have hK2j : 2 * n * j ≤ K2 := Nat.mul_div_le _ _
  have hK2t : 2 * (K2 : ℝ) ≤ t2 := by
    have h3 : (K2 : ℝ) ≤ ⌊t2 / 2⌋₊ := by exact_mod_cast min_le_right _ _
    have h4 := Nat.floor_le (show 0 ≤ t2 / 2 by linarith [ht2.1])
    linarith
  obtain ⟨j', hj''⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  -- the two tours of radius `j / m`
  have hit : ∀ (c : ℕ), c ≤ 1 → ∀ (a : H) (r : ℝ), 0 ≤ r → r ≤ ((j : ℝ) + 1) / m →
      ∃ θ ∈ Icc (0 : ℝ) 2, ∃ K : ℕ, K = ((arm H).symm a).val + n * c + 2 * n * j' ∧
        K < 2 * n * m ∧ dist (tours H m (2 * K + θ)) (Pi.single a r) ≤ 1 / m := by
    intro c hc a r r0 rj
    set i := (arm H).symm a with hi
    have hiK : i.val < n := i.isLt
    set K := i.val + n * c + 2 * n * j' with hK
    have hnc : n * c ≤ n := by
      calc n * c ≤ n * 1 := Nat.mul_le_mul_left _ hc
        _ = n := mul_one _
    have hmono : 2 * n * j' + 2 * n ≤ 2 * n * m := by
      calc 2 * n * j' + 2 * n = 2 * n * j := by rw [hj'', Nat.mul_add, mul_one]
        _ ≤ 2 * n * m := Nat.mul_le_mul_left _ hjm.le
    have hKT : K < 2 * n * m := by omega
    have hdiv : K / (2 * n) = j' := by
      rw [hK, Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega), zero_add]
    have harm : armOf H K = a := by
      have : K % n = i.val := by
        rw [hK, show i.val + n * c + 2 * n * j' = i.val + n * (c + 2 * j') by ring,
          Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hiK]
      simp only [armOf, ← hn, this, Fin.eta, hi, Equiv.apply_symm_apply]
    have hR : ((j' : ℝ) + 1) / m = j / m := by
      rw [hj'']
      push_cast
      rfl
    have hR0 : (0 : ℝ) < j / m := div_pos hj' hm0
    set θ := min r (j / m) / (j / m) with hθ
    have θ0 : 0 ≤ θ := div_nonneg (le_min r0 hR0.le) hR0.le
    have θ1 : θ ≤ 1 := (div_le_one hR0).2 (min_le_right _ _)
    refine ⟨θ, ⟨θ0, by linarith⟩, K, rfl, hKT, ?_⟩
    rw [tours_eval H m hKT ⟨θ0, by linarith⟩, ← hn, hdiv, harm, hR, tent_up θ0 θ1, hθ,
      div_mul_cancel₀ _ hR0.ne']
    have hgap : |min r (j / m) - r| ≤ 1 / (m : ℝ) := by
      have he : ((j : ℝ) + 1) / m = j / m + 1 / m := by ring
      have h0 : (0 : ℝ) ≤ 1 / m := by positivity
      rw [abs_le]
      rcases le_total r (j / m) with h | h
      · rw [min_eq_left h]
        constructor <;> linarith
      · rw [min_eq_right h]
        constructor <;> linarith
    refine (dist_pi_le_iff (by positivity)).2 fun k ↦ ?_
    rw [Real.dist_eq, Pi.single_apply, Pi.single_apply]
    split_ifs
    · exact hgap
    · rw [sub_zero, abs_zero]
      positivity
  obtain ⟨θ, hθ, K, hK, -, hd⟩ := hit 0 (by omega) a2 r2 r20 r2j
  obtain ⟨θ', hθ', K', hK', -, hd'⟩ := hit 1 le_rfl (h * a1) r1 r10 r1j
  have hi1 := ((arm H).symm a2).isLt
  have hi2 := ((arm H).symm (h * a1)).isLt
  have hKK : K + 1 ≤ K' := by
    rw [hK, hK', mul_zero, mul_one]
    omega
  have hKK2 : K' + 1 ≤ K2 := by
    have : 2 * n * j = 2 * n * j' + 2 * n := by rw [hj'', Nat.mul_add, mul_one]
    rw [hK', mul_one]
    omega
  have c1 : (K : ℝ) + 1 ≤ K' := by exact_mod_cast hKK
  have c2 : (K' : ℝ) + 1 ≤ K2 := by exact_mod_cast hKK2
  refine ⟨2 * K + θ, 2 * K' + θ', ?_, by linarith [hθ.2, hθ'.1], by linarith [hθ'.2], hd, hd'⟩
  have := hθ.1
  positivity

end Tours

/-! ### Crooked maps -/

theorem crooked_near {n : ℕ} (hn : 0 < n) (w : TopologyByExample.PseudoArcChains.CrookedWalk n)
    {x : ℝ} {k : ℕ} (hk : k ≤ w.length) (h : |x * w.length - k| ≤ 1) :
    |w.normalized x - w.value k / (n : ℝ)| ≤ 1 / (n : ℝ) := by
  have hL : (0 : ℝ) < w.length := by exact_mod_cast w.length_pos hn
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hd := (w.lipschitz_normalized hn).dist_le_mul x (k / (w.length : ℝ))
  rw [w.normalized_vertex hn k hk, Real.dist_eq, Real.dist_eq] at hd
  refine hd.trans ?_
  change (w.length : ℝ) / n * |x - k / w.length| ≤ 1 / n
  have e : (w.length : ℝ) / n * |x - k / w.length| = |x * w.length - k| / n := by
    rw [show x * w.length - k = (x - k / w.length) * w.length by field_simp, abs_mul,
      abs_of_pos hL]
    ring
  rw [e]
  gcongr

theorem crooked_return {n : ℕ} (hn : 0 < n) (w : TopologyByExample.PseudoArcChains.CrookedWalk n)
    {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    ∃ v v' : ℝ, s ≤ v ∧ v ≤ v' ∧ v' ≤ t ∧ |w.normalized v - w.normalized t| ≤ 4 / (n : ℝ) ∧
      |w.normalized v' - w.normalized s| ≤ 4 / (n : ℝ) := by
  have hL : (0 : ℝ) < w.length := by exact_mod_cast w.length_pos hn
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set i := ⌊s * w.length⌋₊ with hi
  set j := ⌊t * w.length⌋₊ with hj
  have hij : i ≤ j := Nat.floor_le_floor (by gcongr)
  have hjL : j ≤ w.length := by
    apply Nat.floor_le_of_le
    exact mul_le_of_le_one_left hL.le ht
  have hfl : ∀ x : ℝ, 0 ≤ x → |x * w.length - ⌊x * w.length⌋₊| ≤ 1 := by
    intro x hx
    have h1 := Nat.floor_le (mul_nonneg hx hL.le)
    have h2 := Nat.lt_floor_add_one (x * w.length)
    rw [abs_le]
    constructor <;> linarith
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.return_levels hij hjL
  have hat : ∀ m : ℕ, i ≤ m → m ≤ w.length →
      |w.normalized (max s (m / (w.length : ℝ))) - w.value m / (n : ℝ)| ≤ 1 / (n : ℝ) := by
    intro m him hm
    apply crooked_near hn w hm
    rcases le_total s (m / (w.length : ℝ)) with h | h
    · rw [max_eq_right h, div_mul_cancel₀ _ hL.ne', _root_.sub_self, abs_zero]
      exact zero_le_one
    · rw [max_eq_left h]
      have h' : (m : ℝ) ≤ s * w.length := (div_le_iff₀ hL).1 h
      have : m = i := le_antisymm (Nat.le_floor h') him
      rw [this]
      exact hfl s hs
  have hle : ∀ m : ℕ, m ≤ j → max s (m / (w.length : ℝ)) ≤ t := by
    intro m hm
    refine max_le hst ((div_le_iff₀ hL).2 ?_)
    have h1 := Nat.floor_le (mul_nonneg (hs.trans hst) hL.le)
    have h2 : (m : ℝ) ≤ j := by exact_mod_cast hm
    linarith
  have hlev : ∀ a b : ℕ, |w.value a - w.value b| ≤ 2 →
      |(w.value a : ℝ) / n - w.value b / n| ≤ 2 / (n : ℝ) := by
    intro a b h
    rw [div_sub_div_same, abs_div, abs_of_pos hn']
    gcongr
    exact_mod_cast h
  have h4 : (4 : ℝ) / n = 1 / n + 2 / n + 1 / n := by ring
  refine ⟨max s (k / (w.length : ℝ)), max s (l / (w.length : ℝ)), le_max_left _ _,
    max_le_max le_rfl (by gcongr), hle l hlj, ?_, ?_⟩
  · have h1 := hat k hik (hkl.trans (hlj.trans hjL))
    have h2 := hlev k j hk
    have h3 := crooked_near hn w hjL (hfl t (hs.trans hst))
    rw [abs_sub_comm] at h3
    rw [h4]
    refine (abs_sub_le _ (w.value k / (n : ℝ)) _).trans ?_
    have := abs_sub_le ((w.value k : ℝ) / n) (w.value j / (n : ℝ)) (w.normalized t)
    linarith
  · have h1 := hat l (hik.trans hkl) (hlj.trans hjL)
    have h2 := hlev l i hl
    have h3 := crooked_near hn w (hij.trans hjL) (hfl s hs)
    rw [abs_sub_comm] at h3
    rw [h4]
    refine (abs_sub_le _ (w.value l / (n : ℝ)) _).trans ?_
    have := abs_sub_le ((w.value l : ℝ) / n) (w.value i / (n : ℝ)) (w.normalized s)
    linarith

/-- `v` and `w` lie in this order on the arc from `x` to `y`. -/
def Arc {F : Type} (x y v w : F → ℝ) : Prop :=
  ∀ C ⊆ Star F, IsPreconnected C → (x ∈ C → y ∈ C → v ∈ C ∧ w ∈ C) ∧ (x ∈ C → w ∈ C → v ∈ C)

section Crooked

variable {F H : Type} [Group F] [Fintype F] [DecidableEq F] [Group H] [Fintype H] [DecidableEq H]

omit [Group F] [Fintype F] in
theorem arc_same (g : F) {a v w c : ℝ} (ha : 0 ≤ a) (hav : a ≤ v) (hvw : v ≤ w) (hwc : w ≤ c) :
    Arc (F := F) (Pi.single g a) (Pi.single g c) (Pi.single g v) (Pi.single g w) := by
  intro C hC hCp
  refine ⟨fun hx hy ↦ ⟨?_, ?_⟩, fun hx hw ↦ ?_⟩
  · exact mem_between hCp hC g ha hav (hvw.trans hwc) hx hy
  · exact mem_between hCp hC g ha (hav.trans hvw) hwc hx hy
  · exact mem_between hCp hC g ha hav hvw hx hw

omit [Group F] [Fintype F] in
theorem arc_across {g k : F} (hgk : g ≠ k) {u s v w : ℝ} (hu : 0 < u) (hv : 0 ≤ v) (hvw : v ≤ w)
    (hws : w ≤ s) :
    Arc (F := F) (Pi.single g u) (Pi.single k s) (Pi.single k v) (Pi.single k w) := by
  intro C hC hCp
  refine ⟨fun hx hy ↦ ⟨?_, ?_⟩, fun hx hw ↦ ?_⟩
  · exact mem_across hCp hC hgk hu hv (hvw.trans hws) hx hy
  · exact mem_across hCp hC hgk hu (hv.trans hvw) hws hx hy
  · exact mem_across hCp hC hgk hu hv hvw hx hw

omit [DecidableEq F] [DecidableEq H] [Fintype F] in
theorem bond_crooked [Finite F] (q : F →* H) {η : ℝ} (hη : 0 < η) :
    ∃ f : (F → ℝ) → (H → ℝ), Continuous f ∧ MapsTo f (Star F) (Star H) ∧
      SurjOn f (Star F) (Star H) ∧ (∀ g x, f (rot g x) = rot (q g) (f x)) ∧
      ∀ x ∈ Star F, ∀ y ∈ Star F, ∃ v ∈ Star F, ∃ w ∈ Star F,
        (Arc x y v w ∧ dist (f v) (f y) < η ∧ dist (f w) (f x) < η) ∨
          (Arc y x v w ∧ dist (f v) (f x) < η ∧ dist (f w) (f y) < η) := by
  classical
  have := Fintype.ofFinite F
  obtain ⟨m', hm'⟩ := exists_nat_one_div_lt hη
  set m := m' + 1 with hm
  have hm0 : 0 < m := Nat.succ_pos _
  have hmη : (1 : ℝ) / m < η := by simpa [hm] using hm'
  set T : ℝ := 2 * (2 * Fintype.card H * m : ℕ) with hT
  have hT0 : 0 < T := by
    have : 0 < Fintype.card H := Fintype.card_pos
    positivity
  have huc := (isCompact_Icc (a := (0 : ℝ)) (b := T)).uniformContinuousOn_of_continuous
    (continuous_tours H m).continuousOn
  obtain ⟨δ, hδ, hδ'⟩ := Metric.uniformContinuousOn_iff.1 huc (1 / m) (by positivity)
  obtain ⟨n', hn'⟩ := exists_nat_one_div_lt (show 0 < δ / (4 * T) by positivity)
  set n := n' + 1 with hn
  have hn0 : 0 < n := Nat.succ_pos _
  have hnT : T * (4 / (n : ℝ)) < δ := by
    have h1 : (1 : ℝ) / n < δ / (4 * T) := by simpa [hn] using hn'
    have h2 := mul_lt_mul_of_pos_left h1 (show 0 < 4 * T by positivity)
    rw [mul_div_cancel₀ _ (show (4 * T) ≠ 0 by positivity)] at h2
    calc T * (4 / (n : ℝ)) = 4 * T * (1 / n) := by ring
      _ < δ := h2
  set w := TopologyByExample.PseudoArcChains.crookedWalk n
  set r := w.normalized with hr
  have hrc : Continuous r := w.continuous_normalized
  have hr0 : r 0 = 0 := w.normalized_zero
  have hr1 : r 1 = 1 := w.normalized_one hn0
  have hrm : ∀ t, r t ∈ Icc (0 : ℝ) 1 := w.normalized_mem hn0
  have hrT : ∀ t, T * r t ∈ Icc (0 : ℝ) T := fun t ↦
    ⟨mul_nonneg hT0.le (hrm t).1, mul_le_of_le_one_right hT0.le (hrm t).2⟩
  set P : ℝ → H → ℝ := fun t ↦ tours H m (T * r t) with hP
  have hPc : Continuous P := (continuous_tours H m).comp (continuous_const.mul hrc)
  have hP0 : P 0 = 0 := by simp only [hP, hr0, mul_zero, tours_zero]
  have hPS : ∀ t, P t ∈ Star H := by
    intro t
    obtain ⟨a, ρ, ρ0, -, ρ1, e⟩ := tours_form H m hm0 (hrT t)
    change tours H m (T * r t) ∈ Star H
    rw [e]
    exact single_mem a ρ0 ρ1
  have hPsur : ∀ z ∈ Star H, ∃ t ∈ Icc (0 : ℝ) 1, P t = z := by
    intro z hz
    obtain ⟨τ, hτ, rfl⟩ := tours_surj H m hm0 z hz
    have h := intermediate_value_Icc zero_le_one hrc.continuousOn
    rw [hr0, hr1] at h
    obtain ⟨t, ht, he⟩ := h ⟨div_nonneg hτ.1 hT0.le, (div_le_one hT0).2 hτ.2⟩
    refine ⟨t, ht, ?_⟩
    simp only [hP, he, mul_div_cancel₀ _ hT0.ne']
  set f := starMap q P with hf
  have hfs : ∀ (g : F) (t : ℝ), f (Pi.single g t) = rot (q g) (P t) := starMap_single q hP0
  refine ⟨f, continuous_starMap q hPc, mapsTo_starMap q hP0 (fun t _ ↦ hPS t),
    surjOn_starMap q hP0 hPsur, starMap_rot q P, ?_⟩
  intro x hx y hy
  -- points on the same arm
  have same : ∀ (g : F) (a c : ℝ), 0 ≤ a → a ≤ c → c ≤ 1 →
      ∃ v ∈ Star F, ∃ v' ∈ Star F, Arc (Pi.single g a) (Pi.single g c) v v' ∧
        dist (f v) (f (Pi.single g c)) < η ∧ dist (f v') (f (Pi.single g a)) < η := by
    intro g a c ha hac hc
    obtain ⟨v, v', h1, h2, h3, h4, h5⟩ := crooked_return hn0 w ha hac hc
    have close : ∀ s t : ℝ, |r s - r t| ≤ 4 / (n : ℝ) → dist (P s) (P t) < 1 / m := by
      intro s t h
      refine hδ' _ (hrT s) _ (hrT t) ?_
      rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos hT0]
      exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left h hT0.le) hnT
    refine ⟨_, single_mem g (ha.trans h1) (h2.trans (h3.trans hc)), _,
      single_mem g (ha.trans (h1.trans h2)) (h3.trans hc), arc_same g ha h1 h2 h3, ?_, ?_⟩
    · rw [hfs, hfs]
      exact ((dist_rot_le _ _ _).trans_lt (close v c h4)).trans hmη
    · rw [hfs, hfs]
      exact ((dist_rot_le _ _ _).trans_lt (close v' a h5)).trans hmη
  have across : ∀ (g k : F) (u s : ℝ), g ≠ k → 0 < u → u ≤ 1 → 0 ≤ s → s ≤ 1 → r u ≤ r s →
      ∃ v ∈ Star F, ∃ v' ∈ Star F, Arc (Pi.single g u) (Pi.single k s) v v' ∧
        dist (f v) (f (Pi.single k s)) < η ∧ dist (f v') (f (Pi.single g u)) < η := by
    intro g k u s hgk hu hu1 hs hs1 hrus
    obtain ⟨α, β, α0, αβ, βs, d1, d2⟩ := tours_return H m hm0 (hrT u).1
      (mul_le_mul_of_nonneg_left hrus hT0.le) (hrT s).2 ((q k)⁻¹ * q g)
    have ivt : ∀ (c γ : ℝ), 0 ≤ c → 0 ≤ γ → γ ≤ T * r c → ∃ t ∈ Icc 0 c, T * r t = γ := by
      intro c γ hc γ0 γc
      have h := intermediate_value_Icc hc (continuous_const.mul hrc).continuousOn
        (f := fun t ↦ T * r t)
      simp only [hr0, mul_zero] at h
      exact h ⟨γ0, γc⟩
    obtain ⟨v', hv', ev'⟩ := ivt s β hs (α0.trans αβ) βs
    obtain ⟨v, hv, ev⟩ := ivt v' α hv'.1 α0 (by rwa [ev'])
    have hv'1 : v' ≤ 1 := hv'.2.trans hs1
    refine ⟨_, single_mem k hv.1 (hv.2.trans hv'1), _, single_mem k hv'.1 hv'1,
      arc_across hgk hu hv.1 hv.2 hv'.2, ?_, ?_⟩
    · rw [hfs, hfs]
      refine (dist_rot_le _ _ _).trans_lt (lt_of_le_of_lt ?_ hmη)
      simpa only [hP, ev] using d1
    · rw [hfs, hfs]
      have e : rot (q g) (P u) = rot (q k) (rot ((q k)⁻¹ * q g) (P u)) := by
        rw [rot_rot, mul_inv_cancel_left]
      rw [e]
      refine (dist_rot_le _ _ _).trans_lt (lt_of_le_of_lt ?_ hmη)
      simpa only [hP, ev'] using d2
  have onarm : ∀ (g : F) (u s : ℝ), 0 ≤ u → u ≤ 1 → 0 ≤ s → s ≤ 1 →
      x = Pi.single g u → y = Pi.single g s → ∃ v ∈ Star F, ∃ w ∈ Star F,
        (Arc x y v w ∧ dist (f v) (f y) < η ∧ dist (f w) (f x) < η) ∨
          (Arc y x v w ∧ dist (f v) (f x) < η ∧ dist (f w) (f y) < η) := by
    intro g u s hu hu1 hs hs1 ex ey
    rw [ex, ey]
    rcases le_total u s with h | h
    · obtain ⟨v, hv, v', hv', h'⟩ := same g u s hu h hs1
      exact ⟨v, hv, v', hv', Or.inl h'⟩
    · obtain ⟨v, hv, v', hv', h'⟩ := same g s u hs h hu1
      exact ⟨v, hv, v', hv', Or.inr h'⟩
  obtain ⟨g, ex⟩ := star_eq_single hx
  obtain ⟨k, ey⟩ := star_eq_single hy
  have hu := hx.1 g
  have hs := hy.1 k
  by_cases hgk : g = k
  · subst hgk
    exact onarm g _ _ hu.1 hu.2 hs.1 hs.2 ex ey
  rcases hu.1.eq_or_lt with hu0 | hu0
  · refine onarm k 0 _ le_rfl zero_le_one hs.1 hs.2 ?_ ey
    rw [ex, ← hu0, Pi.single_zero, Pi.single_zero]
  rcases hs.1.eq_or_lt with hs0 | hs0
  · refine onarm g _ 0 hu.1 hu.2 le_rfl zero_le_one ex ?_
    rw [ey, ← hs0, Pi.single_zero, Pi.single_zero]
  rw [ex, ey]
  rcases le_total (r (x g)) (r (y k)) with h | h
  · obtain ⟨v, hv, v', hv', h'⟩ := across g k _ _ hgk hu0 hu.2 hs.1 hs.2 h
    exact ⟨v, hv, v', hv', Or.inl h'⟩
  · obtain ⟨v, hv, v', hv', h'⟩ := across k g _ _ (Ne.symm hgk) hs0 hs.2 hu.1 hu.2 h
    exact ⟨v, hv, v', hv', Or.inr h'⟩

end Crooked

/-! ### The inverse limit -/

section Limit

variable (H : ℕ → Type) [∀ n, Group (H n)] [∀ n, Fintype (H n)]
  (q : ∀ n, H (n + 1) →* H n)

/-- Continuous functions on pairs of points of a star which vanish on the diagonal. -/
def Gauge (n : ℕ) : Type :=
  {D : (H n → ℝ) → (H n → ℝ) → ℝ //
    Continuous (fun p : (H n → ℝ) × (H n → ℝ) ↦ D p.1 p.2) ∧ ∀ x, D x x = 0}

/-- The requirements on the `n`-th bonding map. -/
def Bond (n : ℕ) (D : (H n → ℝ) → (H n → ℝ) → ℝ) (f : (H (n + 1) → ℝ) → (H n → ℝ)) : Prop :=
  Continuous f ∧ MapsTo f (Star (H (n + 1))) (Star (H n)) ∧
    SurjOn f (Star (H (n + 1))) (Star (H n)) ∧ (∀ g x, f (rot g x) = rot (q n g) (f x)) ∧
    (Even n → ∃ b : (H (n + 1) → ℝ) → ℝ, Continuous b ∧ MapsTo b (Star (H (n + 1))) (Icc 0 1) ∧
      SurjOn b (Star (H (n + 1))) (Icc 0 1) ∧
      ∀ x ∈ Star (H (n + 1)), ∀ y ∈ Star (H (n + 1)), b x = b y → D (f x) (f y) < (1 / 2) ^ n) ∧
    (Odd n → ∀ x ∈ Star (H (n + 1)), ∀ y ∈ Star (H (n + 1)),
      ∃ v ∈ Star (H (n + 1)), ∃ w ∈ Star (H (n + 1)),
        (Arc x y v w ∧ D (f v) (f y) < (1 / 2) ^ n ∧ D (f w) (f x) < (1 / 2) ^ n) ∨
          (Arc y x v w ∧ D (f v) (f x) < (1 / 2) ^ n ∧ D (f w) (f y) < (1 / 2) ^ n))

omit [∀ n, Fintype (H n)] in
theorem exists_bond [∀ n, Finite (H n)] (n : ℕ) (D : Gauge H n) : ∃ f, Bond H q n D.val f := by
  classical
  have := Fintype.ofFinite (H n)
  have := Fintype.ofFinite (H (n + 1))
  have hc : IsCompact (Star (H n) ×ˢ Star (H n)) := isCompact_star.prod isCompact_star
  have huc := hc.uniformContinuousOn_of_continuous D.property.1.continuousOn
  obtain ⟨η, hη, h⟩ := Metric.uniformContinuousOn_iff.1 huc ((1 / 2) ^ n) (by positivity)
  have ctl : ∀ x ∈ Star (H n), ∀ y ∈ Star (H n), dist x y < η → D.val x y < (1 / 2) ^ n := by
    intro x hx y hy hxy
    have := h (x, y) ⟨hx, hy⟩ (y, y) ⟨hy, hy⟩ (by
      rw [Prod.dist_eq, dist_self]
      exact max_lt hxy hη)
    rw [D.property.2, Real.dist_eq, sub_zero] at this
    exact (le_abs_self _).trans_lt this
  rcases Nat.even_or_odd n with hn | hn
  · obtain ⟨f, h1, h2, h3, h4, b, b1, b2, b3, b4⟩ := bond_chain (q n) hη
    exact ⟨f, h1, h2, h3, h4, fun _ ↦ ⟨b, b1, b2, b3, fun x hx y hy e ↦
      ctl _ (h2 hx) _ (h2 hy) (b4 x hx y hy e)⟩, fun ho ↦ absurd hn (Nat.not_even_iff_odd.2 ho)⟩
  · obtain ⟨f, h1, h2, h3, h4, h5⟩ := bond_crooked (q n) hη
    refine ⟨f, h1, h2, h3, h4, fun he ↦ absurd he (Nat.not_even_iff_odd.2 hn), fun _ x hx y hy ↦ ?_⟩
    obtain ⟨v, hv, w, hw, h'⟩ := h5 x hx y hy
    refine ⟨v, hv, w, hw, h'.imp ?_ ?_⟩
    · exact fun ⟨a, d1, d2⟩ ↦ ⟨a, ctl _ (h2 hv) _ (h2 hy) d1, ctl _ (h2 hw) _ (h2 hx) d2⟩
    · exact fun ⟨a, d1, d2⟩ ↦ ⟨a, ctl _ (h2 hv) _ (h2 hx) d1, ctl _ (h2 hw) _ (h2 hy) d2⟩

/-- The gauge measuring the images of two points of the `n`-th star in all earlier stars. -/
def gauge : ∀ n, Gauge H n
  | 0 => ⟨dist, continuous_dist, dist_self⟩
  | n + 1 =>
    let f := (exists_bond H q n (gauge n)).choose
    have hf : Continuous f := (exists_bond H q n (gauge n)).choose_spec.1
    ⟨fun x y ↦ (gauge n).val (f x) (f y) + dist x y,
      ((gauge n).property.1.comp ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd))).add
        continuous_dist,
      fun x ↦ by
        change (gauge n).val (f x) (f x) + dist x x = 0
        rw [(gauge n).property.2, dist_self, add_zero]⟩

/-- The bonding maps. -/
def bond (n : ℕ) : (H (n + 1) → ℝ) → (H n → ℝ) := (exists_bond H q n (gauge H q n)).choose

theorem bond_spec (n : ℕ) : Bond H q n (gauge H q n).val (bond H q n) :=
  (exists_bond H q n (gauge H q n)).choose_spec

theorem gauge_succ (n : ℕ) (x y : H (n + 1) → ℝ) :
    (gauge H q (n + 1)).val x y = (gauge H q n).val (bond H q n x) (bond H q n y) + dist x y := rfl

/-- The inverse limit of the stars. -/
def Lim : Set (∀ n, H n → ℝ) :=
  {x | (∀ n, x n ∈ Star (H n)) ∧ ∀ n, bond H q n (x (n + 1)) = x n}

theorem gauge_bound (x y : Lim H q) (n : ℕ) :
    0 ≤ (gauge H q n).val (x.val n) (y.val n) ∧
      ∀ i ≤ n, dist (x.val i) (y.val i) ≤ (gauge H q n).val (x.val n) (y.val n) := by
  induction n with
  | zero =>
    refine ⟨dist_nonneg, fun i hi ↦ ?_⟩
    obtain rfl : i = 0 := by omega
    exact le_rfl
  | succ n ih =>
    rw [gauge_succ, x.property.2 n, y.property.2 n]
    refine ⟨add_nonneg ih.1 dist_nonneg, fun i hi ↦ ?_⟩
    rcases Nat.le_succ_iff.1 hi with h | h
    · exact (ih.2 i h).trans (le_add_of_nonneg_right dist_nonneg)
    · subst h
      exact le_add_of_nonneg_left ih.1

theorem isClosed_bonds (s : Set ℕ) :
    IsClosed {x : ∀ n, H n → ℝ | (∀ n, x n ∈ Star (H n)) ∧
      ∀ n ∈ s, bond H q n (x (n + 1)) = x n} := by
  have e : {x : ∀ n, H n → ℝ | (∀ n, x n ∈ Star (H n)) ∧ ∀ n ∈ s, bond H q n (x (n + 1)) = x n} =
      (⋂ n, (fun x : ∀ n, H n → ℝ ↦ x n) ⁻¹' Star (H n)) ∩
        ⋂ n ∈ s, {x | bond H q n (x (n + 1)) = x n} := by
    ext x
    simp
  rw [e]
  refine (isClosed_iInter fun n ↦ isClosed_star.preimage (continuous_apply n)).inter
    (isClosed_biInter fun n _ ↦ isClosed_eq ?_ (continuous_apply n))
  exact (bond_spec H q n).1.comp (continuous_apply (n + 1))

theorem isCompact_lim : IsCompact (Lim H q) := by
  have h : IsClosed (Lim H q) := by simpa [Lim] using isClosed_bonds H q univ
  exact (isCompact_univ_pi fun n ↦ isCompact_star (H := H n)).of_isClosed_subset h
    fun x hx n _ ↦ hx.1 n

instance : CompactSpace (Lim H q) := isCompact_iff_compactSpace.mp (isCompact_lim H q)

theorem exists_below (n : ℕ) : ∀ z ∈ Star (H n), ∃ x : ∀ m, H m → ℝ,
    (∀ m, x m ∈ Star (H m)) ∧ x n = z ∧ ∀ k < n, bond H q k (x (k + 1)) = x k := by
  have zero : ∀ m, (0 : H m → ℝ) ∈ Star (H m) := fun m ↦
    ⟨fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩
  induction n with
  | zero =>
    intro z hz
    refine ⟨update (fun _ ↦ 0) 0 z, fun m ↦ ?_, update_self .., fun k hk ↦ by omega⟩
    by_cases h : m = 0
    · subst h
      rwa [update_self]
    · rw [update_of_ne h]
      exact zero m
  | succ n ih =>
    intro z hz
    obtain ⟨x, hx, hxn, hb⟩ := ih _ ((bond_spec H q n).2.1 hz)
    refine ⟨update x (n + 1) z, fun m ↦ ?_, update_self .., fun k hk ↦ ?_⟩
    · by_cases h : m = n + 1
      · subst h
        rwa [update_self]
      · rw [update_of_ne h]
        exact hx m
    · rw [update_of_ne (show k ≠ n + 1 by omega)]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with h | h
      · rw [update_of_ne (show k + 1 ≠ n + 1 by omega)]
        exact hb k h
      · subst h
        rw [update_self, hxn]

theorem exists_above (n : ℕ) (z : H n → ℝ) (hz : z ∈ Star (H n)) (m : ℕ) (hm : n ≤ m) :
    ∃ x : ∀ m, H m → ℝ, (∀ m, x m ∈ Star (H m)) ∧ x n = z ∧
      ∀ k < m, bond H q k (x (k + 1)) = x k := by
  induction m, hm using Nat.le_induction with
  | base => exact exists_below H q n z hz
  | succ m hm ih =>
    obtain ⟨x, hx, hxn, hb⟩ := ih
    obtain ⟨w, hw, he⟩ := (bond_spec H q m).2.2.1 (hx m)
    refine ⟨update x (m + 1) w, fun l ↦ ?_, ?_, fun k hk ↦ ?_⟩
    · by_cases h : l = m + 1
      · subst h
        rwa [update_self]
      · rw [update_of_ne h]
        exact hx l
    · rwa [update_of_ne (show n ≠ m + 1 by omega)]
    · rw [update_of_ne (show k ≠ m + 1 by omega)]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with h | h
      · rw [update_of_ne (show k + 1 ≠ m + 1 by omega)]
        exact hb k h
      · subst h
        rw [update_self, he]

theorem lim_surj (n : ℕ) (z : H n → ℝ) (hz : z ∈ Star (H n)) : ∃ x : Lim H q, x.val n = z := by
  let C : ℕ → Set (∀ m, H m → ℝ) := fun m ↦
    {x | ((∀ l, x l ∈ Star (H l)) ∧ ∀ k ∈ Iio (n + m), bond H q k (x (k + 1)) = x k) ∧ x n = z}
  have hC : ∀ m, IsClosed (C m) := fun m ↦
    (isClosed_bonds H q _).inter (isClosed_eq (continuous_apply n) continuous_const)
  have h0 : IsCompact (C 0) :=
    (isCompact_univ_pi fun l ↦ isCompact_star (H := H l)).of_isClosed_subset (hC 0)
      fun x hx l _ ↦ hx.1.1 l
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
    (fun m x hx ↦ ⟨⟨hx.1.1, fun k hk ↦ hx.1.2 k (show k < n + (m + 1) by
      have : k < n + m := hk
      omega)⟩, hx.2⟩)
    (fun m ↦ by
      obtain ⟨x, hx, hxn, hb⟩ := exists_above H q n z hz (n + m) (Nat.le_add_right _ _)
      exact ⟨x, ⟨hx, hb⟩, hxn⟩) h0 hC
  rw [mem_iInter] at hx
  refine ⟨⟨x, (hx 0).1.1, fun k ↦ (hx (k + 1)).1.2 k (show k < n + (k + 1) by omega)⟩, (hx 0).2⟩

/-- Coordinates agreeing at level `n + 1` agree at level `n`. -/
theorem coord_down (x y : Lim H q) {i n : ℕ} (h : i ≤ n) (e : x.val n = y.val n) :
    x.val i = y.val i := by
  induction n, h using Nat.le_induction with
  | base => exact e
  | succ n _ ih =>
    apply ih
    rw [← x.property.2 n, ← y.property.2 n, e]

instance : Nontrivial (Lim H q) := by
  classical
  have h0 : (0 : H 0 → ℝ) ∈ Star (H 0) :=
    ⟨fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩
  obtain ⟨x, hx⟩ := lim_surj H q 0 0 h0
  obtain ⟨y, hy⟩ := lim_surj H q 0 (Pi.single 1 1) (single_mem 1 zero_le_one le_rfl)
  refine ⟨x, y, fun h ↦ ?_⟩
  have := congrFun (hx.symm.trans ((congrArg (fun z : Lim H q ↦ z.val 0) h).trans hy)) 1
  simp at this

instance : ConnectedSpace (Lim H q) := by
  have : PreconnectedSpace (Lim H q) := by
    refine preconnectedSpace_iff_clopen.2 fun U hU ↦ ?_
    by_contra hn
    rw [not_or] at hn
    have hUne : U.Nonempty := ne_empty_iff_nonempty.1 hn.1
    have hVne : Uᶜ.Nonempty := nonempty_compl.2 hn.2
    have hVc : IsClosed Uᶜ := hU.isOpen.isClosed_compl
    have hsep : ∃ n, ∀ u ∈ U, ∀ v ∈ Uᶜ, u.val n ≠ v.val n := by
      by_contra! h
      let C : ℕ → Set (Lim H q × Lim H q) := fun n ↦
        U ×ˢ Uᶜ ∩ {p | p.1.val n = p.2.val n}
      have hC : ∀ n, IsClosed (C n) := fun n ↦
        (hU.isClosed.prod hVc).inter (isClosed_eq
          (((continuous_apply n).comp continuous_subtypeVal).comp continuous_fst)
          (((continuous_apply n).comp continuous_subtypeVal).comp continuous_snd))
      obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
        (fun n p hp ↦ ⟨hp.1, coord_down H q _ _ (Nat.le_succ n) hp.2⟩)
        (fun n ↦ by
          obtain ⟨u, hu, v, hv, e⟩ := h n
          exact ⟨(u, v), ⟨hu, hv⟩, e⟩) (hC 0).isCompact hC
      rw [mem_iInter] at hp
      have : p.1 = p.2 := Subtype.ext (funext fun n ↦ (hp n).2)
      exact (hp 0).1.2 (this ▸ (hp 0).1.1)
    obtain ⟨n, hn'⟩ := hsep
    have hπ : Continuous fun x : Lim H q ↦ x.val n :=
      (continuous_apply n).comp continuous_subtypeVal
    have h1 : IsClosed ((fun x : Lim H q ↦ x.val n) '' U) :=
      (hU.isClosed.isCompact.image hπ).isClosed
    have h2 : IsClosed ((fun x : Lim H q ↦ x.val n) '' Uᶜ) := (hVc.isCompact.image hπ).isClosed
    have hcov : Star (H n) ⊆
        (fun x : Lim H q ↦ x.val n) '' U ∪ (fun x : Lim H q ↦ x.val n) '' Uᶜ := by
      intro z hz
      obtain ⟨x, hx⟩ := lim_surj H q n z hz
      by_cases h : x ∈ U
      · exact Or.inl ⟨x, h, hx⟩
      · exact Or.inr ⟨x, h, hx⟩
    obtain ⟨u, hu⟩ := hUne
    obtain ⟨v, hv⟩ := hVne
    obtain ⟨z, -, ⟨a, ha, ea⟩, ⟨b, hb, eb⟩⟩ := isPreconnected_closed_iff.1
      (isPreconnected_star (H := H n)) _ _ h1 h2 hcov ⟨_, u.property.1 n, u, hu, rfl⟩
      ⟨_, v.property.1 n, v, hv, rfl⟩
    exact hn' a ha b hb (ea.trans eb.symm)
  have : Nonempty (Lim H q) := inferInstance
  exact ⟨this⟩

theorem lim_key {A B : Set (Lim H q)} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAB : (A ∩ B).Nonempty) {x y : Lim H q} (hx : x ∈ A) (hy : y ∈ B) {n i j : ℕ}
    (hi : i ≤ n) (hj : j ≤ n) (dx : ∀ b ∈ B, (1 / 2) ^ n ≤ dist (x.val i) (b.val i))
    (dy : ∀ a ∈ A, (1 / 2) ^ n ≤ dist (y.val j) (a.val j)) {v w : H (n + 1) → ℝ}
    (harc : Arc (x.val (n + 1)) (y.val (n + 1)) v w)
    (hv : (gauge H q n).val (bond H q n v) (bond H q n (y.val (n + 1))) < (1 / 2) ^ n)
    (hw : (gauge H q n).val (bond H q n w) (bond H q n (x.val (n + 1))) < (1 / 2) ^ n) : False := by
  have hπ : Continuous fun x : Lim H q ↦ x.val (n + 1) :=
    (continuous_apply (n + 1)).comp continuous_subtypeVal
  set π := fun x : Lim H q ↦ x.val (n + 1) with hπd
  have hsub : ∀ S : Set (Lim H q), π '' S ⊆ Star (H (n + 1)) := by
    rintro S _ ⟨s, -, rfl⟩
    exact s.property.1 (n + 1)
  have hAp : IsPreconnected (π '' A) := hA.image _ hπ.continuousOn
  have hBp : IsPreconnected (π '' B) := hB.image _ hπ.continuousOn
  have hU : IsPreconnected (π '' A ∪ π '' B) := by
    obtain ⟨z, hzA, hzB⟩ := hAB
    exact hAp.union (π z) (mem_image_of_mem _ hzA) (mem_image_of_mem _ hzB) hBp
  have hvw := (harc _ (union_subset (hsub A) (hsub B)) hU).1
    (Or.inl (mem_image_of_mem π hx)) (Or.inr (mem_image_of_mem π hy))
  -- the images of a point near another one in the gauge are close in every earlier star
  have near : ∀ (b z : Lim H q) (u : H (n + 1) → ℝ), π b = u → ∀ l ≤ n,
      (gauge H q n).val (bond H q n u) (bond H q n (z.val (n + 1))) < (1 / 2) ^ n →
      dist (z.val l) (b.val l) < (1 / 2) ^ n := by
    intro b z u e l hl h
    rw [← e, hπd, b.property.2 n, z.property.2 n] at h
    rw [dist_comm]
    exact lt_of_le_of_lt ((gauge_bound H q b z n).2 l hl) h
  have hwA : w ∈ π '' A := by
    rcases hvw.2 with h | ⟨b, hb, e⟩
    · exact h
    · exact absurd (near b x w e i hi hw) (not_lt.2 (dx b hb))
  have hvA : v ∈ π '' A :=
    (harc _ (hsub A) hAp).2 (mem_image_of_mem π hx) hwA
  obtain ⟨a, ha, e⟩ := hvA
  exact absurd (near a y v e j hj hv) (not_lt.2 (dy a ha))

theorem lim_nested : HasNestedSubcontinua (Lim H q) := by
  intro A B hAc hA hBc hB hAB
  by_contra hn
  rw [not_or, not_subset, not_subset] at hn
  obtain ⟨⟨x, hxA, hxB⟩, ⟨y, hyB, hyA⟩⟩ := hn
  have sep : ∀ (S : Set (Lim H q)), IsCompact S → ∀ z ∉ S,
      ∃ i, ∃ r > (0 : ℝ), ∀ s ∈ S, r ≤ dist (z.val i) (s.val i) := by
    intro S hS z hz
    have hπ : ∀ i, Continuous fun x : Lim H q ↦ x.val i := fun i ↦
      (continuous_apply i).comp continuous_subtypeVal
    have hex : ∃ i, ∀ s ∈ S, s.val i ≠ z.val i := by
      by_contra! h
      let C : ℕ → Set (Lim H q) := fun i ↦ S ∩ {s | s.val i = z.val i}
      have hC : ∀ i, IsClosed (C i) := fun i ↦
        hS.isClosed.inter (isClosed_eq (hπ i) continuous_const)
      obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
        (fun i p hp ↦ ⟨hp.1, coord_down H q _ _ (Nat.le_succ i) hp.2⟩)
        (fun i ↦ h i) (hC 0).isCompact hC
      rw [mem_iInter] at hp
      have : p = z := Subtype.ext (funext fun i ↦ (hp i).2)
      exact hz (this ▸ (hp 0).1)
    obtain ⟨i, hi⟩ := hex
    have himg : IsClosed ((fun s : Lim H q ↦ s.val i) '' S) := (hS.image (hπ i)).isClosed
    have hzi : z.val i ∈ ((fun s : Lim H q ↦ s.val i) '' S)ᶜ := by
      rintro ⟨s, hs, e⟩
      exact hi s hs e
    obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 himg.isOpen_compl _ hzi
    refine ⟨i, r, hr, fun s hs ↦ not_lt.1 fun h ↦ ?_⟩
    exact hb (Metric.mem_ball'.2 h) ⟨s, hs, rfl⟩
  obtain ⟨i, r, hr, dx⟩ := sep B hBc x hxB
  obtain ⟨j, r', hr', dy⟩ := sep A hAc y hyA
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (lt_min hr hr') (by norm_num : (1 / 2 : ℝ) < 1)
  set n := 2 * (N + i + j) + 1 with hn
  have hodd : Odd n := ⟨N + i + j, rfl⟩
  have hsmall : (1 / 2 : ℝ) ^ n ≤ min r r' :=
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) (show N ≤ n by omega)).trans hN.le
  have dx' : ∀ b ∈ B, (1 / 2 : ℝ) ^ n ≤ dist (x.val i) (b.val i) := fun b hb ↦
    (hsmall.trans (min_le_left _ _)).trans (dx b hb)
  have dy' : ∀ a ∈ A, (1 / 2 : ℝ) ^ n ≤ dist (y.val j) (a.val j) := fun a ha ↦
    (hsmall.trans (min_le_right _ _)).trans (dy a ha)
  obtain ⟨v, -, w, -, h⟩ :=
    (bond_spec H q n).2.2.2.2.2 hodd _ (x.property.1 (n + 1)) _ (y.property.1 (n + 1))
  rcases h with ⟨harc, hv, hw⟩ | ⟨harc, hv, hw⟩
  · exact lim_key H q hA hB hAB hxA hyB (by omega) (by omega) dx' dy' harc hv hw
  · exact lim_key H q hB hA (by rwa [inter_comm]) hyB hxA (by omega) (by omega) dy' dx' harc hv hw

theorem lim_homeomorph : Nonempty (Lim H q ≃ₜ TopologyByExample.PseudoArcConstruction.Space) := by
  let : MetricSpace (Lim H q) := TopologicalSpace.metrizableSpaceMetric _
  have hmc : OpenProblems.IsMetricContinuum (Lim H q) :=
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  apply OpenProblems.TierS.Op0088.bing
  · refine ⟨hmc.1, fun K hKc hK hKn ↦ ?_⟩
    have : Nontrivial K := hKn.coe_sort
    have : CompactSpace K := isCompact_iff_compactSpace.mp hKc
    have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hK
    have hKC : OpenProblems.IsContinuum K :=
      ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
    refine ⟨hKC, fun ⟨_, A, B, Ac, Ak, An, Bc, Bk, Bn, hu⟩ ↦ ?_⟩
    have hne : (A ∩ B).Nonempty := by
      obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.1 (isPreconnected_univ (α := K)) A B
        Ac.isClosed Bc.isClosed hu.ge (by simpa using Ak.nonempty) (by simpa using Bk.nonempty)
      exact ⟨z, hz⟩
    have hN : HasNestedSubcontinua K :=
      (lim_nested H q).of_injective continuous_subtypeVal Subtype.val_injective
    rcases hN A B Ac Ak.isPreconnected Bc Bk.isPreconnected hne with h | h
    · exact Bn (by rwa [union_eq_right.2 h] at hu)
    · exact An (by rwa [union_eq_left.2 h] at hu)
  · refine ⟨hmc, fun ε hε ↦ ?_⟩
    have hfine : ∃ n, ∀ x y : Lim H q,
        (∀ i ≤ n, dist (x.val i) (y.val i) ≤ (1 / 2) ^ n) → dist x y < ε := by
      by_contra! h
      have hπ : ∀ i, Continuous fun x : Lim H q ↦ x.val i := fun i ↦
        (continuous_apply i).comp continuous_subtypeVal
      let C : ℕ → Set (Lim H q × Lim H q) := fun n ↦
        {p | ε ≤ dist p.1 p.2} ∩ ⋂ i ∈ Iic n, {p | dist (p.1.val i) (p.2.val i) ≤ (1 / 2) ^ n}
      have hC : ∀ n, IsClosed (C n) := fun n ↦
        (isClosed_le continuous_const continuous_dist).inter (isClosed_biInter fun i _ ↦
          isClosed_le (((hπ i).comp continuous_fst).dist ((hπ i).comp continuous_snd))
            continuous_const)
      obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
        (fun n p hp ↦ ⟨hp.1, mem_iInter₂.2 fun i hi ↦
          (mem_iInter₂.1 hp.2 i (show i ≤ n + 1 from le_trans hi (Nat.le_succ n))).out.trans
            (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ n))⟩)
        (fun n ↦ by
          obtain ⟨x, y, h1, h2⟩ := h n
          exact ⟨(x, y), h2, mem_iInter₂.2 h1⟩) (hC 0).isCompact hC
      rw [mem_iInter] at hp
      have hpe : p.1 = p.2 := by
        refine Subtype.ext (funext fun i ↦ dist_le_zero.1 ?_)
        refine ge_of_tendsto (tendsto_pow_atTop_nhds_zero_of_lt_one
          (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)) ?_
        filter_upwards [Filter.eventually_ge_atTop i] with n hn
        exact mem_iInter₂.1 (hp n).2 i hn
      have := (hp 0).1.out
      rw [hpe, dist_self] at this
      exact absurd hε (not_lt.2 this)
    obtain ⟨m, hm⟩ := hfine
    set n := 2 * m with hn
    obtain ⟨b, b1, b2, b3, b4⟩ := (bond_spec H q n).2.2.2.2.1 (even_two_mul m)
    have hb : ∀ x : Lim H q, b (x.val (n + 1)) ∈ Icc (0 : ℝ) 1 := fun x ↦ b2 (x.property.1 (n + 1))
    refine ⟨fun x ↦ ⟨b (x.val (n + 1)), hb x⟩,
      (b1.comp ((continuous_apply (n + 1)).comp continuous_subtypeVal)).subtype_mk _, ?_, ?_⟩
    · intro t
      obtain ⟨z, hz, e⟩ := b3 t.property
      obtain ⟨x, hx⟩ := lim_surj H q (n + 1) z hz
      exact ⟨x, Subtype.ext (by simp only [hx, e])⟩
    · intro t x y ex ey
      apply hm
      intro i hi
      have e : b (x.val (n + 1)) = b (y.val (n + 1)) := congrArg Subtype.val (ex.trans ey.symm)
      have h := b4 _ (x.property.1 (n + 1)) _ (y.property.1 (n + 1)) e
      rw [x.property.2 n, y.property.2 n] at h
      exact ((gauge_bound H q x y n).2 i (show i ≤ n by omega)).trans
        (h.le.trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (show m ≤ n by omega)))

end Limit

/-! ### Open normal subgroups -/

theorem exists_subgroups (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MetrizableSpace G] (hz : SmallInductiveDimLe 0 G) :
    ∃ M : ℕ → Subgroup G, (∀ n, (M n).Normal) ∧ (∀ n, IsOpen (M n : Set G)) ∧
      (∀ n, M (n + 1) ≤ M n) ∧ ∀ g : G, g ≠ 1 → ∃ n, g ∉ M n := by
  -- a decreasing sequence of open normal subgroups with trivial intersection
  obtain ⟨U, hU⟩ := (𝓝 (1 : G)).exists_antitone_basis
  have hN : ∀ n, ∃ N : OpenNormalSubgroup G, (N : Set G) ⊆ U n := by
    intro n
    obtain ⟨V, hVo, hV1, hVU, hVf⟩ :=
      hz 1 (interior (U n)) isOpen_interior (mem_interior_iff_mem_nhds.2 (hU.mem n))
    obtain ⟨N, hN⟩ := IsTopologicalGroup.exist_openNormalSubgroup_sub_clopen_nhds_of_one
      (isClopen_iff_frontier_eq_empty.2 hVf) hV1
    exact ⟨N, hN.trans (hVU.trans interior_subset)⟩
  choose N hN using hN
  have hN1 : ∀ n, (N n).toSubgroup.Normal := fun n ↦ (N n).isNormal'
  obtain ⟨M, hM0, hMs⟩ : ∃ M : ℕ → Subgroup G, M 0 = (N 0).toSubgroup ∧
      ∀ n : ℕ, M (n + 1) = M n ⊓ (N (n + 1)).toSubgroup :=
    ⟨fun n ↦ Nat.rec (N 0).toSubgroup (fun n K ↦ K ⊓ (N (n + 1)).toSubgroup) n, rfl,
      fun _ ↦ rfl⟩
  have hMn : ∀ n : ℕ, (M n).Normal := by
    intro n
    induction n with
    | zero =>
      rw [hM0]
      exact hN1 0
    | succ n ih =>
      have := hN1 (n + 1)
      rw [hMs]
      exact Subgroup.normal_inf_normal _ _
  have hMo : ∀ n, IsOpen (M n : Set G) := by
    intro n
    induction n with
    | zero =>
      rw [hM0]
      exact (N 0).isOpen'
    | succ n ih =>
      rw [hMs]
      exact ih.inter (N (n + 1)).isOpen'
  have hMN : ∀ n, M n ≤ (N n).toSubgroup := by
    intro n
    cases n with
    | zero => exact hM0.le
    | succ n => exact (hMs n).trans_le inf_le_right
  have hsep : ∀ g : G, g ≠ 1 → ∃ n, g ∉ M n := by
    intro g hg
    obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1
      (isOpen_compl_singleton.mem_nhds (show (1 : G) ∈ ({g} : Set G)ᶜ from Ne.symm hg))
    exact ⟨n, fun h ↦ hn (hN n (hMN n h)) rfl⟩
  exact ⟨M, hMn, hMo, fun n ↦ (hMs n).trans_le inf_le_left, hsep⟩

end

/-- Every compact metrizable zero-dimensional group acts effectively on the pseudo-arc. -/
public theorem proved :
    Opit2Ch18To37.LewisCompactZeroDimGroupActsEffectivelyOnPseudoArc := by
  intro G _ _ hG hGc hGm hz
  obtain ⟨M, hMn, hMo, hMs, hsep⟩ := exists_subgroups G hz
  -- the inverse system of finite quotients
  let H : ℕ → Type := fun n ↦ G ⧸ M n
  let : ∀ n, Group (H n) := fun n ↦
    have := hMn n
    inferInstanceAs (Group (G ⧸ M n))
  have hd : ∀ n, DiscreteTopology (G ⧸ M n) := fun n ↦
    have := hMn n
    QuotientGroup.discreteTopology (hMo n)
  have hfin : ∀ n, Finite (G ⧸ M n) := fun n ↦ Subgroup.quotient_finite_of_isOpen _ (hMo n)
  let : ∀ n, Fintype (H n) := fun n ↦
    have : Finite (H n) := hfin n
    Fintype.ofFinite _
  let : ∀ n, DecidableEq (H n) := fun _ ↦ Classical.decEq _
  let mk : ∀ n, G →* H n := fun n ↦
    have := hMn n
    QuotientGroup.mk' (M n)
  let q : ∀ n, H (n + 1) →* H n := fun n ↦
    have := hMn n
    have := hMn (n + 1)
    QuotientGroup.map (M (n + 1)) (M n) (MonoidHom.id G) (by
      rw [Subgroup.comap_id]
      exact hMs n)
  have hq : ∀ n g, q n (mk (n + 1) g) = mk n g := fun _ _ ↦ rfl
  obtain ⟨e⟩ := lim_homeomorph H q
  have hmem : ∀ (g : G) (x : Lim H q), (fun n ↦ rot (mk n g) (x.val n)) ∈ Lim H q := by
    intro g x
    refine ⟨fun n ↦ rot_mem _ (x.property.1 n), fun n ↦ ?_⟩
    change bond H q n (rot (mk (n + 1) g) (x.val (n + 1))) = rot (mk n g) (x.val n)
    rw [(bond_spec H q n).2.2.2.1, hq, x.property.2 n]
  let act : G × Lim H q → Lim H q := fun p ↦ ⟨_, hmem p.1 p.2⟩
  have hact : Continuous act := by
    refine Continuous.subtype_mk (continuous_pi fun n ↦ continuous_pi fun k ↦ ?_) _
    have := hd n
    have hmk : Continuous fun g : G ↦ (QuotientGroup.mk g : G ⧸ M n) := continuous_quotient_mk'
    have hev : Continuous fun p : (G ⧸ M n) × (H n → ℝ) ↦ p.2 ((show H n from p.1)⁻¹ * k) :=
      continuous_prod_of_discrete_left.2 fun a ↦ continuous_apply ((show H n from a)⁻¹ * k)
    exact hev.comp ((hmk.comp continuous_fst).prodMk
      (((continuous_apply n).comp continuous_subtypeVal).comp continuous_snd))
  refine ⟨fun p ↦ e (act (p.1, e.symm p.2)),
    e.continuous.comp (hact.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd))),
    ?_, ?_, ?_⟩
  · intro x
    have : act (1, e.symm x) = e.symm x := by
      refine Subtype.ext (funext fun n ↦ ?_)
      change rot (mk n 1) ((e.symm x).val n) = (e.symm x).val n
      rw [map_one, rot_one]
    simp only [this, e.apply_symm_apply]
  · intro g h x
    have : act (g * h, e.symm x) = act (g, act (h, e.symm x)) := by
      refine Subtype.ext (funext fun n ↦ ?_)
      change rot (mk n (g * h)) ((e.symm x).val n) = rot (mk n g) (rot (mk n h) ((e.symm x).val n))
      rw [map_mul, rot_rot]
    simp only [this, e.symm_apply_apply]
  · intro g hg
    by_contra hne
    obtain ⟨n, hn⟩ := hsep g hne
    obtain ⟨x, hx⟩ := lim_surj H q n (Pi.single 1 1) (single_mem 1 zero_le_one le_rfl)
    have h1 := hg (e x)
    simp only [e.symm_apply_apply] at h1
    have h2 := congrArg (fun z : Lim H q ↦ z.val n) (e.injective h1)
    change rot (mk n g) (x.val n) = x.val n at h2
    rw [hx, rot_single, mul_one] at h2
    have h3 := congrFun h2 1
    rw [Pi.single_eq_same, Pi.single_apply] at h3
    split_ifs at h3 with h4
    · apply hn
      have := hMn n
      exact (QuotientGroup.eq_one_iff g).1 h4.symm
    · exact zero_ne_one h3

end TopologyByExample.OpenProblems.Resolved.TbeOp0341
