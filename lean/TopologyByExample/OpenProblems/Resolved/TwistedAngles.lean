/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Spaces.TwistedLongRay
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import TopologyByExample.Theorems.OrderIntervals

/-!
# Families of angles over the long ray

We construct functions `u α` from the long ray to the circle, one for each countable ordinal `α`,
such that `u β / u α` is continuous below `α` for `α < β`. In the step from a limit ordinal `λ` to
its successor we may multiply by an arbitrary continuous function on the points below `λ`. We use
this to spoil the convergence of one given sequence for each `λ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.TwistedPlane

open LongRay

/-- Recursion along a well-order for a family with a condition for each pair of indices. -/
private theorem exists_family {ι T : Type*} [LinearOrder ι] [WellFoundedLT ι] [Inhabited T]
    {Q : ι → T → T → Prop} {N : ι → T → Prop}
    (h : ∀ α (u : ι → T), (∀ β < α, ∀ γ < β, Q γ (u γ) (u β)) →
      ∃ t, (∀ β < α, Q β (u β) t) ∧ N α t) :
    ∃ u : ι → T, ∀ α, (∀ β < α, Q β (u β) (u α)) ∧ N α (u α) := by
  classical
  let step : ∀ α, (∀ β < α, T) → T := fun α f ↦
    let u : ι → T := fun β ↦ if hβ : β < α then f β hβ else default
    if hu : ∃ t, (∀ β < α, Q β (u β) t) ∧ N α t then hu.choose else default
  let u : ι → T := WellFoundedLT.fix step
  have hu : ∀ α, (∃ t, (∀ β < α, Q β (u β) t) ∧ N α t) →
      (∀ β < α, Q β (u β) (u α)) ∧ N α (u α) := fun α hα ↦ by
    have h1 : u α = step α fun β _ ↦ u β := WellFoundedLT.fix_eq step α
    have h2 : (∃ t, (∀ β < α, Q β (if hβ : β < α then u β else default) t) ∧ N α t) := by
      obtain ⟨t, ht, ht'⟩ := hα
      exact ⟨t, fun β hβ ↦ by simpa [hβ] using ht β hβ, ht'⟩
    have h3 : u α = h2.choose := h1.trans (dite_eq_left h2)
    have h4 := h2.choose_spec
    rw [← h3] at h4
    exact ⟨fun β hβ ↦ by simpa [hβ] using h4.1 β hβ, h4.2⟩
  refine ⟨u, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih => exact hu α (h α u fun β hβ ↦ (ih β hβ).1)

/-- The condition for two members of the family. -/
private def Coh (β : OmegaOne) (s t : LongRay → Circle) : Prop :=
  ContinuousOn (fun p ↦ t p / s p) (Iio (ofOmegaOne β))

private theorem Coh.trans {β γ : OmegaOne} (hγ : γ ≤ β) {r s t : LongRay → Circle}
    (h1 : Coh γ r s) (h2 : Coh β s t) : Coh γ r t := by
  have h3 := (h2.mono (Iio_subset_Iio (strictMono_ofOmegaOne.monotone hγ))).mul h1
  exact h3.congr fun p _ ↦ (div_mul_div_cancel _ _ _).symm

/-- The step at a limit ordinal. -/
private theorem exists_limit {α : OmegaOne} (hα : IsSuccLimit α) {u : OmegaOne → LongRay → Circle}
    (hu : ∀ β < α, ∀ γ < β, Coh γ (u γ) (u β)) : ∃ t, ∀ β < α, Coh β (u β) t := by
  classical
  -- a cofinal sequence
  obtain ⟨l, hl, hlα, hlc⟩ : ∃ l : ℕ → OmegaOne, StrictMono l ∧ (∀ n, l n < α) ∧
      ∀ β < α, ∃ n, β < l n := by
    obtain ⟨f, hf⟩ := exists_ladder α
    obtain ⟨γ, hγ⟩ : ∃ γ, γ < α := hα.nonempty_Iio
    obtain ⟨hf1, hf2⟩ := hf ⟨γ, hγ⟩
    let l : ℕ → OmegaOne := fun n ↦ Nat.rec (f 0) (fun n x ↦ succ (max x (f (n + 1)))) n
    have h1 : ∀ n, l (n + 1) = succ (max (l n) (f (n + 1))) := fun _ ↦ rfl
    have h2 : ∀ n, l n < α := fun n ↦ by
      induction n with
      | zero => exact hf1 0
      | succ n ih => rw [h1]; exact hα.succ_lt (max_lt ih (hf1 _))
    have h3 : ∀ n, f n ≤ l n := fun n ↦ by
      cases n with
      | zero => exact le_rfl
      | succ n => rw [h1]; exact (le_max_right _ _).trans (le_succ _)
    refine ⟨l, strictMono_nat_of_lt_succ fun n ↦ ?_, h2, fun β hβ ↦ ?_⟩
    · rw [h1]
      exact (le_max_left _ _).trans_lt (lt_succ _)
    · obtain ⟨n, hn⟩ := hf2 (succ β) (hα.succ_lt hβ)
      exact ⟨n, (lt_succ β).trans_le (hn.trans (h3 n))⟩
  -- corrections
  let d : ℕ → LongRay → Circle := fun n p ↦ u (l n) p / u (l (n + 1)) p
  let g : ℕ → LongRay → Circle := fun n ↦ Nat.rec (fun _ ↦ 1)
    (fun n g p ↦ d (n + 1) (min p (ofOmegaOne (l n))) * g (min p (ofOmegaOne (l n)))) n
  have hg : ∀ n, Continuous (g n) := fun n ↦ by
    induction n with
    | zero => exact continuous_const
    | succ n ih =>
      have h1 : Continuous fun p ↦ d (n + 1) (min p (ofOmegaOne (l n))) := by
        have h2 := (hu _ (hlα (n + 2)) _ (hl (Nat.lt_succ_self (n + 1)))).inv
        refine h2.comp_continuous (f := fun p ↦ min p (ofOmegaOne (l n))) (by fun_prop)
          (fun p ↦ (min_le_right _ _).trans_lt (strictMono_ofOmegaOne (hl n.lt_succ_self)))
          |>.congr fun p ↦ ?_
        exact inv_div _ _
      exact h1.mul (ih.comp (by fun_prop))
  let v : ℕ → LongRay → Circle := fun n p ↦ u (l (n + 1)) p * g n p
  have hv : ∀ n p, p ≤ ofOmegaOne (l n) → v (n + 1) p = v n p := fun n p hp ↦ by
    change u (l (n + 2)) p * (d (n + 1) (min p _) * g n (min p _)) = _
    rw [min_eq_left hp, ← mul_assoc, mul_div_cancel]
  have hv' : ∀ n m, n ≤ m → ∀ p, p ≤ ofOmegaOne (l n) → v m p = v n p := fun n m hnm ↦ by
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m hnm ih => exact fun p hp ↦
        (hv m p (hp.trans (strictMono_ofOmegaOne.monotone (hl.monotone hnm)))).trans (ih p hp)
  let t : LongRay → Circle := fun p ↦ if h : ∃ n, p ≤ ofOmegaOne (l n) then v (Nat.find h) p else 1
  have ht : ∀ n p, p ≤ ofOmegaOne (l n) → t p = v n p := fun n p hp ↦ by
    have h : ∃ n, p ≤ ofOmegaOne (l n) := ⟨n, hp⟩
    exact (dite_eq_left h).trans (hv' _ _ (Nat.find_min' h hp) p (Nat.find_spec h)).symm
  refine ⟨t, fun β hβ ↦ ?_⟩
  obtain ⟨n, hn⟩ := hlc β hβ
  have h1 : Coh β (u β) (u (l (n + 1))) := hu _ (hlα _) _ (hn.trans (hl n.lt_succ_self))
  refine (h1.mul (hg n).continuousOn).congr fun p hp ↦ ?_
  change t p / u β p = u (l (n + 1)) p / u β p * g n p
  rw [ht n p ((le_of_lt hp).trans (strictMono_ofOmegaOne.monotone hn.le)), div_mul_eq_mul_div]

/-- A continuous function on an initial segment of the long ray which tends to infinity. -/
private theorem exists_escape {b : LongRay} (hb : ⊥ < b) : ∃ E : LongRay → ℝ,
    ContinuousOn E (Iio b) ∧ Tendsto E (𝓝[<] b) atTop := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense ⊥ b
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense hb hD hd
  let f : LongRay → ℝ := fun p ↦ (e (projIcc ⊥ b hb.le p)).val
  have hf : Continuous f := by
    have := e.continuous
    fun_prop
  have hfb : f b = 1 := by
    have h1 : e ⟨b, right_mem_Icc.2 hb.le⟩ = ⟨1, by simp⟩ := by
      refine le_antisymm (Subtype.mk_le_mk.2 (e _).property.2) ?_
      rw [← e.symm_apply_le]
      exact Subtype.mk_le_mk.2 (e.symm _).property.2
    change (e (projIcc ⊥ b hb.le b)).val = 1
    rw [projIcc_right, h1]
  have hlt : ∀ p < b, f p < 1 := fun p hp ↦ by
    rw [← hfb]
    have h1 : projIcc ⊥ b hb.le p < projIcc ⊥ b hb.le b := by
      rw [projIcc_right, projIcc_of_mem hb.le ⟨bot_le, hp.le⟩]
      exact Subtype.mk_lt_mk.2 hp
    exact Subtype.coe_lt_coe.2 (e.lt_iff_lt.2 h1)
  refine ⟨fun p ↦ (1 - f p)⁻¹, ContinuousOn.inv₀ (by fun_prop) fun p hp ↦
    (sub_pos.2 (hlt p hp)).ne', Tendsto.inv_tendsto_nhdsGT_zero ?_⟩
  refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
  · have h1 : Tendsto (fun p ↦ 1 - f p) (𝓝 b) (𝓝 (1 - f b)) := by
      exact (continuous_const.sub hf).tendsto b
    rw [hfb, sub_self] at h1
    exact h1.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin] with p hp
    exact sub_pos.2 (hlt p hp)

/-- A number can be turned to the real axis, with the sign as we like. -/
private theorem exists_turn (z : ℂ) (n : ℕ) :
    ∃ a : ℝ, (Circle.exp a : ℂ) * z = (-1) ^ n * (‖z‖ : ℂ) := by
  refine ⟨n * Real.pi - z.arg, ?_⟩
  have h1 := Complex.norm_mul_exp_arg_mul_I z
  rw [Circle.coe_exp]
  have h2 : Complex.exp (((n * Real.pi - z.arg : ℝ) : ℂ) * Complex.I) *
      Complex.exp (z.arg * Complex.I) = (-1) ^ n := by
    rw [← Complex.exp_add, ← Complex.exp_pi_mul_I, ← Complex.exp_natCast_mul]
    congr 1
    push_cast
    ring
  rw [← h2]
  linear_combination -(Complex.exp (((n * Real.pi - z.arg : ℝ) : ℂ) * Complex.I)) * h1

/-- For a sequence of points with heights tending to `b` some continuous function below `b` turns
the points such that they do not converge. -/
private theorem exists_twist {b : LongRay} (hb : ⊥ < b) {w : ℕ → LongRay} (hw : ∀ n, w n < b)
    (hwb : Tendsto w atTop (𝓝 b)) (z : ℕ → ℂ) (hz : ∀ᶠ n in atTop, ‖z n‖ = 1) :
    ∃ θ : LongRay → Circle, ContinuousOn θ (Iio b) ∧
      ¬ ∃ c, Tendsto (fun n ↦ (θ (w n) : ℂ) * z n) atTop (𝓝 c) := by
  obtain ⟨E, hE, hEb⟩ := exists_escape hb
  have h1 : Tendsto (E ∘ w) atTop atTop :=
    hEb.comp (tendsto_nhdsWithin_iff.2 ⟨hwb, .of_forall hw⟩)
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop h1
  choose a ha using fun n ↦ exists_turn (z (φ n)) n
  have hx : IsClosedEmbedding ((E ∘ w) ∘ φ) := by
    refine .of_continuous_injective_isClosedMap continuous_of_discreteTopology hm.injective ?_
    refine (isProperMap_iff_tendsto_cocompact.2 ⟨continuous_of_discreteTopology, ?_⟩).isClosedMap
    rw [cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
    exact (h1.comp hφ.tendsto_atTop).mono_right atTop_le_cocompact
  obtain ⟨f, hf⟩ := ContinuousMap.exists_extension hx ⟨a, continuous_of_discreteTopology⟩
  have hf' : ∀ n, f (E (w (φ n))) = a n := fun n ↦ DFunLike.congr_fun hf n
  refine ⟨fun p ↦ Circle.exp (f (E p)), ?_, ?_⟩
  · exact (Circle.exp.continuous.comp f.continuous).comp_continuousOn hE
  · rintro ⟨c, hc⟩
    have h2 : Tendsto (fun n : ℕ ↦ ((-1) ^ n : ℂ)) atTop (𝓝 c) := by
      refine (hc.comp hφ.tendsto_atTop).congr' ?_
      filter_upwards [hφ.tendsto_atTop.eventually hz] with n hn
      change (Circle.exp (f (E (w (φ n)))) : ℂ) * z (φ n) = _
      rw [hf', ha, hn]
      simp
    have h3 := h2.comp (tendsto_id.const_mul_atTop' (r := 2) (by norm_num))
    have h4 := h2.comp ((tendsto_add_atTop_nat 1).comp
      (tendsto_id.const_mul_atTop' (r := 2) (by norm_num)))
    have h5 : c = 1 := tendsto_nhds_unique h3 (tendsto_const_nhds.congr fun n ↦ by simp)
    have h6 : c = -1 := tendsto_nhds_unique h4 (tendsto_const_nhds.congr fun n ↦ by
      simp [pow_succ])
    rw [h5] at h6
    norm_num at h6

/-- A family of angles such that for each limit ordinal `λ` a given sequence of points with heights
tending to `λ` does not converge with respect to the angle with index `λ + 1`. -/
public theorem exists_angles (w : OmegaOne → ℕ → LongRay) (z : OmegaOne → ℕ → ℂ) :
    ∃ u : OmegaOne → LongRay → Circle,
      (∀ β α, β < α → ContinuousOn (fun p ↦ u α p / u β p) (Iio (ofOmegaOne β))) ∧
      ∀ l, (∀ n, w l n < ofOmegaOne l) → Tendsto (w l) atTop (𝓝 (ofOmegaOne l)) →
        (∀ᶠ n in atTop, ‖z l n‖ = 1) →
        ¬ ∃ c, Tendsto (fun n ↦ (u (succ l) (w l n) : ℂ) * z l n) atTop (𝓝 c) := by
  classical
  let N : OmegaOne → (LongRay → Circle) → Prop := fun α t ↦ ∀ l, α = succ l →
    (∀ n, w l n < ofOmegaOne l) → Tendsto (w l) atTop (𝓝 (ofOmegaOne l)) →
      (∀ᶠ n in atTop, ‖z l n‖ = 1) →
      ¬ ∃ c, Tendsto (fun n ↦ (t (w l n) : ℂ) * z l n) atTop (𝓝 c)
  have : Inhabited (LongRay → Circle) := ⟨fun _ ↦ 1⟩
  obtain ⟨u, hu⟩ := exists_family (Q := Coh) (N := N) fun α u hu ↦ by
    by_cases hα : ∃ l, α = succ l
    · obtain ⟨l, rfl⟩ := hα
      obtain ⟨θ, hθ, hθN⟩ : ∃ θ : LongRay → Circle, ContinuousOn θ (Iio (ofOmegaOne l)) ∧
          ((∀ n, w l n < ofOmegaOne l) → Tendsto (w l) atTop (𝓝 (ofOmegaOne l)) →
            (∀ᶠ n in atTop, ‖z l n‖ = 1) →
            ¬ ∃ c, Tendsto (fun n ↦ (θ (w l n) : ℂ) * (u l (w l n) * z l n)) atTop (𝓝 c)) := by
        by_cases h : (∀ n, w l n < ofOmegaOne l) ∧ Tendsto (w l) atTop (𝓝 (ofOmegaOne l)) ∧
            ∀ᶠ n in atTop, ‖z l n‖ = 1
        · obtain ⟨θ, h1, h2⟩ := exists_twist (bot_le.trans_lt (h.1 0)) h.1 h.2.1
            (fun n ↦ u l (w l n) * z l n) (h.2.2.mono fun n hn ↦ by simp [hn])
          exact ⟨θ, h1, fun _ _ _ ↦ h2⟩
        · exact ⟨fun _ ↦ 1, continuousOn_const, fun h1 h2 h3 ↦ (h ⟨h1, h2, h3⟩).elim⟩
      let t : LongRay → Circle := fun p ↦ if p < ofOmegaOne l then u l p * θ p else 1
      have ht : ∀ p < ofOmegaOne l, t p = u l p * θ p := fun p hp ↦ ite_eq_left hp
      have h1 : Coh l (u l) t := hθ.congr fun p hp ↦ by
        rw [ht p hp, mul_div_cancel_left]
      refine ⟨t, fun β hβ ↦ ?_, ?_⟩
      · rcases (lt_succ_iff.1 hβ).eq_or_lt with rfl | hβ'
        · exact h1
        · exact (hu l (lt_succ l) β hβ').trans hβ'.le h1
      · rintro l' hl' h2 h3 h4 ⟨c, hc⟩
        obtain rfl : l = l' := succ_injective hl'
        refine hθN h2 h3 h4 ⟨c, hc.congr fun n ↦ ?_⟩
        rw [ht _ (h2 n), Circle.coe_mul]
        ring
    · rcases isMin_or_mem_range_succ_or_isSuccLimit α with h | ⟨l, hl⟩ | h
      · exact ⟨fun _ ↦ 1, fun β hβ ↦ (h.not_lt hβ).elim, fun l hl ↦ (hα ⟨l, hl⟩).elim⟩
      · exact (hα ⟨l, hl.symm⟩).elim
      · obtain ⟨t, ht⟩ := exists_limit h hu
        exact ⟨t, ht, fun l hl ↦ (hα ⟨l, hl⟩).elim⟩
  exact ⟨u, fun β α h ↦ (hu α).1 β h, fun l ↦ (hu (succ l)).2 l rfl⟩

end TopologyByExample.OpenProblems.Resolved.TwistedPlane
