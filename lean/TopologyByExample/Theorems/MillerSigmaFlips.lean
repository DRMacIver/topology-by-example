/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerPlaneContinuum
import Mathlib.Tactic.TypeStar

/-!
# Partner flips on the codes of the planar Miller continuum

Every code `s : ℕ → Bool` indexes the arc `parameterMap ({s} × I)` of the planar Miller continuum.
Two involutions of Cantor space pair the arcs: `MillerCantor.flipFirst` (flipping the first bit)
makes the two arcs share their upper apex, and `low` (flipping the bit after the first true bit)
makes them share their lower apex. Both are homeomorphisms of Cantor space.

The group they generate is countable, and the orbit of every code is dense: the moves are the
moves of the Chinese rings puzzle, and the orbit of `s` contains every code that agrees with `s`
from some index on.

## Main declarations

* `MillerSigma.low`, `MillerSigma.lowHomeo`: the lower partner flip.
* `MillerSigma.parameterMap_flipFirst_one`, `MillerSigma.parameterMap_low_zero`: shared apexes.
* `MillerSigma.Reach`: the orbit of a code under the two flips.
* `MillerSigma.dense_reach`, `MillerSigma.exists_forall_reach_mem`: orbits are dense, and a
  comeagre set contains the whole orbit of some code.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerSigma

open MillerCantor MillerPlane

/-! ### The flips as homeomorphisms -/

/-- Flipping the first bit twice is the identity. -/
theorem flipFirst_flipFirst (s : ℕ → Bool) : flipFirst (flipFirst s) = s := by
  funext n
  cases n <;> simp [flipFirst, prepend]

/-- Flipping the first bit is continuous. -/
theorem continuous_flipFirst : Continuous flipFirst := by
  apply continuous_pi
  intro n
  cases n with
  | zero =>
    change Continuous (fun s : ℕ → Bool ↦ !(s 0))
    exact (continuous_of_discreteTopology : Continuous (fun b : Bool ↦ !b)).comp
      (continuous_apply 0)
  | succ n => exact continuous_apply (n + 1)

/-- Flipping the first bit as a homeomorphism of Cantor space. -/
def upHomeo : (ℕ → Bool) ≃ₜ (ℕ → Bool) where
  toFun := flipFirst
  invFun := flipFirst
  left_inv := flipFirst_flipFirst
  right_inv := flipFirst_flipFirst
  continuous_toFun := continuous_flipFirst
  continuous_invFun := continuous_flipFirst

open scoped Classical in
/-- The lower partner flip: flip the bit after the first true bit (and fix the zero sequence). -/
def low (s : ℕ → Bool) : ℕ → Bool :=
  fun k ↦ if k ≠ 0 ∧ FirstTrue s (k - 1) then !(s k) else s k

theorem low_zero_index (s : ℕ → Bool) : low s 0 = s 0 := by
  simp [low]

open scoped Classical in
theorem low_succ (s : ℕ → Bool) (m : ℕ) :
    low s (m + 1) = if FirstTrue s m then !(s (m + 1)) else s (m + 1) := by
  simp [low]

open scoped Classical in
/-- Where the first true bit is `n`, the lower flip changes exactly the bit `n + 1`. -/
theorem low_of_firstTrue {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) (k : ℕ) :
    low s k = if k = n + 1 then !(s k) else s k := by
  classical
  cases k with
  | zero => simp [low]
  | succ m =>
    rw [low_succ]
    by_cases h : m = n
    · subst h; simp [hn]
    · have : ¬FirstTrue s m := fun hm ↦ h (hm.unique hn)
      simp [this, h]

/-- Without a true bit, the lower flip does nothing. -/
theorem low_of_not_firstTrue {s : ℕ → Bool} (h : ∀ n, ¬FirstTrue s n) : low s = s := by
  classical
  funext k
  cases k with
  | zero => exact low_zero_index s
  | succ m => rw [low_succ]; simp [h m]

theorem eq_false_of_forall_not_firstTrue {s : ℕ → Bool} (h : ∀ n, ¬FirstTrue s n) :
    s = fun _ ↦ false := by
  by_contra hs
  obtain ⟨n, hn⟩ := exists_firstTrue hs
  exact h n hn

/-- The lower flip preserves the position of the first true bit. -/
theorem firstTrue_low {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) : FirstTrue (low s) n := by
  refine ⟨?_, fun k hk ↦ ?_⟩
  · rw [low_of_firstTrue hn, ite_eq_right (by omega)]
    exact hn.1
  · rw [low_of_firstTrue hn, ite_eq_right (by omega)]
    exact hn.2 k hk

/-- The lower flip is an involution. -/
theorem low_low (s : ℕ → Bool) : low (low s) = s := by
  by_cases h : ∃ n, FirstTrue s n
  · obtain ⟨n, hn⟩ := h
    funext k
    rw [low_of_firstTrue (firstTrue_low hn), low_of_firstTrue hn]
    by_cases hk : k = n + 1 <;> simp [hk]
  · push Not at h
    rw [low_of_not_firstTrue h, low_of_not_firstTrue h]

/-- The lower flip is continuous. -/
theorem continuous_low : Continuous low := by
  classical
  apply continuous_pi
  intro k
  cases k with
  | zero =>
    have : (fun s : ℕ → Bool ↦ low s 0) = fun s ↦ s 0 := funext low_zero_index
    rw [this]
    exact continuous_apply 0
  | succ m =>
    simp_rw [low_succ]
    apply Continuous.if _
    · exact (continuous_of_discreteTopology : Continuous (fun b : Bool ↦ !b)).comp
        (continuous_apply (m + 1))
    · exact continuous_apply (m + 1)
    · intro s hs
      rw [(isClopen_firstTrue m).frontier_eq] at hs
      exact hs.elim

/-- The lower flip as a homeomorphism of Cantor space. -/
def lowHomeo : (ℕ → Bool) ≃ₜ (ℕ → Bool) where
  toFun := low
  invFun := low
  left_inv := low_low
  right_inv := low_low
  continuous_toFun := continuous_low
  continuous_invFun := continuous_low

/-! ### Shared apexes -/

/-- The upper apex of the arc with code `s`. -/
theorem parameterMap_one (s : ℕ → Bool) :
    parameterMap (s, 1) = (1 / 2, 2 + |coordinate s - 1 / 2|) := by
  rw [parameterMap_of_upper (by norm_num)]
  simp only [MillerPlane.upper, Set.Icc.coe_one]
  norm_num [arch]
  ring

/-- The lower apex of the arc with code `s`. -/
theorem parameterMap_zero (s : ℕ → Bool) :
    parameterMap (s, 0) = (center s, -2 - |coordinate s - center s|) := by
  rw [parameterMap_of_lower (by norm_num)]
  simp only [MillerPlane.lower, Set.Icc.coe_zero]
  norm_num [arch]
  ring

/-- Flipping the first bit gives an arc with the same upper apex. -/
theorem parameterMap_flipFirst_one (s : ℕ → Bool) :
    parameterMap (flipFirst s, 1) = parameterMap (s, 1) := by
  have h : |1 - coordinate s - 1 / 2| = |coordinate s - 1 / 2| := by
    rw [show (1 - coordinate s - 1 / 2 : ℝ) = -(coordinate s - 1 / 2) by ring, abs_neg]
  rw [parameterMap_one, parameterMap_one, coordinate_flipFirst, h]

/-- The tail of `low s` after the first true bit is the first-bit flip of the tail of `s`. -/
theorem tail_low {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    (fun k ↦ low s (n + 1 + k)) = flipFirst (fun k ↦ s (n + 1 + k)) := by
  funext k
  rw [low_of_firstTrue hn]
  cases k with
  | zero => simp [flipFirst, prepend]
  | succ k =>
    have : n + 1 + (k + 1) ≠ n + 1 := by omega
    simp [flipFirst, prepend, Nat.add_assoc]

/-- The lower flip does not change the lower-arch center. -/
theorem center_low (s : ℕ → Bool) : center (low s) = center s := by
  by_cases h : ∃ n, FirstTrue s n
  · obtain ⟨n, hn⟩ := h
    rw [center_of_firstTrue hn, center_of_firstTrue (firstTrue_low hn)]
  · push Not at h
    rw [low_of_not_firstTrue h]

/-- The two coordinates in a lower-flip pair are reflected about the center. -/
theorem coordinate_low_add (s : ℕ → Bool) :
    coordinate s + coordinate (low s) = 2 * center s := by
  by_cases h : ∃ n, FirstTrue s n
  · obtain ⟨n, hn⟩ := h
    rw [coordinate_firstTrue hn, coordinate_firstTrue (firstTrue_low hn), tail_low hn,
      coordinate_flipFirst, center_of_firstTrue hn]
    unfold centerCoefficient
    ring
  · push Not at h
    rw [low_of_not_firstTrue h, eq_false_of_forall_not_firstTrue h, coordinate_zero, center_zero]
    ring

/-- The lower flip gives an arc with the same lower apex. -/
theorem parameterMap_low_zero (s : ℕ → Bool) :
    parameterMap (low s, 0) = parameterMap (s, 0) := by
  rw [parameterMap_zero, parameterMap_zero, center_low]
  have h := coordinate_low_add s
  have : coordinate (low s) - center s = -(coordinate s - center s) := by linarith
  rw [this, abs_neg]

/-! ### Orbits -/

/-- The orbit relation: reachable by repeatedly applying the two flips. -/
def Reach (s : ℕ → Bool) : (ℕ → Bool) → Prop :=
  Relation.ReflTransGen (fun a b ↦ b = flipFirst a ∨ b = low a) s

theorem Reach.refl (s : ℕ → Bool) : Reach s s := Relation.ReflTransGen.refl

theorem Reach.trans {s t u : ℕ → Bool} (h : Reach s t) (h' : Reach t u) : Reach s u :=
  Relation.ReflTransGen.trans h h'

theorem Reach.step_up {s t : ℕ → Bool} (h : Reach s t) : Reach s (flipFirst t) :=
  Relation.ReflTransGen.tail h (Or.inl rfl)

theorem Reach.step_low {s t : ℕ → Bool} (h : Reach s t) : Reach s (low t) :=
  Relation.ReflTransGen.tail h (Or.inr rfl)

/-- The homeomorphism given by a word of flips. -/
def actHomeo : List Bool → ((ℕ → Bool) ≃ₜ (ℕ → Bool))
  | [] => Homeomorph.refl _
  | b :: w => (actHomeo w).trans (if b then upHomeo else lowHomeo)

/-- Every reachable code is the image of the start by a word of flips. -/
theorem Reach.exists_word {s t : ℕ → Bool} (h : Reach s t) : ∃ w, actHomeo w s = t := by
  induction h with
  | refl => exact ⟨[], rfl⟩
  | tail _ hbc ih =>
    obtain ⟨w, rfl⟩ := ih
    rcases hbc with rfl | rfl
    · exact ⟨true :: w, rfl⟩
    · exact ⟨false :: w, rfl⟩

/-- The key step of the Chinese rings: the orbit lets us change the bits below `N` freely, and
flip bit `N` while changing only the bits below it. -/
theorem reach_free_and_flip (N : ℕ) :
    (∀ s r : ℕ → Bool, (∀ k, N ≤ k → r k = s k) → Reach s r) ∧
    (∀ s : ℕ → Bool, ∃ s', Reach s s' ∧ s' N = !(s N) ∧ ∀ k, N < k → s' k = s k) := by
  induction N with
  | zero =>
    refine ⟨fun s r h ↦ ?_, fun s ↦ ?_⟩
    · have : r = s := funext fun k ↦ h k (Nat.zero_le k)
      rw [this]
      exact Reach.refl s
    · refine ⟨flipFirst s, (Reach.refl s).step_up, ?_, fun k hk ↦ ?_⟩
      · simp [flipFirst, prepend]
      · obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
        simp [flipFirst, prepend]
  | succ N ih =>
    obtain ⟨hP, hL⟩ := ih
    -- free below `N + 1`
    have hP' : ∀ s r : ℕ → Bool, (∀ k, N + 1 ≤ k → r k = s k) → Reach s r := by
      intro s r h
      by_cases hN : r N = s N
      · exact hP s r fun k hk ↦ by
          rcases Nat.eq_or_lt_of_le hk with rfl | hk
          · exact hN
          · exact h k hk
      · obtain ⟨s', hs', hs'N, hs'k⟩ := hL s
        refine hs'.trans (hP s' r fun k hk ↦ ?_)
        rcases Nat.eq_or_lt_of_le hk with rfl | hk
        · rw [hs'N]
          cases hrN : r N <;> cases hsN : s N <;> simp_all
        · rw [hs'k k hk]
          exact h k hk
    refine ⟨hP', fun s ↦ ?_⟩
    -- flip bit `N + 1`: clear the bits below `N`, make bit `N` true, then use `low`
    obtain ⟨s₁, hs₁, hs₁N, hs₁lt, hs₁k⟩ : ∃ s₁, Reach s s₁ ∧ s₁ N = true ∧ (∀ k < N, s₁ k = false) ∧
        ∀ k, N < k → s₁ k = s k := by
      by_cases hsN : s N = true
      · refine ⟨fun k ↦ if k < N then false else s k, hP s _ fun k hk ↦ by simp [not_lt.mpr hk],
          by simpa using hsN, fun k hk ↦ by simp [hk], fun k hk ↦ by simp [not_lt.mpr hk.le]⟩
      · obtain ⟨s', hs', hs'N, hs'k⟩ := hL s
        refine ⟨fun k ↦ if k < N then false else s' k,
          hs'.trans (hP s' _ fun k hk ↦ by simp [not_lt.mpr hk]), ?_, fun k hk ↦ by simp [hk],
          fun k hk ↦ by simp [not_lt.mpr hk.le, hs'k k hk]⟩
        simp [hs'N, hsN]
    have hft : FirstTrue s₁ N := ⟨hs₁N, hs₁lt⟩
    refine ⟨low s₁, hs₁.step_low, ?_, fun k hk ↦ ?_⟩
    · rw [low_of_firstTrue hft, ite_eq_left rfl, hs₁k (N + 1) (by omega)]
    · rw [low_of_firstTrue hft, ite_eq_right (by omega), hs₁k k (by omega)]

/-- Every orbit is dense in Cantor space. -/
theorem dense_reach (s : ℕ → Bool) : Dense {t | Reach s t} := by
  intro r
  let f : ℕ → ℕ → Bool := fun N k ↦ if k < N then r k else s k
  have hf : Filter.Tendsto f Filter.atTop (𝓝 r) := by
    rw [tendsto_pi_nhds]
    intro k
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop (k + 1)] with N hN
    simp only [f]
    rw [ite_eq_left (by omega)]
  refine mem_closure_of_tendsto hf (Filter.Eventually.of_forall fun N ↦ ?_)
  exact (reach_free_and_flip N).1 s (f N) fun k hk ↦ by simp [f, not_lt.mpr hk]

/-- A comeagre set of codes contains the whole orbit of some code. -/
theorem exists_forall_reach_mem {R : Set (ℕ → Bool)} (hR : IsMeagre Rᶜ) :
    ∃ s, ∀ t, Reach s t → t ∈ R := by
  have hm : IsMeagre (⋃ w : List Bool, actHomeo w ⁻¹' Rᶜ) :=
    isMeagre_iUnion fun w ↦
      hR.preimage_of_isOpenMap (actHomeo w).continuous (actHomeo w).isOpenMap
  obtain ⟨s, hs⟩ := (dense_of_mem_residual hm).nonempty
  refine ⟨s, fun t ht ↦ ?_⟩
  obtain ⟨w, rfl⟩ := ht.exists_word
  by_contra h
  exact hs (mem_iUnion.mpr ⟨w, h⟩)

end TopologyByExample.MillerSigma

end
end
