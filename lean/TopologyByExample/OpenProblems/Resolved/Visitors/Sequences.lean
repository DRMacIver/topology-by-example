/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Tags
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Convergent witnesses in the ambient products

In a countable product of compact alphabets, arrange for each new term
to agree with the limit on progressively more finite-valued positions
and to avoid previously used finite values on the other positions.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


private theorem tends_inf {u : ℕ → A} (hu : ∀ d : D, ∀ᶠ n in atTop, u n ≠ ↑d) :
    Tendsto u atTop (𝓝 ∞) := by
  intro U hU
  have he : ∀ᶠ d : D in cofinite, (d : A) ∈ U := tends_letter hU
  have hf := mem_cofinite.mp he
  change {d : D | (d : A) ∉ U}.Finite at hf
  change ∀ᶠ n in atTop, u n ∈ U
  filter_upwards [(eventually_all_finite hf (p := fun d n ↦ u n ≠ ↑d)).mpr
    (fun d _ ↦ hu d)] with n hn
  cases h : u n using OnePoint.rec with
  | infty => exact mem_of_mem_nhds hU
  | coe d => exact by_contra fun hd ↦ hn d hd h

theorem letters_frechet (I : Type) [Countable I] : FrechetUrysohnSpace (I → A) := by
  classical
  let := Encodable.ofCountable I
  let e := Encodable.encode' I
  have small (n : ℕ) : {i | e i ≤ n}.Finite := (finite_Iic n).preimage e.injective.injOn
  refine ⟨fun s x hx ↦ ?_⟩
  let P (p : ℕ × (I → A)) : Prop := p.2 ∈ s
  let Good (p : ℕ × (I → A)) (y : I → A) : Prop :=
    ∀ i, e i ≤ p.1 → (x i ≠ ∞ → y i = x i) ∧ (p.2 i ≠ x i → y i ≠ p.2 i)
  let r (p q : ℕ × (I → A)) : Prop := p.1 < q.1 ∧ Good p q.2
  have good (p : ℕ × (I → A)) : ∀ᶠ y in 𝓝 x, Good p y := by
    apply (eventually_all_finite (small p.1)).mpr
    intro i hi
    have h₁ : ∀ᶠ y in 𝓝 x, x i ≠ ∞ → y i = x i := by
      by_cases h : x i = ∞
      · simp [h]
      obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.mp h
      have he : ∀ᶠ y in 𝓝 x, y i = (d : A) :=
        (continuous_apply i).continuousAt.eventually ((open_letter d).eventually_mem hd.symm)
      filter_upwards [he] with y hy _
      exact Eq.trans hy hd
    apply h₁.and
    by_cases h : p.2 i = x i
    · simp [h]
    have he : ∀ᶠ y in 𝓝 x, y i ≠ p.2 i :=
      (continuous_apply i).continuousAt.eventually_ne (Ne.symm h)
    filter_upwards [he] with y hy _
    exact hy
  obtain ⟨u, hu, hr⟩ := exists_seq_of_forall_finset_exists P r (by
    intro S _
    obtain ⟨n, hn⟩ := (S.finite_toSet.image Prod.fst).bddAbove
    obtain ⟨y, hy, hys⟩ := mem_closure_iff_nhds.mp hx _
      ((eventually_all_finset S).mpr fun p _ ↦ good p)
    exact ⟨(n+1, y), hys, fun p hp ↦ ⟨Nat.lt_succ_of_le (hn ⟨p, hp, rfl⟩), hy p hp⟩⟩)
  refine ⟨fun n ↦ (u n).2, hu, tendsto_pi_nhds.mpr ?_⟩
  intro i
  have hmono : StrictMono fun n ↦ (u n).1 := fun m n h ↦ (hr m n h).1
  have he (m n : ℕ) (hm : e i ≤ m) (h : m < n) :=
    (hr m n h).2 i (hm.trans (hmono.id_le _))
  by_cases h : x i = ∞
  · rw [h]
    apply tends_inf
    intro d
    by_cases hd : ∃ m, e i ≤ m ∧ (u m).2 i = ↑d
    · obtain ⟨m, hm, hmd⟩ := hd
      filter_upwards [eventually_gt_atTop m] with n hn
      rw [← hmd]
      exact (he m n hm hn).2 (by rw [h, hmd]; simp)
    · push Not at hd
      exact (eventually_ge_atTop (e i)).mono hd
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop (e i)] with n hn
    exact ((he _ n le_rfl hn).1 h).symm

theorem words_frechet (I : Type) [Countable I] : FrechetUrysohnSpace (I → W) :=
  Homeomorph.frechetUrysohnSpace_iff Homeomorph.piCurry |>.mp (letters_frechet _)

theorem pair_frechet : FrechetUrysohnSpace (W × W) :=
  Homeomorph.frechetUrysohnSpace_iff Homeomorph.sumArrowHomeomorphProdArrow
    |>.mp (letters_frechet _)

end

end TopologyByExample.OpenProblems.Resolved.Visitors
