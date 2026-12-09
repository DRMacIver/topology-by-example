/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0465.Group
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Continuity of the action of the lifted shifts

We prove that the acting group `Gsub` (with the topology of pointwise convergence) acts jointly
continuously on the ultrametric space `Pt` (`continuous_act`).

The key estimate (`dist_lift_le`) is a version of Pestov's observation (*A topological
transformation group without non-trivial equivariant compactifications*, Adv. Math. 311 (2017),
proof of Lemma 5.2) that a transformation cannot increase small distances by more than a factor of
two: in a small ball around `p`, a lift `lift a` moves points by at most `2 ^ (E + 1)` times the
radius, where `E` bounds the shifts of the (at most two) slots attached to `p`. Fixing finitely
many points of these slots fixes the shifts, which gives joint continuity.

The details are our own (the tree ultrametric replaces Pestov's path pseudometrics).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

theorem shiftPos_outerPos (e : Bool → ℕ → ℤ) (s : Bool) (k : ℕ) :
    shiftPos e (outerPos s k) = outerPos s k := by
  cases k <;> rfl

theorem fan_ne_root (x y : Pt) (n : ℕ) (p : Pos) : Pt.fan x y n p ≠ .base false := by
  intro h; cases h

theorem lift_fan_ne_root (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos) :
    lift a (Pt.fan x y n p) ≠ .base false := by
  rw [lift_fan]; exact fan_ne_root _ _ _ _

/-- A tip or a mark keeps its weight and is sent to a child of the image of its parent. -/
theorem dist_lift_par_of_not_slot (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos)
    (hp : ∀ s k j, p ≠ .slot s k j) :
    dist (lift a (.fan x y n p)) (lift a (par (.fan x y n p))) = wt (.fan x y n p) := by
  cases p with
  | slot s k j => exact absurd rfl (hp s k j)
  | tip =>
    have : lift a (par (.fan x y n .tip)) = par (lift a (.fan x y n .tip)) := rfl
    rw [this, dist_par (lift_fan_ne_root _ _ _ _ _)]; rfl
  | mark s k =>
    have : lift a (par (.fan x y n (.mark s k))) = par (lift a (.fan x y n (.mark s k))) := by
      cases s <;> rfl
    rw [this, dist_par (lift_fan_ne_root _ _ _ _ _)]; rfl

theorem lift_fan_mark (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    lift a (.fan x y n (.mark s k)) = .fan (lift a x) (lift a y) n (.mark s k) := rfl

theorem lift_fan_outer (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    lift a (.fan x y n (outerPos s k)) = .fan (lift a x) (lift a y) n (outerPos s k) := by
  rw [lift_fan, shiftPos_outerPos]

theorem par_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    par (.fan x y n (.slot s k j)) =
      if j ≤ 0 then .fan x y n (.mark s k) else .fan x y n (outerPos s k) := rfl

theorem lift_par_slot (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    lift a (par (.fan x y n (.slot s k j))) =
      if j ≤ 0 then .fan (lift a x) (lift a y) n (.mark s k)
      else .fan (lift a x) (lift a y) n (outerPos s k) := by
  rw [par_slot]; split_ifs
  · rfl
  · exact lift_fan_outer _ _ _ _ _ _

theorem wt_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ) :
    wt (.fan x y n (.slot s k j)) = 2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs := rfl

/-- A slot point whose shift does not cross zero stays a child of the image of its parent. -/
theorem dist_lift_par_slot_same (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ)
    (h : j ≤ 0 ↔ j + a (x, y, n, s, k) ≤ 0) :
    dist (lift a (.fan x y n (.slot s k j))) (lift a (par (.fan x y n (.slot s k j)))) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (j + a (x, y, n, s, k)).natAbs := by
  have hl : lift a (.fan x y n (.slot s k j)) =
      .fan (lift a x) (lift a y) n (.slot s k (j + a (x, y, n, s, k))) := rfl
  have : lift a (par (.fan x y n (.slot s k j))) = par (lift a (.fan x y n (.slot s k j))) := by
    rw [lift_par_slot, hl, par_slot]
    by_cases hj : j ≤ 0
    · simp only [hj, (h.1 hj), ↓reduceIte]
    · have hj' : ¬ j + a (x, y, n, s, k) ≤ 0 := fun h' => hj (h.2 h')
      simp only [hj, hj', ↓reduceIte]
  rw [this, dist_par (lift_fan_ne_root _ _ _ _ _), hl, wt_slot]
  push_cast; rfl

theorem dist_mark_mark (X Y : Pt) (n : ℕ) (s : Bool) (k k' : ℕ) :
    dist (Pt.fan X Y n (.mark s k)) (Pt.fan X Y n (.mark s k')) ≤
      max ((2⁻¹ : ℝ) ^ (k + 1)) (2⁻¹ ^ (k' + 1)) := by
  have := dist_le_of_par_eq (fan_ne_root X Y n (.mark s k)) (fan_ne_root X Y n (.mark s k'))
    (by cases s <;> rfl)
  simpa [wt] using this

/-- A slot point next to marks only moves by at most `2⁻¹ ^ k` from the image of its parent. -/
theorem dist_lift_par_slot_le (a : Slot → ℤ) (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (j : ℤ)
    (hk : 1 ≤ k) :
    dist (lift a (.fan x y n (.slot s k j))) (lift a (par (.fan x y n (.slot s k j)))) ≤
      (2⁻¹ : ℝ) ^ k := by
  obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  set X := lift a x
  set Y := lift a y
  set j' := j + a (x, y, n, s, k + 1)
  have hl : lift a (.fan x y n (.slot s (k + 1) j)) = .fan X Y n (.slot s (k + 1) j') := rfl
  have hpar : par (Pt.fan X Y n (.slot s (k + 1) j')) =
      if j' ≤ 0 then .fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k) := rfl
  have hlp : lift a (par (.fan x y n (.slot s (k + 1) j))) =
      if j ≤ 0 then .fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k) := by
    rw [lift_par_slot]; rfl
  have h2 : (2⁻¹ : ℝ) ^ (k + 1 + 1) ≤ 2⁻¹ ^ (k + 1) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hw : (wt (Pt.fan X Y n (.slot s (k + 1) j')) : ℝ) ≤ 2⁻¹ ^ (k + 1) := by
    rw [wt_slot]; push_cast
    calc (2⁻¹ : ℝ) ^ (k + 1 + 2) * 2⁻¹ ^ j'.natAbs ≤ 2⁻¹ ^ (k + 1 + 2) * 1 := by
          gcongr; exact pow_le_one₀ (by norm_num) (by norm_num)
      _ ≤ 2⁻¹ ^ (k + 1) := by
          rw [mul_one]; exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hmm : ∀ k₁ k₂ : ℕ, k₁ ∈ ({k, k + 1} : Set ℕ) → k₂ ∈ ({k, k + 1} : Set ℕ) →
      dist (Pt.fan X Y n (.mark s k₁)) (Pt.fan X Y n (.mark s k₂)) ≤ (2⁻¹ : ℝ) ^ (k + 1) := by
    intro k₁ k₂ h₁ h₂
    refine (dist_mark_mark X Y n s k₁ k₂).trans (max_le ?_ ?_)
    · rcases h₁ with rfl | rfl
      · exact le_rfl
      · exact h2
    · rcases h₂ with rfl | rfl
      · exact le_rfl
      · exact h2
  rw [hl, hlp]
  calc dist (Pt.fan X Y n (.slot s (k + 1) j')) _
      ≤ max (dist (Pt.fan X Y n (.slot s (k + 1) j')) (par (Pt.fan X Y n (.slot s (k + 1) j'))))
          (dist (par (Pt.fan X Y n (.slot s (k + 1) j')))
            (if j ≤ 0 then Pt.fan X Y n (.mark s (k + 1)) else .fan X Y n (.mark s k))) :=
        dist_le_max _ _ _
    _ ≤ (2⁻¹ : ℝ) ^ (k + 1) := by
        refine max_le ?_ ?_
        · rw [dist_par (fan_ne_root _ _ _ _)]; exact hw
        · rw [hpar]
          split_ifs
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)
          · exact hmm _ _ (by simp) (by simp)

/-- The slots attached to a point (whose points have it as parent). -/
def adj : Pt → Finset Slot
  | .fan x y n (.mark s k) => {(x, y, n, s, k), (x, y, n, s, k + 1)}
  | .fan x y n .tip => {(x, y, n, false, 0), (x, y, n, true, 0)}
  | _ => ∅

theorem mem_adj_of_par_eq {x y : Pt} {n : ℕ} {s : Bool} {k : ℕ} {j : ℤ} {p : Pt}
    (h : par (.fan x y n (.slot s k j)) = p) : (x, y, n, s, k) ∈ adj p := by
  subst h
  rw [par_slot]
  split_ifs
  · simp [adj]
  · cases k with
    | zero => cases s <;> simp [outerPos, adj]
    | succ k => simp [outerPos, adj]

theorem natAbs_add_ge (j d : ℤ) : j.natAbs ≤ (j + d).natAbs + d.natAbs := by omega

/-- The key estimate: in a small ball around `p`, `lift a` moves points by at most
`2 ^ (E + 1)` times the radius, where `E` bounds the shifts of the slots attached to `p`. -/
theorem dist_lift_le (a : Slot → ℤ) (p : Pt) (E : ℕ)
    (hE : ∀ t ∈ adj p, (a t).natAbs ≤ E) {η : ℝ} (hη0 : 0 ≤ η) (hη1 : η ≤ 1 / 2)
    (hη2 : η ≤ wt p * 2⁻¹ ^ (E + 3)) (q : Pt) (hpq : p ∈ anc q)
    (hw : ∀ r ∈ anc q, r ∉ anc p → (wt r : ℝ) < η) :
    dist (lift a q) (lift a p) ≤ 2 ^ (E + 1) * η := by
  have hpow : (1 : ℝ) ≤ 2 ^ (E + 1) := one_le_pow₀ (by norm_num)
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at hpq
    subst hpq; simp only [dist_self]; positivity
  | hs q hq ih =>
    by_cases hqp : q = p
    · subst hqp; simp only [dist_self]; positivity
    have hqp' : q ∉ anc p := fun h => by
      rcases eq_or_rank_lt_of_mem_anc h with h | h
      · exact hqp h
      rcases eq_or_rank_lt_of_mem_anc hpq with h' | h'
      · exact hqp h'.symm
      · omega
    have hwq : (wt q : ℝ) < η := hw q (mem_anc_self q) hqp'
    have hpq' : p ∈ anc (par q) := by
      rw [anc_eq hq, Finset.mem_insert] at hpq
      exact hpq.resolve_left (Ne.symm hqp)
    have hsub : anc (par q) ⊆ anc q := anc_subset_of_mem
      (by rw [anc_eq hq]; exact Finset.mem_insert_of_mem (mem_anc_self _))
    have ih' := ih hpq' (fun r hr hr' => hw r (hsub hr) hr')
    -- the step from `q` to its parent
    have step : dist (lift a q) (lift a (par q)) ≤ 2 ^ (E + 1) * η := by
      cases q with
      | base b =>
        cases b
        · exact absurd rfl hq
        · have : dist (lift a (.base true)) (lift a (par (.base true))) = 1 := by
            have := dist_par (q := .base true) (by simp)
            simpa [lift, par, wt] using this
          rw [this]
          have : (wt (Pt.base true) : ℝ) = 1 := by simp [wt]
          linarith [hwq, this, hη1]
      | fan x y n p' =>
        cases p' with
        | tip =>
          rw [dist_lift_par_of_not_slot a x y n .tip (by intros; simp)]
          nlinarith
        | mark s k =>
          rw [dist_lift_par_of_not_slot a x y n (.mark s k) (by intros; simp)]
          nlinarith
        | slot s k j =>
          by_cases hpar : par (.fan x y n (.slot s k j)) = p
          · -- first step: the shift is bounded by `E`
            have hd := hE _ (mem_adj_of_par_eq hpar)
            set d := a (x, y, n, s, k)
            have hwp : (wt p : ℝ) ≤ 2⁻¹ ^ k := by
              rw [← hpar, par_slot]
              split_ifs
              · simp only [wt]; push_cast
                exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
              · cases k with
                | zero => simp [outerPos, wt]
                | succ k => simp [outerPos, wt]
            have hwq' : (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ j.natAbs < 2⁻¹ ^ k * 2⁻¹ ^ (E + 3) := by
              have := hwq; rw [wt_slot] at this; push_cast at this
              calc _ < η := this
                _ ≤ wt p * 2⁻¹ ^ (E + 3) := hη2
                _ ≤ _ := by gcongr
            have hj : E + 1 < j.natAbs := by
              rw [← pow_add, ← pow_add] at hwq'
              have := (pow_lt_pow_iff_right_of_lt_one₀ (by norm_num : (0 : ℝ) < 2⁻¹)
                (by norm_num)).1 hwq'
              omega
            have hsame : j ≤ 0 ↔ j + d ≤ 0 := by omega
            rw [dist_lift_par_slot_same a x y n s k j hsame]
            have h1 : (2⁻¹ : ℝ) ^ (j + d).natAbs ≤ 2 ^ E * 2⁻¹ ^ j.natAbs := by
              have hle : j.natAbs ≤ (j + d).natAbs + E := by omega
              calc (2⁻¹ : ℝ) ^ (j + d).natAbs
                  = 2 ^ E * 2⁻¹ ^ ((j + d).natAbs + E) := by
                    rw [pow_add, mul_comm (2⁻¹ ^ _ : ℝ), ← mul_assoc, ← mul_pow]; norm_num
                _ ≤ 2 ^ E * 2⁻¹ ^ j.natAbs :=
                    mul_le_mul_of_nonneg_left
                      (pow_le_pow_of_le_one (by norm_num) (by norm_num) hle) (by positivity)
            have hwq2 := hwq; rw [wt_slot] at hwq2; push_cast at hwq2
            calc (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (j + d).natAbs
                ≤ 2⁻¹ ^ (k + 2) * (2 ^ E * 2⁻¹ ^ j.natAbs) := by gcongr
              _ = 2 ^ E * (2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs) := by ring
              _ ≤ 2 ^ E * η := by gcongr
              _ ≤ 2 ^ (E + 1) * η := by
                  gcongr
                  · norm_num
                  · omega
          · -- later steps: the parent has small weight
            have hpar' : par (.fan x y n (.slot s k j)) ∉ anc p := fun h => by
              rcases eq_or_rank_lt_of_mem_anc h with h | h
              · exact hpar h
              rcases eq_or_rank_lt_of_mem_anc hpq' with h' | h'
              · exact hpar h'.symm
              · omega
            have hwpar : (wt (par (.fan x y n (.slot s k j))) : ℝ) < η :=
              hw _ (hsub (mem_anc_self _)) hpar'
            have hwpar' : (wt (par (.fan x y n (.slot s k j))) : ℝ) < 1 / 2 :=
              lt_of_lt_of_le hwpar hη1
            rw [par_slot] at hwpar hwpar'
            split_ifs at hwpar hwpar' with hj
            · -- parent `mark s k`, so `k ≥ 1`
              simp only [wt] at hwpar hwpar'; push_cast at hwpar hwpar'
              have hk : 1 ≤ k := by
                by_contra hk
                have : k = 0 := by omega
                subst this; norm_num at hwpar'
              refine (dist_lift_par_slot_le a x y n s k j hk).trans ?_
              have : (2⁻¹ : ℝ) ^ k = 2 * 2⁻¹ ^ (k + 1) := by rw [pow_succ]; ring
              rw [this]
              have h4 : (2 : ℝ) ≤ 2 ^ (E + 1) := by
                calc (2 : ℝ) = 2 ^ 1 := by norm_num
                  _ ≤ 2 ^ (E + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
              nlinarith
            · -- parent the outer mark (the tip is excluded by its weight)
              cases k with
              | zero => simp [outerPos, wt] at hwpar'; norm_num at hwpar'
              | succ k =>
                simp only [outerPos, wt] at hwpar; push_cast at hwpar
                refine (dist_lift_par_slot_le a x y n s (k + 1) j (by omega)).trans ?_
                nlinarith
    calc dist (lift a q) (lift a p)
        ≤ max (dist (lift a q) (lift a (par q))) (dist (lift a (par q)) (lift a p)) :=
          dist_le_max _ _ _
      _ ≤ 2 ^ (E + 1) * η := max_le step ih'

/-- The action of the acting group on `Pt`. -/
def act (g : Gsub) (p : Pt) : Pt := (g : Equiv.Perm Pt) p

/-- Points of the slots attached to `p`, used to pin down the shifts near `p`. -/
def pins (p : Pt) : Finset Pt :=
  (adj p).image fun t => .fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0)

theorem eq_of_agree_pin {a b : Slot → ℤ} {t : Slot}
    (h : lift a (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0)) =
      lift b (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0))) : a t = b t := by
  simp only [lift, shiftPos, zero_add, Pt.fan.injEq, Pos.slot.injEq, true_and] at h
  exact h.2.2

theorem continuous_act : Continuous fun x : Gsub × Pt => act x.1 x.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨σ0, p0⟩ => ?_
  obtain ⟨a0, ha0⟩ := exists_lift σ0
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  set E : ℕ := ∑ t ∈ adj p0, (a0 t).natAbs
  set η : ℝ := min (1 / 2) (min (wt p0 * 2⁻¹ ^ (E + 3)) (ε / 2 ^ (E + 2)))
  have hηpos : 0 < η := by
    have := wt_pos p0
    simp only [η, lt_min_iff]
    refine ⟨by norm_num, by positivity, by positivity⟩
  have hη1 : η ≤ 1 / 2 := min_le_left _ _
  have hη2 : η ≤ wt p0 * 2⁻¹ ^ (E + 3) := (min_le_right _ _).trans (min_le_left _ _)
  have hη3 : η ≤ ε / 2 ^ (E + 2) := (min_le_right _ _).trans (min_le_right _ _)
  have hηw : η ≤ wt p0 := hη2.trans (mul_le_of_le_one_right (wt p0).property
    (pow_le_one₀ (by norm_num) (by norm_num)))
  have hW := setOf_agree_mem_nhds σ0 (insert p0 (pins p0))
  have hB : Metric.ball p0 η ∈ 𝓝 p0 := Metric.ball_mem_nhds p0 hηpos
  rw [nhds_prod_eq]
  filter_upwards [prod_mem_prod hW hB] with ⟨g, q⟩ ⟨hg, hq⟩
  simp only [Set.mem_ofPred_eq, Finset.mem_insert] at hg
  simp only [Metric.mem_ball] at hq
  obtain ⟨a, ha⟩ := exists_lift g
  have hgp : (g : Equiv.Perm Pt) p0 = (σ0 : Equiv.Perm Pt) p0 := hg p0 (Or.inl rfl)
  have hE : ∀ t ∈ adj p0, (a t).natAbs ≤ E := by
    intro t ht
    have hpin := hg (.fan t.1 t.2.1 t.2.2.1 (.slot t.2.2.2.1 t.2.2.2.2 0))
      (Or.inr (Finset.mem_image_of_mem _ ht))
    rw [ha, ha0] at hpin
    rw [eq_of_agree_pin hpin]
    exact Finset.single_le_sum (f := fun t => (a0 t).natAbs) (fun _ _ => Nat.zero_le _) ht
  obtain ⟨hanc, hw⟩ := mem_anc_of_dist_lt hq hηw
  have key := dist_lift_le a p0 E hE hηpos.le hη1 hη2 q hanc hw
  change dist ((g : Equiv.Perm Pt) q) ((σ0 : Equiv.Perm Pt) p0) < ε
  rw [← hgp, ha]
  calc dist (lift a q) (lift a p0) ≤ 2 ^ (E + 1) * η := key
    _ ≤ 2 ^ (E + 1) * (ε / 2 ^ (E + 2)) := by gcongr
    _ = ε / 2 := by rw [pow_succ 2 (E + 1)]; field_simp
    _ < ε := by linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0465
