/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Decay
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Reduction
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Survival

/-!
# Polynomial tests for a block of letters

The two penalties have different bounds. The first depends on the
current order and on the atom probabilities, and its coefficients
decay in the block index. The second has bounds independent of these
choices, and its coefficients are small for small residual coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh

theorem Walsh.carry_abs {ι κ : Type*} (p : ι ↪ κ) {f : Series ι} {C : ℝ}
    (h : ∀ i, |f i| ≤ C) (a : Finset κ) : |carry p f a| ≤ C := by
  by_cases he : a ∈ Set.range (Finset.map p)
  · obtain ⟨b, rfl⟩ := he
    rw [carry_map]
    exact h _
  rw [carry_zero _ _ he, abs_zero]
  exact (abs_nonneg _).trans (h ∅)

/-- Coefficient cost of a quadratic penalty. -/
def charge (δ : ℝ) (n : ℕ) (C D : ℝ) : ℝ := ((δ/2) ^ 2)⁻¹ * (n * (C * D))

/-- The single test used to select good sign assignments. -/
def score {κ : Type*} (η : ℝ) (r : ℕ) (H E B : Series κ) (z : κ → Bool) : ℝ :=
  value H z - value E z / η ^ (r * 2) - value B z / η

namespace Code.Good

variable {α β γ ι κ : Type*} [Fintype α] [Finite β] [Fintype γ] [Fintype ι]
  {u : Code α ι} {q d j b D t l : ℕ} {C ε δ : ℝ} {X : Finset ι}
  {s : Finset β} {x : α → β → κ} {F : α → γ → Series κ}

theorem block (h : u.Good q d j) (hr : u.Regular q u.live X)
    (hd : q + X.card ≤ Fintype.card ι) (hj : D ≤ j)
    (hx : ∀ a ∈ u.live, Set.InjOn (x a) s)
    (hp : ∀ i ∈ s, ∀ y, (Mass.onSet h.nonempty).avg (fun a ↦ bit (x a i = y)) ≤
      1 / (w D j : ℝ))
    (hf : ∀ a ∈ u.live, ∀ k, Weight (F a k) l C)
    (he : ∀ a ∈ u.live, ∀ k i, |F a k i| ≤ ε) (hε : 0 ≤ ε) (hδ : 0 < δ)
    (hb : s.card ≤ b) (ht : t ≤ q) (e : β → Bool) :
    let r := length q D
    ∃ E B : Series κ,
      Weight E (r * b + r * b) (2 ^ r * 2 ^ r) ∧
      (∀ i, |E i| ≤ decay b q D j) ∧
      Weight B (l + l) (charge δ (Fintype.card γ) C C) ∧
      (∀ i, |B i| ≤ charge δ (Fintype.card γ) C ε) ∧
      ∀ (H : Series κ) (z : κ → Bool), value H z ≤ 1 → 0 < score (quota b t) r H E B z →
        ∀ S : Finset ι, S.card ≤ t → Disjoint S X → ∀ A ⊆ S, 0 < value H z ∧
          Many u.live (2 ^ (b + t + 3)) (fun a ↦ u.Fits S A a ∧
            (∀ i ∈ s, z (x a i) = e i) ∧ ∀ k, |value (F a k) z| < δ) := by
  classical
  intro r
  obtain ⟨T, y, G, hy, hy', hc, hg, hg', hpay⟩ :=
    reduce h.nonempty hx hp hf he hε hδ
  let p := Function.Embedding.subtype (· ∈ T)
  let m := Mass.onSet h.nonempty
  let E := majorant s y e m (h.observe r)
  let B (z : T → Bool) := m.avg fun a ↦ G a z
  have hl : Limited E (r*b + r*b) (2^r * 2^r) :=
    (limited_majorant s y e m (h.observe r)).mono
      (Nat.add_le_add (Nat.mul_le_mul_left _ hb) (Nat.mul_le_mul_left _ hb)) le_rfl
  refine ⟨carry p (coeff E), carry p (coeff B), hl.weight.carry p,
    carry_abs p (h.majorant_bound s y e hj hy' hb hc),
    (Limited.avg m hg).weight.carry p, carry_abs p (coeff_avg_bound m hg'),
    fun H z hh hw S hs hs' A ha ↦ ?_⟩
  rw [score, value_carry, value_carry, value_coeff, value_coeff] at hw
  let H' : (T → Bool) → ℝ := fun _ ↦ value H z
  obtain ⟨hh', K, hk, hk', ok⟩ := h.survives hr hd (hs.trans ht) hs' ha hb hs
    (z := z ∘ p) (B := G) (x := y) (e := e) (r := r)
    (fun a h' ↦ hpay a h' z) (H := H') hh hw
  refine ⟨hh', K, hk, hk', fun a h' ↦ ?_⟩
  obtain ⟨h₁, h₂, h₃⟩ := ok a h'
  refine ⟨h₁, fun i hi ↦ ?_, h₃⟩
  rw [← hy _ (hk h') i]
  exact h₂ i hi

end Code.Good

end TopologyByExample.Forcing.CaptureSmall
