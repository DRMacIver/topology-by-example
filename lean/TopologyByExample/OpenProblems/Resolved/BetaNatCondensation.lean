/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Resolved.BoundedCodes
import Mathlib.Topology.Compactification.StoneCech

/-!
# A condensation of `C_p(βℕ)` onto a compact space

There is a continuous bijection of `C_p(βℕ)` onto a countable power of the circle group `ℝ / ℤ`.

Divide the natural numbers into one additional point and countably many infinite rows, and choose a
free or principal ultrafilter on each row. A continuous function on `βℕ` is determined by its value
at the additional point, its values at the chosen ultrafilters and the differences between its
other values and the value at the ultrafilter of the same row. These differences converge to zero
along the ultrafilters. Take their classes modulo one and add, in each row, a sequence of
continuous functions of the data which converges along the ultrafilter to an element of the circle
group which is assigned to the data in advance. This defines the map. From a sequence in the circle
group one recovers first the limits along the ultrafilters; these limits are codes for the values at
the additional point and at the ultrafilters, and for the integers which are nearest to the
differences. Then the fractional parts of the differences are found by recursion. Since every
function is a limit along some ultrafilter of continuous functions of a fixed sequence, no
restriction on the codes is needed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function

public section

namespace TopologyByExample.OpenProblems.Resolved.BetaNatCondensation

open TkachukCpOpenProblems

/-! ### Real numbers modulo one -/

/-- A real number is determined by its class modulo one and the nearest integer. -/
private theorem eq_of_coe_eq {a b : ℝ} (h : (a : UnitAddCircle) = b) (hr : round a = round b) :
    a = b := by
  obtain ⟨n, hn⟩ := AddCircle.coe_eq_zero_iff (1 : ℝ) |>.mp
    (show ((a - b : ℝ) : UnitAddCircle) = 0 by rw [AddCircle.coe_sub, h, sub_self])
  have h1 : a = b + n := by
    rw [zsmul_eq_mul, mul_one] at hn
    linarith
  rw [h1, round_add_intCast] at hr
  have h2 : n = 0 := by linarith
  rw [h1, h2, Int.cast_zero, add_zero]

/-- Each class modulo one contains a real number with a given nearest integer. -/
private theorem exists_coe_eq (c : UnitAddCircle) (n : ℤ) :
    ∃ a : ℝ, (a : UnitAddCircle) = c ∧ round a = n := by
  obtain ⟨b, rfl⟩ := QuotientAddGroup.mk_surjective c
  refine ⟨b + (n - round b : ℤ), ?_, ?_⟩
  · refine (AddCircle.coe_add 1 _ _).trans ?_
    rw [show (((n - round b : ℤ) : ℝ) : UnitAddCircle) = 0 from
      (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨n - round b, by simp⟩, add_zero]
  · rw [round_add_intCast]
    ring

/-- Real numbers whose nearest integer is zero converge to zero if their classes do. -/
private theorem tendsto_zero {p : Ultrafilter ℕ} {a : ℕ → ℝ} (hr : ∀ᶠ k in p, round (a k) = 0)
    (h : Tendsto (fun k ↦ (a k : UnitAddCircle)) p (𝓝 0)) : Tendsto a p (𝓝 0) := by
  refine tendsto_zero_iff_abs_tendsto_zero a |>.mpr ?_
  refine (tendsto_zero_iff_norm_tendsto_zero.mp h).congr' ?_
  filter_upwards [hr] with k hk
  rw [UnitAddCircle.norm_eq, hk, Int.cast_zero, sub_zero, comp_apply]

/-! ### The condensation of the space of data -/

/-- The data which come from continuous functions: they are bounded, and the rows of the matrix
converge to zero along the ultrafilters. -/
private def IsGood (p : ℕ → Ultrafilter ℕ) (w : Data) : Prop :=
  (∃ B : ℝ, (∀ j, |w.2.1 j| ≤ B) ∧ ∀ j k, |w.2.2 j k| ≤ B) ∧ ∀ j, Tendsto (w.2.2 j) (p j) (𝓝 0)

private theorem IsGood.fits {p : ℕ → Ultrafilter ℕ} {w : Data} (h : IsGood p w) : Fits p w := by
  obtain ⟨⟨B, h1, h2⟩, h3⟩ := h
  obtain ⟨N, hN⟩ := exists_nat_ge B
  refine ⟨⟨N, fun j ↦ (h1 j).trans hN⟩, ⟨N + 1, fun j k ↦ ?_⟩, fun j ↦ ?_⟩
  · have h4 := abs_le.mp (abs_sub_round (w.2.2 j k))
    have h5 := abs_le.mp ((h2 j k).trans hN)
    have h6 : |((round (w.2.2 j k) : ℤ) : ℝ)| ≤ N + 1 :=
      abs_le.mpr ⟨by linarith [h4.2, h5.1], by linarith [h4.1, h5.2]⟩
    exact_mod_cast h6
  · filter_upwards [(h3 j).eventually (Metric.ball_mem_nhds 0 (by norm_num : (0 : ℝ) < 1 / 2))]
      with k hk
    rw [dist_zero_right, Real.norm_eq_abs, abs_lt] at hk
    exact round_eq_zero_iff.mpr ⟨by linarith [hk.1], by linarith [hk.2]⟩

/-- Recursion along the natural numbers. -/
private theorem exists_rec {A : Type} [Inhabited A] (Φ : ℕ → (ℕ → A) → A)
    (hΦ : ∀ i g g', (∀ i' < i, g i' = g' i') → Φ i g = Φ i g') : ∃ z : ℕ → A, ∀ i, z i = Φ i z := by
  classical
  let step (i : ℕ) (ih : ∀ i' < i, A) : A := Φ i fun i' ↦ if h : i' < i then ih i' h else default
  refine ⟨wellFounded_lt.fix step, fun i ↦ (wellFounded_lt.fix_eq step i).trans ?_⟩
  exact hΦ i _ _ fun i' hi' ↦ dite_eq_left hi'

/-- There is a continuous map on the space of data which is a bijection of the set of good data onto
a compact space. -/
private theorem exists_map : ∃ (p : ℕ → Ultrafilter ℕ) (Ψ : Data → ℕ → ℕ → UnitAddCircle),
    Continuous Ψ ∧ BijOn Ψ {w | IsGood p w} univ := by
  obtain ⟨ρ, p, C, hρ, hloc, hlim, huniq, hex⟩ := exists_codes
  let Ψ (w : Data) (j k : ℕ) : UnitAddCircle :=
    (w.2.2 j k : UnitAddCircle) + (ρ k w : UnitAddCircle)
  have hΨ {w : Data} (hw : IsGood p w) (j : ℕ) : Tendsto (Ψ w j) (p j) (𝓝 (C j w)) := by
    have h1 := (((AddCircle.continuous_mk' (1 : ℝ)).tendsto _).comp (hw.2 j)).add (hlim j w)
    rwa [map_zero, zero_add] at h1
  refine ⟨p, Ψ, ?_, fun _ _ ↦ mem_univ _, fun w hw w' hw' h ↦ ?_, fun x _ ↦ ?_⟩
  · refine continuous_pi fun j ↦ continuous_pi fun k ↦ ?_
    refine ((AddCircle.continuous_mk' (1 : ℝ)).comp ?_).add
      ((AddCircle.continuous_mk' (1 : ℝ)).comp (hρ k))
    fun_prop
  · obtain ⟨h1, h2, h3⟩ := huniq w w' hw.fits hw'.fits fun j ↦
      tendsto_nhds_unique (hΨ hw j) (h ▸ hΨ hw' j)
    obtain ⟨s, t, y⟩ := w
    obtain ⟨s', t', y'⟩ := w'
    obtain rfl : s = s' := h1
    obtain rfl : t = t' := h2
    have key (i : ℕ) : ∀ j k, Nat.pair j k = i → y j k = y' j k := by
      induction i using Nat.strong_induction_on with
      | _ i ih =>
        rintro j k rfl
        refine eq_of_coe_eq ?_ (h3 j k)
        have h4 : ρ k (s, t, y) = ρ k (s, t, y') := hloc k s t y y' fun j' l hl ↦
          ih _ (hl.trans_le (Nat.right_le_pair j k)) j' l rfl
        have h5 : (y j k : UnitAddCircle) + (ρ k (s, t, y) : UnitAddCircle) =
          (y' j k : UnitAddCircle) + (ρ k (s, t, y') : UnitAddCircle) :=
            congrFun (congrFun h j) k
        rw [h4] at h5
        exact add_right_cancel h5
    rw [show y = y' from funext fun j ↦ funext fun k ↦ key _ j k rfl]
  · let c (j : ℕ) : UnitAddCircle := (Ultrafilter.map (x j) (p j)).lim
    have hc (j : ℕ) : Tendsto (x j) (p j) (𝓝 (c j)) := (Ultrafilter.map (x j) (p j)).le_nhds_lim
    obtain ⟨s, t, n, hn⟩ := hex c
    choose a ha har using exists_coe_eq
    obtain ⟨z, hz⟩ := exists_rec (fun i g ↦ a (x i.unpair.1 i.unpair.2 -
        (ρ i.unpair.2 (s, t, fun j k ↦ g (Nat.pair j k)) : UnitAddCircle))
          (n i.unpair.1 i.unpair.2))
      fun i g g' h ↦ by
        rw [hloc i.unpair.2 s t _ _ fun j l hl ↦ h _ (hl.trans_le (Nat.unpair_right_le i))]
    let y (j k : ℕ) : ℝ := z (Nat.pair j k)
    have hy (j k : ℕ) : y j k = a (x j k - (ρ k (s, t, y) : UnitAddCircle)) (n j k) := by
      have h1 := hz (Nat.pair j k)
      rwa [Nat.unpair_pair] at h1
    have hr (j k : ℕ) : round (y j k) = n j k := by rw [hy, har]
    have hx (j k : ℕ) : (y j k : UnitAddCircle) = x j k - (ρ k (s, t, y) : UnitAddCircle) := by
      rw [hy, ha]
    obtain ⟨⟨⟨B, hB⟩, ⟨B', hB'⟩, h0⟩, hC⟩ := hn y hr
    refine ⟨(s, t, y), ⟨⟨B + B' + 1, fun j ↦ ?_, fun j k ↦ ?_⟩, fun j ↦ ?_⟩, ?_⟩
    · exact (hB j).trans (by linarith [Nat.cast_nonneg (α := ℝ) B'])
    · have h1 : |((round (y j k) : ℤ) : ℝ)| ≤ B' := by exact_mod_cast hB' j k
      have h2 := abs_le.mp h1
      have h3 := abs_le.mp (abs_sub_round (y j k))
      have h4 := Nat.cast_nonneg (α := ℝ) B
      exact abs_le.mpr ⟨by linarith [h2.1, h3.1], by linarith [h2.2, h3.2]⟩
    · refine tendsto_zero (h0 j) ?_
      have h1 := (hc j).sub (hlim j (s, t, y))
      rw [hC, sub_self] at h1
      exact h1.congr fun k ↦ (hx j k).symm
    · funext j k
      change (y j k : UnitAddCircle) + (ρ k (s, t, y) : UnitAddCircle) = x j k
      rw [hx, sub_add_cancel]

/-! ### Continuous functions on `βℕ` -/

/-- A bounded function on the natural numbers has a continuous extension. -/
private theorem exists_extension {v : ℕ → ℝ} {B : ℝ} (hv : ∀ i, |v i| ≤ B) :
    ∃ f : Ultrafilter ℕ → ℝ, Continuous f ∧ ∀ i, f (pure i) = v i := by
  let v' (i : ℕ) : Icc (-B) B := ⟨v i, abs_le.mp (hv i)⟩
  exact ⟨fun u ↦ (Ultrafilter.extend v' u).val,
    continuous_subtypeVal.comp (continuous_ultrafilter_extend v'), fun i ↦
      congrArg Subtype.val (congrFun (ultrafilter_extend_extends v') i)⟩

/-- **TBE-OP-1095.** There is a continuous bijection of the function space of the Stone–Čech
compactification of the natural numbers onto a compact Hausdorff space. -/
theorem op1095 : CpBetaNatCondensesOntoCompact := by
  obtain ⟨p, Ψ, hΨ, hb⟩ := exists_map
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Option (ℕ × ℕ)) := ⟨(Denumerable.eqv _).symm⟩
  let i (j k : ℕ) : ℕ := e.symm (some (j, k))
  let q (j : ℕ) : Ultrafilter ℕ := (p j).map (i j)
  let W (f : CpSpace (Ultrafilter ℕ)) : Data :=
    (f.val (pure (e.symm none)), fun j ↦ f.val (q j), fun j k ↦ f.val (pure (i j k)) - f.val (q j))
  have hval (u : Ultrafilter ℕ) : Continuous fun f : CpSpace (Ultrafilter ℕ) ↦ f.val u :=
    (continuous_apply u).comp continuous_subtypeVal
  have hW : Continuous W := (hval _).prodMk ((continuous_pi fun j ↦ hval _).prodMk
    (continuous_pi fun j ↦ continuous_pi fun k ↦ (hval _).sub (hval _)))
  have hq {f : Ultrafilter ℕ → ℝ} (hf : Continuous f) (j : ℕ) :
      Tendsto (fun k ↦ f (pure (i j k))) (p j) (𝓝 (f (q j))) :=
    (hf.tendsto (q j)).comp ((Ultrafilter.tendsto_pure_self (q j)).comp tendsto_map)
  have hWb : BijOn W univ {w | IsGood p w} := by
    refine ⟨fun f _ ↦ ⟨?_, fun j ↦ ?_⟩, fun f _ g _ h ↦ ?_, fun w hw ↦ ?_⟩
    · obtain ⟨B, hB⟩ := isCompact_univ.exists_bound_of_continuousOn f.property.continuousOn
      have hB' (u : Ultrafilter ℕ) : |f.val u| ≤ B := hB u (mem_univ u)
      refine ⟨B + B, fun j ↦ (hB' _).trans (le_add_of_nonneg_left ((abs_nonneg _).trans
        (hB' (pure 0)))), fun j k ↦ (abs_sub _ _).trans (add_le_add (hB' _) (hB' _))⟩
    · have h1 := (hq f.property j).sub_const (f.val (q j))
      rwa [sub_self] at h1
    · have h1 : f.val (pure (e.symm none)) = g.val (pure (e.symm none)) := congrArg Prod.fst h
      have h2 (j : ℕ) : f.val (q j) = g.val (q j) :=
        congrFun (congrArg (fun w : Data ↦ w.2.1) h) j
      have h3 (j k : ℕ) : f.val (pure (i j k)) = g.val (pure (i j k)) := by
        have h4 : f.val (pure (i j k)) - f.val (q j) = g.val (pure (i j k)) - g.val (q j) :=
          congrFun (congrFun (congrArg (fun w : Data ↦ w.2.2) h) j) k
        rw [h2] at h4
        exact sub_left_injective h4
      refine Subtype.ext (denseRange_pure.equalizer f.property g.property (funext fun a ↦ ?_))
      obtain ⟨o, rfl⟩ := e.symm.surjective a
      rcases o with _ | ⟨j, k⟩
      · exact h1
      · exact h3 j k
    · obtain ⟨s, t, y⟩ := w
      obtain ⟨⟨B, h1, h2⟩, h3⟩ := hw
      let v (a : ℕ) : ℝ := (e a).elim s fun jk ↦ y jk.1 jk.2 + t jk.1
      have hv (a : ℕ) : |v a| ≤ |s| + (B + B) := by
        have h0 : 0 ≤ B := (abs_nonneg _).trans (h1 0)
        change |(e a).elim s fun jk ↦ y jk.1 jk.2 + t jk.1| ≤ _
        rcases e a with _ | ⟨j, k⟩
        · exact le_add_of_nonneg_right (add_nonneg h0 h0)
        · exact ((abs_add_le _ _).trans (add_le_add (h2 j k) (h1 j))).trans
            (le_add_of_nonneg_left (abs_nonneg s))
      obtain ⟨f, hf, hfv⟩ := exists_extension hv
      have h4 (j k : ℕ) : f (pure (i j k)) = y j k + t j := by
        rw [hfv]
        simp [v, i]
      have h5 (j : ℕ) : f (q j) = t j := by
        refine tendsto_nhds_unique (hq hf j) ?_
        simp only [h4]
        simpa using (h3 j).add_const (t j)
      refine ⟨⟨f, hf⟩, mem_univ _, Prod.ext ?_ (Prod.ext (funext h5) (funext fun j ↦
        funext fun k ↦ ?_))⟩
      · change f (pure (e.symm none)) = s
        rw [hfv]
        simp [v]
      · change f (pure (i j k)) - f (q j) = y j k
        rw [h4, h5, add_sub_cancel_right]
  exact ⟨ℕ → ℕ → UnitAddCircle, inferInstance, inferInstance, inferInstance, Ψ ∘ W, hΨ.comp hW,
    bijOn_univ.mp (hb.comp hWb)⟩

end TopologyByExample.OpenProblems.Resolved.BetaNatCondensation
