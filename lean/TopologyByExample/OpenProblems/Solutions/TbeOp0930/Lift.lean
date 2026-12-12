/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0930.Folds

/-!
# Approximate lifting through interval surjections

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

/- Given a finite sample of a real-valued path whose first and last values are
its minimum and maximum, split it at the largest drop. This gives three shorter
paths with the same extremal property, after reversing the middle one. A
nondecreasing sample can instead be cut at any intermediate height. The
definition below retains prescribed endpoint values so the lifts can be pasted. -/

variable {X : Type*} [TopologicalSpace X] {q : ℝ → ℝ} {s t ε : ℝ}

private def Lifts (X : Type*) [TopologicalSpace X] (q : ℝ → ℝ) (s t ε : ℝ) : Prop :=
  ∀ η > ε, ∀ f : X → ℝ, Continuous f →
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, f x ≤ q s → g x = s) ∧
      (∀ x, q t ≤ f x → g x = t) ∧ ∀ x, f x ∈ Icc (q s) (q t) → |q (g x) - f x| ≤ η

omit [TopologicalSpace X] in
private theorem lift_error {f g : X → ℝ} {η : ℝ} (hη : 0 ≤ η)
    (hs : ∀ x, f x ≤ q s → g x = s) (ht : ∀ x, q t ≤ f x → g x = t)
    (h : ∀ x, f x ∈ Icc (q s) (q t) → |q (g x) - f x| ≤ η)
    (x : X) {y : ℝ} (hy : y ∈ Icc (q s) (q t)) : |q (g x) - y| ≤ η + |f x - y| := by
  rcases le_total (f x) (q s) with hx | hx
  · rw [hs x hx, abs_le]
    constructor <;> linarith [hy.1, neg_le_abs (f x - y)]
  rcases le_total (q t) (f x) with hx' | hx'
  · rw [ht x hx', abs_le]
    constructor <;> linarith [hy.2, le_abs_self (f x - y)]
  exact (abs_sub_le _ (f x) _).trans (add_le_add_left (h x ⟨hx, hx'⟩) _)

private theorem reverse_lift (h : Lifts X (fun u ↦ -q u) s t ε) : Lifts X q t s ε := by
  intro η hη f hf
  obtain ⟨g, hg, hs, ht, he⟩ := h η hη _ hf.neg
  refine ⟨g, hg, fun x hx ↦ ht x (neg_le_neg hx), fun x hx ↦ hs x (neg_le_neg hx), ?_⟩
  intro x hx
  have h' := he x ⟨neg_le_neg hx.2, neg_le_neg hx.1⟩
  simpa only [Pi.neg_apply, neg_sub_neg, abs_sub_comm (f x)] using h'

private theorem join_lifts {r : ℝ} (hsr : q s < q r) (hrt : q r < q t)
    (h₁ : Lifts X q s r ε) (h₂ : Lifts X q r t ε) : Lifts X q s t ε := by
  intro η hη f hf
  obtain ⟨g, hg, gs, gr, ge⟩ := h₁ η hη f hf
  obtain ⟨k, hk, kr, kt, ke⟩ := h₂ η hη f hf
  refine ⟨fun x ↦ if f x ≤ q r then g x else k x, Continuous.if ?_ hg hk, ?_, ?_, ?_⟩
  · intro x hx
    have he : f x = q r := frontier_le_subset_eq hf continuous_const hx
    exact (gr x he.ge).trans (kr x he.le).symm
  · intro x hx
    dsimp only
    rw [ite_eq_left (hx.trans hsr.le), gs x hx]
  · intro x hx
    dsimp only
    rw [ite_eq_right (hrt.trans_le hx).not_ge, kt x hx]
  · intro x hx
    dsimp only
    split
    next h => exact ge x ⟨hx.1, h⟩
    next h => exact ke x ⟨le_of_not_ge h, hx.2⟩

variable [CompactSpace X] [T2Space X]

private theorem fold_lifts (hn : HasNestedSubcontinua X) (hε : 0 < ε) {r u : ℝ}
    (hs : q s ≤ q u) (hd : q u < q r) (ht : q r ≤ q t)
    (h₁ : Lifts X q s r ε) (h₂ : Lifts X q u r ε) (h₃ : Lifts X q u t ε) :
    Lifts X q s t ε := by
  classical
  intro η hη f hf
  obtain ⟨δ, hδ, hδ'⟩ := exists_between (lt_min (sub_pos.mpr hη)
    (half_pos (sub_pos.mpr hd)))
  obtain ⟨hd₁, hd₂⟩ := lt_min_iff.mp hδ'
  have hgap : q u + δ < q r - δ := by linarith
  obtain ⟨A, B, p, hA, hB, hdj, hp, herr, hlow, hhigh, ha, hb, hfa, hfb⟩ :=
    fold_regions hn hf hδ hgap
  have hη' : ε < η - δ := by linarith
  have hη₀ := (hε.trans hη').le
  obtain ⟨g, hg, gs, gr, ge⟩ := h₁ _ hη' p hp
  obtain ⟨k, hk, ku, kr, ke⟩ := h₂ _ hη' p hp
  obtain ⟨l, hl, lu, lt, le⟩ := h₃ _ hη' p hp
  have hcont : Continuous (fun x ↦ if x ∈ B then l x else k x) :=
    Continuous.if (fun x hx ↦ (lu x (hfb x hx)).trans (ku x (hfb x hx)).symm) hl hk
  refine ⟨fun x ↦ if x ∈ A then g x else if x ∈ B then l x else k x,
    Continuous.if ?_ hg hcont, ?_, ?_, ?_⟩
  · intro x hx
    rw [ite_eq_right (hdj.notMem_of_mem_left (hA.frontier_subset hx)),
      gr x (hfa x hx), kr x (hfa x hx)]
  · intro x hx
    obtain ⟨hm, he⟩ := hlow x (hx.trans hs)
    dsimp only
    rw [ite_eq_left hm, gs x (he.trans hx)]
  · intro x hx
    obtain ⟨hm, he⟩ := hhigh x (ht.trans hx)
    dsimp only
    rw [ite_eq_right (hdj.notMem_of_mem_right hm), ite_eq_left hm, lt x (hx.trans he)]
  · intro x hx
    have hbound : η - δ + |p x - f x| ≤ η := by linarith [herr x]
    dsimp only
    split
    next h => exact (lift_error hη₀ gs gr ge x ⟨hx.1, ha x h⟩).trans hbound
    next h =>
      split
      next h' => exact (lift_error hη₀ lu lt le x ⟨hb x h', hx.2⟩).trans hbound
      next h' =>
        have hl' := le_of_not_ge fun h'' ↦ h (hlow x h'').1
        have hr' := le_of_not_ge fun h'' ↦ h' (hhigh x h'').1
        exact (lift_error hη₀ ku kr ke x ⟨hl', hr'⟩).trans hbound

private theorem short_lift (hst : s ≤ t) (h : q s < q t)
    (hsmall : ∀ z ∈ Icc s t, ∀ w ∈ Icc (q s) (q t), |q z - w| ≤ ε) :
    Lifts X q s t ε := by
  intro η hη f hf
  obtain ⟨a, ha, hb, hc⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_le hf (continuous_const (y := q s)))
    (isClosed_le (continuous_const (y := q t)) hf)
    (disjoint_left.mpr fun x hx hy ↦ h.not_ge (le_trans hy hx))
  let g := fun x ↦ s + a x * (t - s)
  refine ⟨g, by unfold g; fun_prop, ?_, ?_, ?_⟩
  · intro x hx
    have he : a x = 0 := ha hx
    simp [g, he]
  · intro x hx
    have he : a x = 1 := hb hx
    simp [g, he]
  · intro x hx
    refine (hsmall (g x) ?_ _ hx).trans hη.le
    dsimp [g]
    constructor <;> nlinarith [(hc x).1, (hc x).2]

private theorem max_drop {i j : ℕ} {p : ℕ → ℝ}
    (h : ∃ k l, i ≤ k ∧ k < l ∧ l ≤ j ∧ p l < p k) :
    ∃ k l, i ≤ k ∧ k < l ∧ l ≤ j ∧ p l < p k ∧
      (∀ a, i ≤ a → a ≤ l → p a ≤ p k) ∧ (∀ a, k ≤ a → a ≤ j → p l ≤ p a) := by
  let S := ((Finset.Icc i j) ×ˢ (Finset.Icc i j)).filter (fun ab ↦ ab.1 ≤ ab.2)
  have hmem (a b) (ha : i ≤ a) (hab : a ≤ b) (hb : b ≤ j) : (a, b) ∈ S := by
    simp only [S, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    omega
  obtain ⟨x, y, hx, hxy, hy, hlt⟩ := h
  obtain ⟨⟨k, l⟩, hkl, hm⟩ := S.exists_max_image (fun ab ↦ p ab.1 - p ab.2)
    ⟨(x, y), hmem x y hx hxy.le hy⟩
  have hp := hm (x, y) (hmem x y hx hxy.le hy)
  dsimp only at hp
  have hd : p l < p k := by linarith
  simp only [S, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at hkl
  have hkj : k < l := lt_of_le_of_ne hkl.2 (fun he ↦ hd.ne (congrArg p he.symm))
  refine ⟨k, l, by omega, hkj, by omega, hd, ?_, ?_⟩
  · intro a ha hal
    exact (sub_le_sub_iff_right _).mp (hm (a, l) (hmem a l ha hal (by omega)))
  · intro a hka ha
    exact (sub_le_sub_iff_left _).mp (hm (k, a) (hmem k a (by omega) hka ha))

private theorem grid_lift (hn : HasNestedSubcontinua X) (hε : 0 < ε)
    {a : ℕ → ℝ} (ha : Monotone a) (n : ℕ) (i j : ℕ) (hij : i < j) (hn' : j - i ≤ n)
    (q : ℝ → ℝ) (hq : q (a i) < q (a j))
    (hext : ∀ k, i ≤ k → k ≤ j → q (a k) ∈ Icc (q (a i)) (q (a j)))
    (hstep : ∀ k, i ≤ k → k < j → ∀ z ∈ Icc (a k) (a (k + 1)),
      |q z - q (a k)| ≤ ε / 2) : Lifts X q (a i) (a j) ε := by
  induction n generalizing i j q with
  | zero => omega
  | succ n ih =>
    by_cases hd : ∃ k l, i ≤ k ∧ k < l ∧ l ≤ j ∧ q (a l) < q (a k)
    · obtain ⟨k, l, hik, hkl, hlj, hlk, h₁, h₂⟩ := max_drop (p := q ∘ a) hd
      simp only [comp_apply] at hlk h₁ h₂
      have hil := (hext l (by omega) hlj).1
      have hkj := (hext k hik (by omega)).2
      have hik' : i < k := lt_of_le_of_ne hik fun he ↦ hlk.not_ge (he ▸ hil)
      have hlj' : l < j := lt_of_le_of_ne hlj fun he ↦ hlk.not_ge (he ▸ hkj)
      apply fold_lifts hn hε hil hlk hkj
      · exact ih _ _ hik' (by omega) _ (hil.trans_lt hlk)
          (fun m hm hm' ↦ ⟨(hext m hm (by omega)).1, h₁ m hm (by omega)⟩)
          (fun m hm _ ↦ hstep m hm (by omega))
      · apply reverse_lift
        refine ih _ _ hkl (by omega) _ (neg_lt_neg hlk) ?_ ?_
        · intro m hm hm'
          exact ⟨neg_le_neg (h₁ m (by omega) hm'), neg_le_neg (h₂ m hm (by omega))⟩
        · intro m hm hm' z hz
          simpa only [neg_sub_neg, abs_sub_comm (q (a m))] using
            hstep m (by omega) (by omega) z hz
      · exact ih _ _ hlj' (by omega) _ (hlk.trans_le hkj)
          (fun m hm hm' ↦ ⟨h₂ m (by omega) hm', (hext m (by omega) hm').2⟩)
          (fun m _ hm' ↦ hstep m (by omega) hm')
    have hmono (k l : ℕ) (hik : i ≤ k) (hkl : k ≤ l) (hlj : l ≤ j) : q (a k) ≤ q (a l) := by
      rcases hkl.eq_or_lt with rfl | h
      · exact le_rfl
      · exact le_of_not_gt fun hh ↦ hd ⟨k, l, hik, h, hlj, hh⟩
    by_cases hm : ∃ k, i ≤ k ∧ k ≤ j ∧ q (a i) < q (a k) ∧ q (a k) < q (a j)
    · obtain ⟨k, hik, hkj, h₁, h₂⟩ := hm
      have hik' : i < k := lt_of_le_of_ne hik fun he ↦ h₁.ne (by rw [he])
      have hkj' : k < j := lt_of_le_of_ne hkj fun he ↦ h₂.ne (by rw [he])
      exact join_lifts h₁ h₂
        (ih _ _ hik' (by omega) _ h₁
          (fun m h h' ↦ ⟨(hext m h (by omega)).1, hmono m k h h' hkj⟩)
          (fun m h _ ↦ hstep m h (by omega)))
        (ih _ _ hkj' (by omega) _ h₂
          (fun m h h' ↦ ⟨hmono k m hik h h', (hext m (by omega) h').2⟩)
          (fun m _ h' ↦ hstep m (by omega) h'))
    have hsmall : q (a j) - q (a i) ≤ ε / 2 := by
      by_contra! h
      have aux (k) (hk : i ≤ k) : k ≤ j → q (a k) = q (a i) := by
        induction k, hk using Nat.le_induction with
        | base => exact fun _ ↦ rfl
        | succ k hk ih' =>
          intro hkj
          have hprev := ih' (by omega)
          have hs := (abs_le.mp (hstep k hk hkj _ ⟨ha (Nat.le_succ k), le_rfl⟩)).2
          apply le_antisymm _ (hext _ (by omega) hkj).1
          exact le_of_not_gt fun hl ↦ hm ⟨k+1, by omega, hkj, hl, by linarith⟩
      exact hq.ne (aux j hij.le le_rfl).symm
    apply short_lift (ha hij.le) hq
    intro z hz w hw
    have aux (k) (hk : i ≤ k) : k ≤ j → z ≤ a k →
        ∃ m, i ≤ m ∧ m ≤ j ∧ |q z - q (a m)| ≤ ε / 2 := by
      induction k, hk using Nat.le_induction with
      | base =>
        intro _ h
        exact ⟨i, le_rfl, hij.le, hstep i le_rfl hij z ⟨hz.1, h.trans (ha (Nat.le_succ _))⟩⟩
      | succ k hk ih' =>
        intro hkj h
        rcases le_total z (a k) with hz' | hz'
        · exact ih' (by omega) hz'
        · exact ⟨k, hk, by omega, hstep k hk hkj z ⟨hz', h⟩⟩
    obtain ⟨k, hk, hk', hb⟩ := aux j hij.le le_rfl hz.2
    obtain ⟨hl, hu⟩ := hext k hk hk'
    rw [abs_le] at hb ⊢
    constructor <;> linarith [hw.1, hw.2]

/-- On a compact Hausdorff space with nested intersecting subcontinua, every
interval-valued continuous map lifts with arbitrary accuracy through any
continuous surjection onto the interval from a path-connected space. -/
theorem approximate_lift (hn : HasNestedSubcontinua X)
    {Y : Type*} [TopologicalSpace Y] [PathConnectedSpace Y]
    (b : C(Y, I)) (hb : Surjective b) (f : C(X, I)) {η : ℝ} (hη : 0 < η) :
    ∃ g : C(X, Y), ∀ x, dist (b (g x)) (f x) < η := by
  obtain ⟨s, hs⟩ := hb 0
  obtain ⟨t, ht⟩ := hb 1
  let γ := (PathConnectedSpace.joined s t).somePath
  let q : ℝ → ℝ := fun x ↦ b (γ.extend x)
  have hq : Continuous q := continuous_subtypeVal.comp (b.continuous.comp γ.continuous_extend)
  have hq₀ : q 0 = 0 := by simp [q, hs]
  have hq₁ : q 1 = 1 := by simp [q, ht]
  let ε := η / 2
  have hε : 0 < ε := half_pos hη
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.mp
    (isCompact_Icc (a := (0 : ℝ)) (b := 1) |>.uniformContinuousOn_of_continuous hq.continuousOn)
    (ε / 2) (half_pos hε)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  let a (k : ℕ) := (k : ℝ) / (N + 1 : ℝ)
  have ha : Monotone a :=
    fun _ _ h ↦ div_le_div_of_nonneg_right (Nat.cast_le.mpr h) (by positivity)
  have ha₀ : a 0 = 0 := by simp [a]
  have ha₁ : a (N + 1) = 1 := by
    unfold a
    rw [Nat.cast_succ, div_self (by positivity)]
  have hi (k) (hk : k ≤ N + 1) : a k ∈ I := by
    exact ⟨ha₀.ge.trans (ha (Nat.zero_le _)), (ha hk).trans ha₁.le⟩
  have H : Lifts X q 0 1 ε := by
    rw [← ha₀, ← ha₁]
    apply grid_lift hn hε ha (N + 1) 0 (N + 1) (by omega) (by omega)
    · rw [ha₀, ha₁, hq₀, hq₁]
      exact zero_lt_one
    · intro k _ _
      rw [ha₀, ha₁, hq₀, hq₁]
      exact (b (γ.extend (a k))).property
    · intro k _ hk z hz
      have hz' := Icc_subset_Icc (hi k hk.le).1 (hi (k+1) hk).2 hz
      have hdis : dist z (a k) < δ := by
        rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hz.1)]
        have he : a (k + 1) = a k + 1 / (N + 1 : ℝ) := by
          unfold a
          rw [Nat.cast_succ, add_div]
        linarith [hz.2]
      exact (hu z hz' _ (hi k hk.le) hdis).le
  obtain ⟨r, hr, hr'⟩ := exists_between (show ε < η from half_lt_self hη)
  obtain ⟨g, hg, _, _, he⟩ :=
    H r hr (fun x ↦ (f x : ℝ)) (continuous_subtypeVal.comp f.continuous)
  refine ⟨⟨fun x ↦ γ.extend (g x), γ.continuous_extend.comp hg⟩, fun x ↦ ?_⟩
  exact (he x (by rw [hq₀, hq₁]; exact (f x).property)).trans_lt hr'

end TopologyByExample.OpenProblems.Bellamy
