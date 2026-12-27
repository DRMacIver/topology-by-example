/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleLogs
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

/-!
# Maps of plane compacta to the circle

Let `C` be a compact subset of the plane. If for every point `a` outside `C` the direction
`(z - a) / |z - a|` has a continuous logarithm on `C`, then every map of `C` to the circle has a
continuous logarithm. This is a part of a theorem of Borsuk and Eilenberg. For the proof the set is
cut into small squares, and the logarithms on the squares are glued along their sides. Along a side
the difference of two logarithms is locally constant, and its jumps are removed by the logarithms
of the directions from points `a` on the side.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleLogs

variable {C : Type*} [TopologicalSpace C]

/-- The map to the circle has a continuous logarithm on the set. -/
@[expose] public def LogOn (φ : C → Circle) (F : Set C) : Prop :=
  ∃ t : C → ℝ, ContinuousOn t F ∧ ∀ x ∈ F, φ x = Circle.exp (t x)

/-- Two functions with values in the multiples of `2 π` on the two sides of a cut, whose difference
on the cut jumps at height `y`. -/
@[expose] public def HasStep (f g : C → ℝ) (F : Set C) (s y : ℝ) : Prop :=
  ∃ a b : C → ℝ, ContinuousOn a (F ∩ {x | f x ≤ s}) ∧ ContinuousOn b (F ∩ {x | s ≤ f x}) ∧
    (∀ x ∈ F, f x ≤ s → Circle.exp (a x) = 1) ∧ (∀ x ∈ F, s ≤ f x → Circle.exp (b x) = 1) ∧
    ∀ x ∈ F, f x = s → (g x < y → a x - b x = 0) ∧ (y < g x → a x - b x = 2 * Real.pi)

private theorem exists_pos_lt {K : Set (C × C)} (hK : IsCompact K) {h : C × C → ℝ}
    (hh : ContinuousOn h K) (h0 : ∀ p ∈ K, 0 < h p) : ∃ η : ℝ, 0 < η ∧ ∀ p ∈ K, η < h p := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1, one_pos, fun p hp ↦ hp.elim⟩
  · obtain ⟨p, hp, hpm⟩ := hK.exists_isMinOn hne hh
    exact ⟨h p / 2, half_pos (h0 p hp), fun q hq ↦ (half_lt_self (h0 p hp)).trans_le (hpm hq)⟩

private theorem exp_eq_one {t : ℝ} (h : Circle.exp t = 1) : ∃ m : ℤ, t = m * (2 * Real.pi) := by
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 (h.trans Circle.exp_zero.symm)
  exact ⟨m, by linarith⟩

variable [CompactSpace C] [T2Space C]

/-- Logarithms on the two sides of a cut can be glued if the cut has steps at all gaps. -/
public theorem LogOn.glue {φ : C → Circle} {f g : C → ℝ} (hf : Continuous f) (hg : Continuous g)
    {F : Set C} (hF : IsClosed F) {s : ℝ}
    (hinj : ∀ x ∈ F, ∀ y ∈ F, f x = s → f y = s → g x = g y → x = y)
    (hA : LogOn φ (F ∩ {x | f x ≤ s})) (hB : LogOn φ (F ∩ {x | s ≤ f x}))
    (hstep : ∀ y, (∀ x ∈ F, f x = s → g x ≠ y) → HasStep f g F s y) : LogOn φ F := by
  obtain ⟨tA, hA1, hA2⟩ := hA
  obtain ⟨tB, hB1, hB2⟩ := hB
  let T : Set C := F ∩ {x | f x = s}
  have hT : IsCompact T := (hF.inter (isClosed_eq hf continuous_const)).isCompact
  have hTA : T ⊆ F ∩ {x | f x ≤ s} := fun x hx ↦ ⟨hx.1, (show f x = s from hx.2).le⟩
  have hTB : T ⊆ F ∩ {x | s ≤ f x} := fun x hx ↦ ⟨hx.1, (show f x = s from hx.2).ge⟩
  let D : C → ℝ := fun x ↦ tB x - tA x
  have hD : ContinuousOn D T := (hB1.mono hTB).sub (hA1.mono hTA)
  have hDe : ∀ x ∈ T, Circle.exp (D x) = 1 := fun x hx ↦ by
    change Circle.exp (tB x - tA x) = 1
    rw [Circle.exp_sub, ← hA2 x (hTA hx), ← hB2 x (hTB hx), div_self']
  -- the difference is constant on short intervals
  obtain ⟨η, hη, hDη⟩ : ∃ η : ℝ, 0 < η ∧ ∀ x ∈ T, ∀ y ∈ T, |g x - g y| ≤ η → D x = D y := by
    let K : Set (C × C) := (T ×ˢ T) ∩ {p | 1 ≤ |D p.1 - D p.2|}
    have hc : ContinuousOn (fun p : C × C ↦ |D p.1 - D p.2|) (T ×ˢ T) :=
      ((hD.comp continuousOn_fst fun p (hp : p ∈ T ×ˢ T) ↦ hp.1).sub
        (hD.comp continuousOn_snd fun p (hp : p ∈ T ×ˢ T) ↦ hp.2)).abs
    have hK : IsCompact K := by
      refine (hT.prod hT).of_isClosed_subset ?_ inter_subset_left
      exact hc.preimage_isClosed_of_isClosed (hT.prod hT).isClosed isClosed_Ici
    obtain ⟨η, hη, h⟩ := exists_pos_lt hK (h := fun p ↦ |g p.1 - g p.2|)
      (by fun_prop) (by
        rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, h1⟩
        refine abs_pos.2 (sub_ne_zero.2 fun h2 ↦ ?_)
        have h3 : (1 : ℝ) ≤ |D x - D y| := h1
        rw [hinj x hx.1 y hy.1 hx.2 hy.2 h2, sub_self, abs_zero] at h3
        linarith)
    refine ⟨η, hη, fun x hx y hy hxy ↦ ?_⟩
    by_contra hne
    refine absurd (h (x, y) ⟨⟨hx, hy⟩, ?_⟩) (not_lt.2 hxy)
    change (1 : ℝ) ≤ |D x - D y|
    obtain ⟨m, hm⟩ := exp_eq_one (hDe x hx)
    obtain ⟨n, hn⟩ := exp_eq_one (hDe y hy)
    have h1 : m - n ≠ 0 := fun h ↦ hne (by rw [hm, hn, sub_eq_zero.1 h])
    have h2 : (1 : ℝ) ≤ |((m - n : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs h1
    rw [hm, hn, ← sub_mul, abs_mul, abs_of_pos Real.two_pi_pos]
    push_cast at h2
    nlinarith [Real.pi_gt_three]
  -- corrections up to a given height
  let P : ℝ → Prop := fun y ↦ ∃ (a b : C → ℝ) (c : ℝ), ContinuousOn a (F ∩ {x | f x ≤ s}) ∧
    ContinuousOn b (F ∩ {x | s ≤ f x}) ∧ (∀ x ∈ F, f x ≤ s → Circle.exp (a x) = 1) ∧
    (∀ x ∈ F, s ≤ f x → Circle.exp (b x) = 1) ∧ Circle.exp c = 1 ∧
    ∀ x ∈ T, (g x ≤ y → a x - b x = D x) ∧ (y ≤ g x → a x - b x = c)
  have hP : ∀ y, P y → P (y + η) := by
    rintro y ⟨a, b, c, ha, hb, ha1, hb1, hc, h⟩
    by_cases hy : ∃ x₀ ∈ T, g x₀ = y
    · obtain ⟨x₀, hx₀, h0⟩ := hy
      have h1 : c = D x₀ := ((h x₀ hx₀).2 h0.ge).symm.trans ((h x₀ hx₀).1 h0.le)
      refine ⟨a, b, c, ha, hb, ha1, hb1, hc, fun x hx ↦ ⟨fun h2 ↦ ?_, fun h2 ↦
        (h x hx).2 (by linarith)⟩⟩
      rcases le_total (g x) y with h3 | h3
      · exact (h x hx).1 h3
      · rw [(h x hx).2 h3, h1]
        refine hDη _ hx₀ _ hx ?_
        rw [h0, abs_le]
        constructor <;> linarith
    · obtain ⟨c', hc', hc'D⟩ : ∃ c', Circle.exp c' = 1 ∧ ∀ x ∈ T, y < g x → g x ≤ y + η →
          D x = c' := by
        by_cases h1 : ∃ x₀ ∈ T, y < g x₀ ∧ g x₀ ≤ y + η
        · obtain ⟨x₀, hx₀, h2, h3⟩ := h1
          refine ⟨D x₀, hDe x₀ hx₀, fun x hx h4 h5 ↦ hDη _ hx _ hx₀ ?_⟩
          rw [abs_le]
          constructor <;> linarith
        · exact ⟨0, Circle.exp_zero, fun x hx h2 h3 ↦ (h1 ⟨x, hx, h2, h3⟩).elim⟩
      obtain ⟨a', b', ha', hb', ha1', hb1', h'⟩ := hstep y fun x hx h1 h2 ↦ hy ⟨x, ⟨hx, h1⟩, h2⟩
      obtain ⟨m, hm⟩ := exp_eq_one hc
      obtain ⟨n, hn⟩ := exp_eq_one hc'
      refine ⟨fun x ↦ a x + (n - m : ℤ) * a' x, fun x ↦ b x + (n - m : ℤ) * b' x, c',
        ha.add (continuousOn_const.mul ha'), hb.add (continuousOn_const.mul hb'),
        fun x hx h1 ↦ ?_, fun x hx h1 ↦ ?_, hc', fun x hx ↦ ?_⟩
      · rw [Circle.exp_add, ha1 x hx h1, Circle.exp_intCast_mul, ha1' x hx h1, one_zpow, one_mul]
      · rw [Circle.exp_add, hb1 x hx h1, Circle.exp_intCast_mul, hb1' x hx h1, one_zpow, one_mul]
      · have h1 : a x + (n - m : ℤ) * a' x - (b x + (n - m : ℤ) * b' x) =
            a x - b x + (n - m : ℤ) * (a' x - b' x) := by ring
        have h2 : y < g x → a x + (n - m : ℤ) * a' x - (b x + (n - m : ℤ) * b' x) = c' :=
          fun h2 ↦ by
            rw [h1, (h x hx).2 h2.le, (h' x hx.1 hx.2).2 h2, hm, hn]
            push_cast
            ring
        refine ⟨fun h3 ↦ ?_, fun h3 ↦ h2 (by linarith)⟩
        rcases lt_trichotomy (g x) y with h4 | h4 | h4
        · change a x + _ - (b x + _) = D x
          rw [h1, (h x hx).1 h4.le, (h' x hx.1 hx.2).1 h4, mul_zero, add_zero]
        · exact (hy ⟨x, hx, h4⟩).elim
        · exact (h2 h4).trans (hc'D x hx h4 h3).symm
  obtain ⟨r, hr⟩ : ∃ r : ℝ, ∀ x, |g x| ≤ r := by
    obtain ⟨r, hr⟩ := isCompact_univ.exists_bound_of_continuousOn hg.continuousOn
    exact ⟨r, fun x ↦ hr x (mem_univ x)⟩
  have hP0 : P (-r - 1) := ⟨fun _ ↦ 0, fun _ ↦ 0, 0, continuousOn_const, continuousOn_const,
    fun _ _ _ ↦ Circle.exp_zero, fun _ _ _ ↦ Circle.exp_zero, Circle.exp_zero, fun x _ ↦
      ⟨fun h ↦ by linarith [(abs_le.1 (hr x)).1], fun _ ↦ sub_zero 0⟩⟩
  have hPn : ∀ n : ℕ, P (-r - 1 + n * η) := fun n ↦ by
    induction n with
    | zero => simpa using hP0
    | succ n ih =>
      have := hP _ ih
      rwa [add_assoc, ← add_one_mul, ← Nat.cast_succ] at this
  obtain ⟨n, hn⟩ := exists_nat_gt ((2 * r + 1) / η)
  rw [div_lt_iff₀ hη] at hn
  obtain ⟨a, b, c, ha, hb, ha1, hb1, -, h⟩ := hPn n
  have hall : ∀ x ∈ T, tA x + a x = tB x + b x := fun x hx ↦ by
    have := (h x hx).1 (by linarith [(abs_le.1 (hr x)).2])
    have h1 : D x = tB x - tA x := rfl
    linarith
  classical
  let t : C → ℝ := fun x ↦ if f x ≤ s then tA x + a x else tB x + b x
  have h1 : ∀ x ∈ F ∩ {x | f x ≤ s}, t x = tA x + a x := fun x hx ↦ ite_eq_left hx.2
  have h2 : ∀ x ∈ F ∩ {x | s ≤ f x}, t x = tB x + b x := fun x hx ↦ by
    by_cases h3 : f x ≤ s
    · rw [h1 x ⟨hx.1, h3⟩, hall x ⟨hx.1, le_antisymm h3 hx.2⟩]
    · exact ite_eq_right h3
  have hu : F = (F ∩ {x | f x ≤ s}) ∪ (F ∩ {x | s ≤ f x}) := by
    rw [← inter_union_distrib_left, eq_comm, inter_eq_left]
    exact fun x _ ↦ le_total (f x) s
  refine ⟨t, ?_, fun x hx ↦ ?_⟩
  · rw [hu]
    exact ((hA1.add ha).congr h1).union_of_isClosed ((hB1.add hb).congr h2)
      (hF.inter (isClosed_le hf continuous_const)) (hF.inter (isClosed_le continuous_const hf))
  · rcases le_total (f x) s with h3 | h3
    · rw [h1 x ⟨hx, h3⟩, Circle.exp_add, ha1 x hx h3, mul_one, hA2 x ⟨hx, h3⟩]
    · rw [h2 x ⟨hx, h3⟩, Circle.exp_add, hb1 x hx h3, mul_one, hB2 x ⟨hx, h3⟩]

/-- Logarithms on all short pieces can be glued. -/
public theorem LogOn.of_pieces {φ : C → Circle} {f g : C → ℝ} (hf : Continuous f)
    (hg : Continuous g) {F : Set C} (hF : IsClosed F)
    (hinj : ∀ x ∈ F, ∀ y ∈ F, f x = f y → g x = g y → x = y) {δ : ℝ} (hδ : 0 < δ)
    (hloc : ∀ s, LogOn φ (F ∩ {x | s ≤ f x ∧ f x ≤ s + δ}))
    (hstep : ∀ s y, (∀ x ∈ F, f x = s → g x ≠ y) → HasStep f g F s y) : LogOn φ F := by
  obtain ⟨r, hr⟩ : ∃ r : ℝ, ∀ x, |f x| ≤ r := by
    obtain ⟨r, hr⟩ := isCompact_univ.exists_bound_of_continuousOn hf.continuousOn
    exact ⟨r, fun x ↦ hr x (mem_univ x)⟩
  have hn : ∀ n : ℕ, LogOn φ (F ∩ {x | f x ≤ -r + n * δ}) := fun n ↦ by
    induction n with
    | zero =>
      obtain ⟨t, h1, h2⟩ := hloc (-r)
      have h3 : F ∩ {x | f x ≤ -r + (0 : ℕ) * δ} ⊆ F ∩ {x | -r ≤ f x ∧ f x ≤ -r + δ} :=
        fun x hx ↦ ⟨hx.1, (abs_le.1 (hr x)).1, by
          have : f x ≤ -r + (0 : ℕ) * δ := hx.2
          rw [Nat.cast_zero, zero_mul] at this
          linarith⟩
      exact ⟨t, h1.mono h3, fun x hx ↦ h2 x (h3 hx)⟩
    | succ n ih =>
      let s := -r + n * δ
      have hs : -r + (n + 1 : ℕ) * δ = s + δ := by
        push_cast
        ring
      rw [hs]
      refine LogOn.glue hf hg (s := s) (hF.inter (isClosed_le hf continuous_const))
        (fun x hx y hy h1 h2 h3 ↦ hinj x hx.1 y hy.1 (h1.trans h2.symm) h3) ?_ ?_ fun y hy ↦ ?_
      · obtain ⟨t, h1, h2⟩ := ih
        have h3 : F ∩ {x | f x ≤ s + δ} ∩ {x | f x ≤ s} ⊆ F ∩ {x | f x ≤ s} :=
          fun x hx ↦ ⟨hx.1.1, hx.2⟩
        exact ⟨t, h1.mono h3, fun x hx ↦ h2 x (h3 hx)⟩
      · obtain ⟨t, h1, h2⟩ := hloc s
        have h3 : F ∩ {x | f x ≤ s + δ} ∩ {x | s ≤ f x} ⊆ F ∩ {x | s ≤ f x ∧ f x ≤ s + δ} :=
          fun x hx ↦ ⟨hx.1.1, hx.2, hx.1.2⟩
        exact ⟨t, h1.mono h3, fun x hx ↦ h2 x (h3 hx)⟩
      · obtain ⟨a, b, h1, h2, h3, h4, h5⟩ := hstep s y fun x hx h1 ↦
          hy x ⟨hx, show f x ≤ s + δ by linarith⟩ h1
        exact ⟨a, b, h1.mono (inter_subset_inter_left _ inter_subset_left),
          h2.mono (inter_subset_inter_left _ inter_subset_left), fun x hx ↦ h3 x hx.1,
          fun x hx ↦ h4 x hx.1, fun x hx ↦ h5 x hx.1⟩
  obtain ⟨n, h1⟩ := exists_nat_gt (2 * r / δ)
  rw [div_lt_iff₀ hδ] at h1
  obtain ⟨t, h2, h3⟩ := hn n
  have h4 : F ⊆ F ∩ {x | f x ≤ -r + n * δ} := fun x hx ↦ ⟨hx, show f x ≤ _ by
    linarith [(abs_le.1 (hr x)).2]⟩
  exact ⟨t, h2.mono h4, fun x hx ↦ h3 x (h4 hx)⟩

end TopologyByExample.OpenProblems.Resolved.CircleLogs
