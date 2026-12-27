/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import TopologyByExample.OpenProblems.Resolved.ArbitraryLimits
import Mathlib.Analysis.Real.Cardinality

/-!
# Bounded data coded by limits along ultrafilters

Consider a real number, a bounded sequence of real numbers and a bounded matrix of integers such
that each row of the matrix vanishes almost everywhere for a given ultrafilter. There is a bijection
between the set of all such data and the set of all sequences in the circle group `ℝ / ℤ`. The
coordinates of this bijection are arbitrary functions, so they are limits, along suitable
ultrafilters, of continuous functions of real matrices, and these ultrafilters can be chosen
recursively in such a way that they are the given ones.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function
open Cardinal hiding univ

public section

namespace TopologyByExample.OpenProblems.Resolved.BetaNatCondensation

private theorem mk_circle : #UnitAddCircle = 𝔠 := by
  rw [mk_congr (AddCircle.equivIco (1 : ℝ) 0)]
  exact mk_Ico_real (by simp)

/-- A set of the size of the continuum is the image of the circle group. -/
private theorem exists_bijOn {A : Type} {S : Set A} (h : #S = 𝔠) :
    ∃ E : A → UnitAddCircle, BijOn E S univ := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.mp (h.trans mk_circle.symm)
  refine ⟨fun a ↦ if h : a ∈ S then e ⟨a, h⟩ else 0, fun _ _ ↦ mem_univ _, fun a ha b hb hab ↦ ?_,
    fun c _ ↦ ⟨(e.symm c).val, (e.symm c).property, ?_⟩⟩
  · simp only [dite_eq_left ha, dite_eq_left hb] at hab
    exact congrArg Subtype.val (e.injective hab)
  · simp only [Subtype.coe_prop, dite_eq_left, Subtype.coe_eta, Equiv.apply_symm_apply]

/-- The circle group has a partition into levels, and the points of level at least `m` are
indexed by the real numbers. -/
private theorem exists_levels : ∃ (μ : UnitAddCircle → ℕ) (β : ℕ → ℝ → UnitAddCircle),
    ∀ m, BijOn (β m) univ {c | m ≤ μ c} := by
  obtain ⟨e⟩ : Nonempty (UnitAddCircle ≃ ℕ × ℝ) := Cardinal.eq.mp (by
    rw [mk_circle, mk_prod, lift_id, lift_id, mk_nat, mk_real, aleph0_mul_continuum])
  have h (m : ℕ) : ∃ b : ℝ → UnitAddCircle, BijOn b univ {c | m ≤ (e c).1} := by
    have h1 : #{c | m ≤ (e c).1} = 𝔠 := by
      refine le_antisymm ((mk_set_le _).trans_eq mk_circle) ?_
      rw [← mk_real]
      refine mk_le_of_injective (f := fun r : ℝ ↦ ⟨e.symm (m, r), by simp⟩) fun r r' h ↦ ?_
      exact (Prod.ext_iff.mp (e.symm.injective (congrArg Subtype.val h))).2
    obtain ⟨b⟩ := Cardinal.eq.mp (mk_real.trans h1.symm)
    exact ⟨fun r ↦ (b r).val, fun r _ ↦ (b r).property,
      (Subtype.val_injective.comp b.injective).injOn, fun c hc ↦ ⟨b.symm ⟨c, hc⟩, mem_univ _, by
        simp only [Equiv.apply_symm_apply]⟩⟩
  choose β hβ using h
  exact ⟨fun c ↦ (e c).1, β, hβ⟩

/-- The possible data of one row with a given bound. -/
private def rows (p : Ultrafilter ℕ) (M : ℕ) : Set (ℝ × (ℕ → ℤ)) :=
  {d | |d.1| ≤ M + 1 ∧ (∀ k, |d.2 k| ≤ M + 1) ∧ ∀ᶠ k in p, d.2 k = 0}

private theorem mk_rows (p : Ultrafilter ℕ) (M : ℕ) : #(rows p M) = 𝔠 := by
  refine le_antisymm ((mk_set_le _).trans ?_) ?_
  · rw [mk_prod, lift_id, lift_id, mk_real, mk_arrow, lift_id, lift_id, mk_nat, mk_int,
      aleph0_power_aleph0, continuum_mul_self]
  · rw [← mk_Icc_real (zero_lt_one' ℝ)]
    refine mk_le_of_injective (f := fun r : Icc (0 : ℝ) 1 ↦ ⟨(r.val, fun _ ↦ 0), ?_, ?_, ?_⟩)
      fun r r' h ↦ Subtype.ext (Prod.ext_iff.mp (congrArg Subtype.val h)).1
    · change |r.val| ≤ M + 1
      rw [abs_of_nonneg r.property.1]
      exact r.property.2.trans (by linarith [Nat.cast_nonneg (α := ℝ) M])
    · intro _
      change |(0 : ℤ)| ≤ M + 1
      rw [abs_zero]
      positivity
    · exact Eventually.of_forall fun _ ↦ rfl

/-- The least bound of a sequence of real numbers and a matrix of integers. -/
private noncomputable def bound (t : ℕ → ℝ) (n : ℕ → ℕ → ℤ) : ℕ :=
  sInf {M : ℕ | (∀ j, |t j| ≤ M + 1) ∧ ∀ j k, |n j k| ≤ M + 1}

/-- The data are bounded, and the integers which are nearest to the entries of the matrix are zero
almost everywhere in each row. -/
@[expose] def Fits (p : ℕ → Ultrafilter ℕ) (w : Data) : Prop :=
  (∃ B : ℕ, ∀ j, |w.2.1 j| ≤ B) ∧ (∃ B : ℕ, ∀ j k, |round (w.2.2 j k)| ≤ B) ∧
    ∀ j, ∀ᶠ k in p j, round (w.2.2 j k) = 0

/-- **Codes.** There are a sequence of continuous functions `ρ k`, ultrafilters `p j` and functions
`C j` with values in the circle group such that `C j` is the limit of the sequence along `p j`,
and the sequences in the circle group correspond to the bounded data up to the fractional parts of
the entries of the matrix. -/
theorem exists_codes : ∃ (ρ : ℕ → Data → ℝ) (p : ℕ → Ultrafilter ℕ)
    (C : ℕ → Data → UnitAddCircle), (∀ k, Continuous (ρ k)) ∧
    (∀ k (s : ℝ) (t : ℕ → ℝ) (y y' : ℕ → ℕ → ℝ),
      (∀ j l, Nat.pair j l < k → y j l = y' j l) → ρ k (s, t, y) = ρ k (s, t, y')) ∧
    (∀ j w, Tendsto (fun k ↦ (ρ k w : UnitAddCircle)) (p j) (𝓝 (C j w))) ∧
    (∀ w w' : Data, Fits p w → Fits p w' → (∀ j, C j w = C j w') →
      w.1 = w'.1 ∧ w.2.1 = w'.2.1 ∧ ∀ j k, round (w.2.2 j k) = round (w'.2.2 j k)) ∧
    ∀ c : ℕ → UnitAddCircle, ∃ (s : ℝ) (t : ℕ → ℝ) (n : ℕ → ℕ → ℤ), ∀ y : ℕ → ℕ → ℝ,
      (∀ j k, round (y j k) = n j k) → Fits p (s, t, y) ∧ ∀ j, C j (s, t, y) = c j := by
  obtain ⟨ρ, hρ, hloc, hlim⟩ := exists_limits
  obtain ⟨μ, β, hβ⟩ := exists_levels
  choose E hE using fun (p : Ultrafilter ℕ) (M : ℕ) ↦ exists_bijOn (mk_rows p M)
  have hu (F : Data → UnitAddCircle) : ∃ p : Ultrafilter ℕ, ∀ w,
      Tendsto (fun k ↦ (ρ k w : UnitAddCircle)) p (𝓝 (F w)) := by
    choose F' hF' using fun w ↦ QuotientAddGroup.mk_surjective (F w)
    obtain ⟨p, hp⟩ := hlim F'
    refine ⟨p, fun w ↦ ?_⟩
    rw [← hF' w]
    exact ((AddCircle.continuous_mk' 1).tendsto _).comp (hp w)
  choose u hu using hu
  let r (w : Data) (j k : ℕ) : ℤ := round (w.2.2 j k)
  let C₀ (w : Data) : UnitAddCircle := β (bound w.2.1 (r w)) w.1
  let D (j : ℕ) (q : Ultrafilter ℕ) (w : Data) : UnitAddCircle := E q (μ (C₀ w)) (w.2.1 j, r w j)
  let p (j : ℕ) : Ultrafilter ℕ := Nat.rec (u C₀) (fun j q ↦ u (D j q)) j
  let C (j : ℕ) (w : Data) : UnitAddCircle := Nat.casesOn j (C₀ w) fun j ↦ D j (p j) w
  have hbound (w : Data) (hw : Fits p w) : (∀ j, |w.2.1 j| ≤ (bound w.2.1 (r w) : ℝ) + 1) ∧
      ∀ j k, |r w j k| ≤ (bound w.2.1 (r w) : ℤ) + 1 := by
    obtain ⟨⟨B, hB⟩, ⟨B', hB'⟩, -⟩ := hw
    refine Nat.sInf_mem (s := {M : ℕ | (∀ j, |w.2.1 j| ≤ M + 1) ∧ ∀ j k, |r w j k| ≤ M + 1})
      ⟨max B B', fun j ↦ (hB j).trans ?_, fun j k ↦ (hB' j k).trans ?_⟩
    · have : (B : ℝ) ≤ (max B B' : ℕ) := by exact_mod_cast le_max_left B B'
      linarith
    · have : (B' : ℤ) ≤ (max B B' : ℕ) := by exact_mod_cast le_max_right B B'
      linarith
  have hrow (w : Data) (hw : Fits p w) (j : ℕ) :
      (w.2.1 j, r w j) ∈ rows (p j) (μ (C₀ w)) := by
    obtain ⟨h1, h2⟩ := hbound w hw
    have h3 : bound w.2.1 (r w) ≤ μ (C₀ w) := (hβ _).mapsTo (mem_univ _)
    have h4 : (bound w.2.1 (r w) : ℝ) ≤ μ (C₀ w) := by exact_mod_cast h3
    have h5 : (bound w.2.1 (r w) : ℤ) ≤ μ (C₀ w) := by exact_mod_cast h3
    exact ⟨(h1 j).trans (by linarith), fun k ↦ (h2 j k).trans (by linarith), hw.2.2 j⟩
  refine ⟨ρ, p, C, hρ, hloc, fun j ↦ ?_, fun w w' hw hw' h ↦ ?_, fun c ↦ ?_⟩
  · cases j with
    | zero => exact hu C₀
    | succ j => exact hu (D j (p j))
  · have h0 : C₀ w = C₀ w' := h 0
    have h1 (j : ℕ) : (w.2.1 j, r w j) = (w'.2.1 j, r w' j) := by
      have h2 := hrow w' hw' j
      have h3 : D j (p j) w = D j (p j) w' := h (j + 1)
      simp only [D, h0] at h3
      rw [← h0] at h2 h3
      exact (hE _ _).injOn (hrow w hw j) h2 h3
    have ht : w.2.1 = w'.2.1 := funext fun j ↦ (Prod.ext_iff.mp (h1 j)).1
    have hr : r w = r w' := funext fun j ↦ (Prod.ext_iff.mp (h1 j)).2
    refine ⟨(hβ (bound w.2.1 (r w))).injOn (mem_univ _) (mem_univ _) ?_, ht,
      fun j k ↦ congrFun (congrFun hr j) k⟩
    refine h0.trans ?_
    change β (bound w'.2.1 (r w')) w'.1 = _
    rw [ht, hr]
  · have h1 (j : ℕ) := (hE (p j) (μ (c 0))).surjOn (mem_univ (c (j + 1)))
    choose d hd hdc using h1
    let t (j : ℕ) : ℝ := (d j).1
    let n (j : ℕ) : ℕ → ℤ := (d j).2
    have hm : bound t n ≤ μ (c 0) := Nat.sInf_le ⟨fun j ↦ (hd j).1, fun j ↦ (hd j).2.1⟩
    obtain ⟨s, -, hs⟩ := (hβ (bound t n)).surjOn hm
    refine ⟨s, t, n, fun y hy ↦ ?_⟩
    have hr : r (s, t, y) = n := funext fun j ↦ funext fun k ↦ hy j k
    have h0 : C₀ (s, t, y) = c 0 := by
      change β (bound t (r (s, t, y))) s = c 0
      rw [hr, hs]
    refine ⟨⟨⟨μ (c 0) + 1, fun j ↦ ?_⟩, ⟨μ (c 0) + 1, fun j k ↦ ?_⟩, fun j ↦ ?_⟩, fun j ↦ ?_⟩
    · push_cast
      exact (hd j).1
    · push_cast
      rw [hy]
      exact (hd j).2.1 k
    · filter_upwards [(hd j).2.2] with k hk
      exact (hy j k).trans hk
    · cases j with
      | zero => exact h0
      | succ j =>
        change E (p j) (μ (C₀ (s, t, y))) (t j, r (s, t, y) j) = c (j + 1)
        rw [h0, hr]
        exact hdc j

end TopologyByExample.OpenProblems.Resolved.BetaNatCondensation
