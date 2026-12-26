/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalColors
public import TopologyByExample.OpenProblems.Resolved.CpOrdinalSafe

/-!
# Discreteness of the families of assigned prefixes

Use the first cutoff at which an open set for a truncated pattern already
contains the function. At a possible accumulation point take the last jump
of its pattern. Nearby functions of a fixed colour have the same pattern
through that jump, and have the terminal value just after it. The open set
chosen for this prefix contains the accumulation point. The assigned cutoff
is therefore at most the successor of that jump. The colour fixes every
such cutoff, so locally there is only one assigned prefix.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalCover

/-- A pattern assigns a bit for each threshold at every ordinal. -/
abbrev Pattern (Γ : Finset ℚ) := K → Γ → Bool

variable {Γ : Finset ℚ} {n m : ℕ} {χ : Pattern Γ → K → ℕ} {O : Pattern Γ → Set Z}

/-- At a common jump the colour specifies the prefix and any earlier cutoff. -/
def Records (χ : Pattern Γ → K → ℕ) : Prop :=
  ∀ q t p s b, Continuous q → Continuous t →
    q b ≠ q (Order.succ b) → t b ≠ t (Order.succ b) → χ q p = χ t s →
    (∀ x ≤ b, q x = t x) ∧ min p (Order.succ b) = min s (Order.succ b)

/-- A function in this piece is assigned the pattern w by choosing
the earliest eligible cutoff whose open set covers the function. -/
def piece (O : Pattern Γ → Set Z) (χ : Pattern Γ → K → ℕ) (n m : ℕ)
    (w : Pattern Γ) : Set Z :=
  {f | Safe Γ n f ∧ f ∈ O w ∧ ∃ a, χ (code Γ f) a = m ∧ cut (code Γ f) a = w ∧
    ∀ p, (p = ⊥ ∨ code Γ f p = code Γ f ⊤) →
      {g : Z | code Γ g = cut (code Γ f) p} ⊆ O (cut (code Γ f) p) ∧
      (f ∈ O (cut (code Γ f) p) → a ≤ p)}

private theorem stable_cut (hc : Records χ) (y : Z)
    (hfreq : ∃ᶠ g in 𝓝 y, Safe Γ n g ∧ ∃ a, χ (code Γ g) a = m) :
    ∃ p s : K, ∀ᶠ g in 𝓝 y, Safe Γ n g → ∀ a, χ (code Γ g) a = m →
      (p = ⊥ ∨ code Γ g p = code Γ g ⊤) ∧
      cut (code Γ g) p = code Γ y ∧ min a p = s := by
  have hy : Safe Γ n y := (safe_closed Γ n).mem_of_frequently_of_tendsto
    (hfreq.mono fun _ h ↦ h.1) tendsto_id
  rcases last_cut (safe_continuous hy) with h | ⟨b, hb, ht⟩
  · refine ⟨⊥, ⊥, ?_⟩
    filter_upwards [safe_eventually hy ⊤] with g hg
    intro _ a _
    refine ⟨Or.inl rfl, funext fun x ↦ ?_, min_bot_right _⟩
    simpa only [cut, not_lt_bot, ite_false] using hg.trans (h x).symm
  let p := Order.succ b
  have hp : b < p := (Order.le_succ b).lt_of_ne fun h ↦ hb (congrArg (code Γ y) h)
  let A := fun g ↦ code Γ g b ≠ code Γ g p ∧ code Γ g ⊤ = code Γ y ⊤ ∧
    code Γ g p = code Γ g ⊤
  have ha : ∀ᶠ g in 𝓝 y, A g := by
    filter_upwards [safe_eventually hy b, safe_eventually hy p, safe_eventually hy ⊤]
      with g hgb hgp hgt
    exact ⟨by rw [hgb, hgp]; exact hb, hgt, hgp.trans ((ht p hp).trans hgt.symm)⟩
  obtain ⟨g₀, ⟨hg₀, a₀, h₀⟩, hA₀⟩ := (hfreq.and_eventually ha).exists
  refine ⟨p, min a₀ p, ?_⟩
  filter_upwards [ha] with g hA
  intro hg a hm
  have same (z : Z) (hz : Safe Γ n z) (d : K) (hd : χ (code Γ z) d = m) (hAz : A z) :=
    hc _ _ a d b (safe_continuous hg) (safe_continuous hz) hA.1 hAz.1 (hm.trans hd.symm)
  refine ⟨Or.inr hA.2.2, funext fun x ↦ ?_, (same g₀ hg₀ a₀ h₀ hA₀).2⟩
  by_cases hx : x < p
  · obtain ⟨z, ⟨hz, d, hd⟩, hAz, hzx⟩ :=
      (hfreq.and_eventually (ha.and (safe_eventually hy x))).exists
    rw [cut, ite_eq_left hx]
    exact ((same z hz d hd hAz).1 x (Order.le_of_lt_succ hx)).trans hzx
  · rw [cut, ite_eq_right hx]
    exact hA.2.1.trans (ht x (hp.trans_le (le_of_not_gt hx))).symm

private theorem cut_twice (q : Pattern Γ) (a p : K) (ha : a ≤ p) :
    cut (cut q p) a = cut q a := by
  funext x
  by_cases h : x < a
  · simp only [cut, ite_eq_left h, ite_eq_left (h.trans_le ha)]
  · simp [cut, h]

private theorem local_piece (ho : ∀ w, IsOpen (O w)) (hc : Records χ) (y : Z) :
    ∃ w : Pattern Γ, ∀ᶠ g in 𝓝 y, ∀ v, g ∈ piece O χ n m v → v = w := by
  by_cases hfreq : ∃ᶠ g in 𝓝 y, ∃ v, g ∈ piece O χ n m v
  · have h' : ∃ᶠ g in 𝓝 y, Safe Γ n g ∧ ∃ a, χ (code Γ g) a = m := by
      refine hfreq.mono ?_
      rintro g ⟨v, hg, _, a, ha, _⟩
      exact ⟨hg, a, ha⟩
    obtain ⟨p, s, hp⟩ := stable_cut hc y h'
    obtain ⟨f, ⟨w, hf, _, a, ha, _, hmin⟩, hpf⟩ := (hfreq.and_eventually hp).exists
    obtain ⟨hgood, heq, _⟩ := hpf hf a ha
    have hmem : y ∈ O (code Γ y) := by
      rw [← heq]
      exact (hmin p hgood).1 heq.symm
    refine ⟨cut (code Γ y) s, ?_⟩
    filter_upwards [hp, (ho _).mem_nhds hmem] with g hpg hg
    rintro v ⟨hs, _, d, hd, rfl, hdmin⟩
    obtain ⟨hgood', heq', hds⟩ := hpg hs d hd
    have hle := (hdmin p hgood').2 (by rw [heq']; exact hg)
    rw [min_eq_left hle] at hds
    rw [← heq', ← hds]
    exact (cut_twice _ _ _ hle).symm
  · refine ⟨code Γ y, ?_⟩
    filter_upwards [not_frequently.mp hfreq] with g hg
    exact fun v hv ↦ (hg ⟨v, hv⟩).elim

/-- Each layer of the refinement is discrete, even after taking closures. -/
theorem discrete (ho : ∀ w, IsOpen (O w)) (hc : Records χ) (n m : ℕ) :
    TopologyByExample.IsDiscreteFamily (fun w ↦ closure (piece O χ n m w)) := by
  intro y
  obtain ⟨w, hw⟩ := local_piece (n := n) (m := m) ho hc y
  obtain ⟨U, hu, hu', hy⟩ := mem_nhds_iff.mp hw
  have he (v) (hv : (U ∩ closure (piece O χ n m v)).Nonempty) : v = w := by
    obtain ⟨x, hx, hvx⟩ := hv
    obtain ⟨g, hg, hvg⟩ := mem_closure_iff.mp hvx U hu' hx
    exact hu hg v hvg
  exact ⟨U, hu', hy, fun v z hv hz ↦ (he v hv).trans (he z hz).symm⟩

end TopologyByExample.OpenProblems.Resolved.CpOrdinalCover
