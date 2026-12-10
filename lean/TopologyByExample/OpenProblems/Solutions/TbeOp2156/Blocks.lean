/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

/-!
# Continuous maps obtained from independent finite blocks

Applying a Boolean test to successive disjoint blocks of input coordinates gives
an explicit pushforward whenever its single-block distribution is the output bias.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private def bit (s : ℝ) (v : Bool) := if v then s else 1 - s

private def wt (s : ℝ) {n : ℕ} (w : Fin n → Bool) := ∏ i, bit s (w i)

private def chunks (n k : ℕ) : (Fin (n * k) → Bool) ≃ (Fin n → Fin k → Bool) :=
  (Equiv.arrowCongr finProdFinEquiv.symm (Equiv.refl Bool)).trans (Equiv.curry _ _ _)

private theorem wt_chunks (s : ℝ) (n k : ℕ) (w : Fin (n * k) → Bool) :
    wt s w = ∏ i, wt s (chunks n k w i) := by
  unfold wt
  calc
    _ = ∏ p : Fin n × Fin k, bit s (w (finProdFinEquiv p)) :=
      (Fintype.prod_equiv finProdFinEquiv _ _ (fun _ => rfl)).symm
    _ = _ := Fintype.prod_prod_type _

private theorem block_image (s r : ℝ) (k : ℕ) (φ : (Fin k → Bool) → Bool)
    (hφ : ∀ b, (∑ w : Fin k → Bool with φ w = b, wt s w) = bit r b) :
    BernoulliContinuousImage r s := by
  classical
  let f (x : ℕ → Bool) (i : ℕ) := φ (fun j => x (j.val + k * i))
  refine ⟨f, continuous_pi fun i =>
    (continuous_of_discreteTopology (f := φ)).comp
      (continuous_pi fun j => continuous_apply (j.val + k * i)), fun n E => ?_⟩
  let output (z : Fin n → Fin k → Bool) (i : Fin n) := φ (z i)
  let F := Finset.univ.filter (fun w : Fin (n * k) → Bool => output (chunks n k w) ∈ E)
  refine ⟨n * k, F, fun x => ?_, ?_⟩
  · rw [Finset.mem_filter]
    exact ⟨fun h => ⟨Finset.mem_univ _, h⟩, And.right⟩
  change ∑ e ∈ E, wt r e = ∑ w ∈ F, wt s w
  let weight (z : Fin n → Fin k → Bool) := ∏ i, wt s (z i)
  have fiber (e : Fin n → Bool) :
      wt r e = ∑ z : Fin n → Fin k → Bool with output z = e, weight z := by
    unfold wt
    simp_rw [← hφ]
    rw [Finset.prod_univ_sum]
    apply Finset.sum_congr _ (fun _ _ => rfl)
    ext z
    simp [Fintype.mem_piFinset, output, funext_iff]
  calc
    _ = ∑ e ∈ E, ∑ z : Fin n → Fin k → Bool with output z = e, weight z :=
      Finset.sum_congr rfl fun e _ => fiber e
    _ = ∑ z : Fin n → Fin k → Bool with output z ∈ E, weight z :=
      Finset.sum_fiberwise_eq_sum_filter _ _ _ _
    _ = _ := by
      symm
      simp only [F, Finset.sum_filter]
      apply Fintype.sum_equiv (chunks n k)
      intro w
      simp [weight, wt_chunks s n k w]

private theorem two_bit (s r : ℝ) (φ : Bool → Bool → Bool)
    (hφ : ∀ b : Bool, (∑ i : Bool, ∑ j : Bool,
      if φ i j = b then bit s i * bit s j else 0) = bit r b) :
    BernoulliContinuousImage r s := by
  apply block_image s r 2 (fun w => φ (w 0) (w 1))
  intro b
  rw [Finset.sum_filter]
  calc
    _ = ∑ p : Bool × Bool, if φ p.1 p.2 = b then bit s p.1 * bit s p.2 else 0 := by
      apply Fintype.sum_equiv (finTwoArrowEquiv Bool)
      intro w
      simp [wt, Fin.prod_univ_two, finTwoArrowEquiv]
    _ = _ := (Fintype.sum_prod_type _).trans (hφ b)

/-- Composing continuous maps composes the Bernoulli pushforwards they realize. -/
theorem image_trans {r s t : ℝ} (h₁ : BernoulliContinuousImage r s)
    (h₂ : BernoulliContinuousImage s t) : BernoulliContinuousImage r t := by
  obtain ⟨f, hf, hp⟩ := h₁
  obtain ⟨g, hg, hq⟩ := h₂
  refine ⟨f ∘ g, hf.comp hg, fun n E => ?_⟩
  obtain ⟨m, F, hm, hw⟩ := hp n E
  obtain ⟨k, H, hk, hw'⟩ := hq m F
  exact ⟨k, H, fun x => (hm (g x)).trans (hk x), hw.trans hw'⟩

/-- The identity map realizes the parameter itself. -/
theorem image_self (r : ℝ) : BernoulliContinuousImage r r :=
  ⟨id, continuous_id, fun n E => ⟨n, E, fun _ => Iff.rfl, rfl⟩⟩

/-- Complementing a bit exchanges the two biases. -/
theorem image_complement (s : ℝ) : BernoulliContinuousImage (1 - s) s := by
  apply two_bit s _ (fun i _ => !i)
  intro b
  cases b <;> simp [bit]
  all_goals ring

/-- The conjunction of the two bits in a block has success probability squared. -/
theorem image_square (s : ℝ) : BernoulliContinuousImage (s ^ 2) s := by
  apply two_bit s _ (· && ·)
  intro b
  cases b <;> simp [bit]
  all_goals ring

/-- Accepting every two-bit pattern except true-false gives the complementary mixed weight. -/
theorem image_mixed (s : ℝ) : BernoulliContinuousImage (1 - s * (1 - s)) s := by
  apply two_bit s _ (fun i j => !i || j)
  intro b
  cases b <;> simp [bit]
  ring

end TopologyByExample.OpenProblems.Solutions.TbeOp2156
