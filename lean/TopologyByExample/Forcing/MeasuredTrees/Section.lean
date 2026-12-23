/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Fusion
public import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.Linarith

/-!
# Restricted masses and sections of closed sets

A set of finite binary sequences closed under initial parts gives a closed subset of the Cantor
space, and a mass can be restricted to this subset. The restriction of a nearly fair mass is
nearly fair.

Let a closed subset of the plane be given by a relation `W` between sequences of equal length, and
let `m` and `l` be masses. If the set has positive product mass, then it almost fills a rectangle
with positive sides. So on a part of the first side of positive mass, all sections are large. Now
let `m'` be any mass concentrated on this part. By a second application, a part of the second side
of positive mass consists of points whose sections are large for `m'`. This is used for forcing with
nearly fair masses: `m'` may be chosen in a given dense set after the part of the first side is
fixed.

* `restrict`: the restriction of a mass, `NearlyFair.restrict`.
* `exists_rectangle`: a closed set of positive product mass almost fills a rectangle.
* `large`, `exists_large`: the part where the sections are large.
* `large_of_supp`: the second application.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology Set

namespace TopologyByExample.MeasuredTrees

variable {m l r : List Bool → ℝ} {C : Set (List Bool)} {s t u v : List Bool} {j k n : ℕ}
  {W : List Bool → List Bool → Prop} {ε η : ℝ}

/-- Sums over two levels can be interchanged. -/
theorem sumAt_comm {f : List Bool → List Bool → ℝ} :
    sumAt (fun t ↦ sumAt (f t) s j) u k = sumAt (fun v ↦ sumAt (f · v) u k) s j := by
  induction k generalizing u with
  | zero => rfl
  | succ k ih => simp only [sumAt, ih, sumAt_add]

/-! ### Restricted masses -/

/-- The set contains the initial parts of its members. -/
@[expose] def Closed (C : Set (List Bool)) : Prop := ∀ t ∈ C, ∀ s, s <+: t → s ∈ C

/-- The mass of the part of a closed set above a sequence. -/
@[expose] noncomputable def restrict (m : List Bool → ℝ) (C : Set (List Bool)) (s : List Bool) :
    ℝ := ⨅ k, sumAt (C.indicator m) s k

section Restrict

variable (hm : IsMass m) (hC : Closed C)

include hm

private theorem indicator_nonneg' (t : List Bool) : 0 ≤ C.indicator m t :=
  indicator_nonneg (fun t _ ↦ hm.nonneg t) t

private theorem bddBelow_sums : BddBelow (range (sumAt (C.indicator m) s)) :=
  ⟨0, forall_mem_range.mpr fun _ ↦ sumAt_nonneg (indicator_nonneg' hm)⟩

theorem restrict_nonneg : 0 ≤ restrict m C s :=
  le_ciInf fun _ ↦ sumAt_nonneg (indicator_nonneg' hm)

theorem restrict_le_indicator : restrict m C s ≤ C.indicator m s :=
  ciInf_le (bddBelow_sums hm) 0

theorem restrict_le : restrict m C s ≤ m s :=
  (restrict_le_indicator hm).trans (indicator_le_self' (fun t _ ↦ hm.nonneg t) s)

theorem mem_of_restrict (h : 0 < restrict m C s) : s ∈ C := by
  by_contra hs
  exact (h.trans_le (restrict_le_indicator hm)).ne' (indicator_of_notMem hs m)

include hC

private theorem antitone_sums : Antitone (sumAt (C.indicator m) s) := by
  refine antitone_nat_of_succ_le fun k ↦ ?_
  rw [sumAt_succ]
  refine sumAt_le fun t _ _ ↦ ?_
  by_cases ht : t ∈ C
  · rw [indicator_of_mem ht, ← hm.add]
    exact add_le_add (indicator_le_self' (fun t _ ↦ hm.nonneg t) _)
      (indicator_le_self' (fun t _ ↦ hm.nonneg t) _)
  · have h (b : Bool) : t ++ [b] ∉ C := fun h ↦ ht (hC _ h t (List.prefix_append _ _))
    rw [indicator_of_notMem ht, indicator_of_notMem (h false), indicator_of_notMem (h true),
      add_zero]

/-- The restriction is the limit of the sums over the levels. -/
theorem tendsto_restrict : Tendsto (sumAt (C.indicator m) s) atTop (𝓝 (restrict m C s)) :=
  tendsto_atTop_ciInf (antitone_sums hm hC) (bddBelow_sums hm)

theorem isMass_restrict : IsMass (restrict m C) := by
  refine ⟨fun s ↦ restrict_nonneg hm, fun s ↦ ?_⟩
  have h (s : List Bool) := tendsto_restrict hm hC (s := s)
  exact tendsto_nhds_unique ((h _).add (h _)) ((tendsto_add_atTop_iff_nat 1).mpr (h s))

/-- A bound for the sums over the high levels is a bound for the restriction. -/
theorem le_restrict {c : ℝ} (n : ℕ) (h : ∀ k ≥ n, c ≤ sumAt (C.indicator m) s k) :
    c ≤ restrict m C s :=
  le_ciInf fun k ↦ (h _ (le_max_left n k)).trans (antitone_sums hm hC (le_max_right n k))

end Restrict

/-- **The restriction of a nearly fair mass to a closed set is nearly fair.** -/
theorem NearlyFair.restrict (hm : NearlyFair m) (hC : Closed C) : NearlyFair (restrict m C) :=
  hm.of_le (isMass_restrict hm.toIsMass hC) zero_le_one fun _ ↦
    (restrict_le hm.toIsMass).trans (one_mul _).ge

/-! ### Closed subsets of the plane -/

/-- The relation between sequences of equal length is closed under initial parts. -/
@[expose] def Closed₂ (W : List Bool → List Bool → Prop) : Prop :=
  ∀ t v, W t v → ∀ t' v', t' <+: t → v' <+: v → t'.length = v'.length → W t' v'

theorem Closed₂.flip (hW : Closed₂ W) : Closed₂ fun v t ↦ W t v :=
  fun v t h v' t' h1 h2 h3 ↦ hW t v h t' v' h2 h1 h3.symm

open scoped Classical in
/-- The mass of the part of the section at `t` which lies above `s`, at the level `k` above `s`. -/
@[expose] noncomputable def sec (W : List Bool → List Bool → Prop) (l : List Bool → ℝ)
    (t s : List Bool) (k : ℕ) : ℝ := sumAt (fun v ↦ if W t v then l v else 0) s k

/-- The product mass of the part of the set in a rectangle, at the level `k` above its sides. -/
@[expose] noncomputable def mass₂ (W : List Bool → List Bool → Prop) (m l : List Bool → ℝ)
    (u s : List Bool) (k : ℕ) : ℝ := sumAt (fun t ↦ m t * sec W l t s k) u k

theorem sec_nonneg (hl : IsMass l) : 0 ≤ sec W l t s k := sumAt_nonneg fun v ↦ by
  split_ifs
  exacts [hl.nonneg v, le_rfl]

theorem sec_le (hl : IsMass l) : sec W l t s k ≤ l s := by
  rw [← hl.sumAt_eq (s := s) (k := k)]
  refine sumAt_le fun v _ _ ↦ ?_
  split_ifs
  exacts [le_rfl, hl.nonneg v]

/-- Sections decrease along the initial parts. -/
theorem sec_anti (hW : Closed₂ W) (hl : IsMass l) (hu : u <+: t) (huk : u.length = s.length + k) :
    sec W l t s (k + j) ≤ sec W l u s k := by
  rw [sec, sumAt_sumAt]
  refine sumAt_le fun v _ hv ↦ ?_
  split_ifs with h
  · exact sec_le hl
  · refine le_trans (sumAt_le fun w hvw _ ↦ ?_) (sumAt_mul (C := 0) (f := fun _ ↦ 0)
      (s := v) (k := j)).le |>.trans (zero_mul _).le
    rw [ite_eq_right fun h1 ↦ h (hW _ _ h1 _ _ hu hvw (huk.trans hv.symm)), zero_mul]

theorem mass₂_flip : mass₂ (fun v t ↦ W t v) l m s u k = mass₂ W m l u s k := by
  classical
  simp only [mass₂, sec, ← sumAt_mul]
  rw [sumAt_comm]
  refine sumAt_congr fun t _ _ ↦ sumAt_congr fun v _ _ ↦ ?_
  split_ifs
  exacts [mul_comm _ _, by simp]

section Rectangle

variable (hW : Closed₂ W) (hm : IsMass m) (hl : IsMass l)

include hm hl

theorem mass₂_nonneg : 0 ≤ mass₂ W m l u s k :=
  sumAt_nonneg fun t ↦ mul_nonneg (hm.nonneg t) (sec_nonneg hl)

theorem mass₂_le : mass₂ W m l u s k ≤ m u * l s := by
  rw [mul_comm, ← hm.sumAt_eq (s := u) (k := k), ← sumAt_mul]
  exact sumAt_le fun t _ _ ↦ by
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_right (sec_le hl) (hm.nonneg t)

include hW

/-- The product mass decreases with the level. -/
theorem mass₂_antitone (h : u.length = s.length) : Antitone (mass₂ W m l u s) := by
  refine antitone_nat_of_succ_le fun k ↦ ?_
  rw [mass₂, sumAt_succ]
  refine sumAt_le fun t _ ht ↦ ?_
  have h1 (b : Bool) : sec W l (t ++ [b]) s (k + 1) ≤ sec W l t s k :=
    sec_anti hW hl (List.prefix_append _ _) (by omega)
  rw [← hm.add t, add_mul]
  exact add_le_add (mul_le_mul_of_nonneg_left (h1 _) (hm.nonneg _))
    (mul_le_mul_of_nonneg_left (h1 _) (hm.nonneg _))

omit hW hm hl in
private theorem mass₂_split : mass₂ W m l [] [] (n + k) =
    sumAt (fun u ↦ sumAt (fun s ↦ mass₂ W m l u s k) [] n) [] n := by
  rw [mass₂, sumAt_sumAt]
  refine sumAt_congr fun u _ _ ↦ ?_
  simp only [mass₂]
  rw [← sumAt_comm (f := fun t s ↦ m t * sec W l t s k)]
  refine sumAt_congr fun t _ _ ↦ ?_
  rw [sumAt_mul, sec, sumAt_sumAt]
  rfl

/-- **A closed set of positive product mass almost fills a rectangle.** -/
theorem exists_rectangle {c : ℝ} (hc : 0 < c) (h : ∀ k, c ≤ mass₂ W m l [] [] k) (hη : 0 < η) :
    ∃ u s : List Bool, u.length = s.length ∧ 0 < m u ∧ 0 < l s ∧
      ∀ k, (1 - η) * (m u * l s) ≤ mass₂ W m l u s k := by
  have hanti := mass₂_antitone hW hm hl (u := []) (s := []) rfl
  have hbd : BddBelow (range (mass₂ W m l [] [])) := ⟨c, forall_mem_range.mpr h⟩
  have hlim := tendsto_atTop_ciInf hanti hbd
  have hpos : 0 < ⨅ k, mass₂ W m l [] [] k := hc.trans_le (le_ciInf h)
  obtain ⟨n, hn⟩ := ((hlim.const_mul (1 - η)).eventually_lt_const
    (show (1 - η) * (⨅ k, mass₂ W m l [] [] k) < ⨅ k, mass₂ W m l [] [] k by nlinarith)).exists
  by_contra! hcon
  -- each rectangle of the level `n` loses a part of its mass
  have h1 (u s : List Bool) (hu : u.length = n) (hs : s.length = n) :
      ∃ k, mass₂ W m l u s k ≤ (1 - η) * mass₂ W m l u s 0 := by
    rcases (mass₂_nonneg hm hl (W := W) (u := u) (s := s) (k := 0)).eq_or_lt with h0 | h0
    · exact ⟨0, by rw [← h0, mul_zero]⟩
    have h2 : W u s := by
      by_contra hus
      simp [mass₂, sec, sumAt, hus] at h0
    have h3 : mass₂ W m l u s 0 = m u * l s := by simp [mass₂, sec, sumAt, h2]
    rw [h3] at h0 ⊢
    have hmu : 0 < m u := (hm.nonneg u).lt_of_ne fun h ↦ by simp [← h] at h0
    obtain ⟨k, hk⟩ := hcon u s (hu.trans hs.symm) hmu (pos_of_mul_pos_right h0 hmu.le)
    exact ⟨k, hk.le⟩
  choose! K hK using h1
  have hf : {t : List Bool | t.length = n}.Finite :=
    (List.finite_length_le Bool n).subset fun t ht ↦ le_of_eq ht
  obtain ⟨B, hB⟩ := ((hf.prod hf).image fun p : List Bool × List Bool ↦ K p.1 p.2).bddAbove
  have h2 : mass₂ W m l [] [] (n + B) ≤ (1 - η) * mass₂ W m l [] [] (n + 0) := by
    rw [mass₂_split, mass₂_split, ← sumAt_mul]
    refine sumAt_le fun u _ hu ↦ ?_
    rw [← sumAt_mul]
    refine sumAt_le fun s _ hs ↦ ?_
    rw [List.length_nil, Nat.zero_add] at hu hs
    exact (mass₂_antitone hW hm hl (hu.trans hs.symm) (hB ⟨(u, s), ⟨hu, hs⟩, rfl⟩)).trans
      (hK u s hu hs)
  exact (h2.trans_lt hn).not_ge (ciInf_le hbd _)

end Rectangle

/-! ### Large sections -/

/-- The sequences above `u` whose sections fill the interval above `s` up to a part `ε`, and all
sequences which do not lie above `u`. -/
@[expose] def large (W : List Bool → List Bool → Prop) (l : List Bool → ℝ) (u s : List Bool)
    (ε : ℝ) : Set (List Bool) :=
  {t | u <+: t → ∀ k, t.length = s.length + k → (1 - ε) * l s ≤ sec W l t s k}

theorem closed_large (hW : Closed₂ W) (hl : IsMass l) :
    Closed (large W l u s ε) := by
  intro t ht t' ht' hu k hk
  obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le ht'.length_le
  exact (ht (hu.trans ht') (k + j) (by omega)).trans (sec_anti hW hl ht' hk)

/-- **The part with large sections has positive mass.** -/
theorem exists_large (hW : Closed₂ W) (hm : IsMass m) (hl : IsMass l) (h : u.length = s.length)
    (hu : 0 < m u) (hs : 0 < l s) (hηε : η < ε) (hε : 0 < ε)
    (hr : ∀ k, (1 - η) * (m u * l s) ≤ mass₂ W m l u s k) :
    0 < restrict (cone m u) (large W l u s ε) [] := by
  classical
  have hc := hm.cone (w := u)
  refine lt_of_lt_of_le (show 0 < (ε - η) / ε * m u from
    mul_pos (div_pos (sub_pos.mpr hηε) hε) hu) (le_restrict hc (closed_large hW hl) u.length ?_)
  intro k hk
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hk
  let f := (large W l u s ε).indicator m
  have h1 : sumAt f u k ≤ sumAt ((large W l u s ε).indicator (cone m u)) [] (u.length + k) := by
    refine le_trans (le_of_eq (sumAt_congr fun t ht _ ↦ ?_)) (sumAt_le_sumAt_nil fun t ↦
      indicator_nonneg (fun t _ ↦ hc.nonneg t) t)
    simp only [f, indicator, cone_of_prefix ht]
  refine le_trans ?_ h1
  have h2 : mass₂ W m l u s k ≤ sumAt (fun t ↦ (1 - ε) * l s * m t + ε * l s * f t) u k := by
    refine sumAt_le fun t ht htk ↦ ?_
    have hmt := hm.nonneg t
    by_cases htl : t ∈ large W l u s ε
    · simp only [f, indicator_of_mem htl]
      have := mul_le_mul_of_nonneg_left (sec_le hl (W := W) (t := t) (s := s) (k := k)) hmt
      linarith
    · simp only [f, indicator_of_notMem htl, mul_zero, add_zero]
      have h3 : sec W l t s k < (1 - ε) * l s := by
        by_contra! h3
        refine htl fun _ k' hk' ↦ ?_
        obtain rfl : k' = k := by omega
        exact h3
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_right h3.le hmt
  rw [sumAt_add, sumAt_mul, sumAt_mul, hm.sumAt_eq] at h2
  have h3 := (hr k).trans h2
  have h4 : l s * ((ε - η) * m u) ≤ l s * (ε * sumAt f u k) := by linarith
  rw [div_mul_eq_mul_div, div_le_iff₀ hε, mul_comm _ ε]
  exact le_of_mul_le_mul_left h4 hs

/-- **Exchange of the sides.** Let `m'` be a mass concentrated on sequences above `u` with large
sections. Then the part of the other side whose sections are large for `m'` has positive mass. -/
theorem large_of_supp {m' : List Bool → ℝ} (hW : Closed₂ W) (hm' : IsMass m') (hl : IsMass l)
    (h : u.length = s.length) (hu : 0 < m' u) (hs : 0 < l s) (hηε : η < ε) (hε : 0 < ε)
    (hsupp : supp m' ⊆ large W l u s η) :
    0 < restrict (cone l s) (large (fun v t ↦ W t v) m' s u ε) [] := by
  refine exists_large hW.flip hl hm' h.symm hs hu hηε hε fun k ↦ ?_
  rw [mass₂_flip, ← hm'.sumAt_eq (s := u) (k := k), ← mul_assoc, ← sumAt_mul]
  refine sumAt_le fun t ht htk ↦ ?_
  rw [mul_comm]
  rcases (hm'.nonneg t).eq_or_lt with h0 | h0
  · rw [← h0, zero_mul, zero_mul]
  · exact mul_le_mul_of_nonneg_left (hsupp h0 ht k (by omega)) h0.le

end TopologyByExample.MeasuredTrees
