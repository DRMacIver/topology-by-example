/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactMinimalTrace
public import TopologyByExample.Theorems.ScottFusion

/-!
# Limits of finite chains of minimal elements

Encode minimal points by their membership in basic open sets together with
finite covers witnessing minimality. This implements the countability step
in He and Zhang, arXiv:2610.17759, Theorem 4.13, by a direct diagonal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X]

/-- A chain through the selected compact sets, possibly skipping indices. -/
theorem compact_chain (K M : ℕ → Set X) (b : ℕ → Set X) (hb : IsTopologicalBasis (range b))
    (hk : ∀ i, IsCompact (K i))
    (hm : ∀ i, ∀ y ∈ M i, y ∈ K i ∧ ∀ z ∈ K i, SpecLE z y → z = y)
    (D : OmegaOne → Set X) (hd : Antitone D) (h0 : ∀ a, (M 0 ∩ D a).Nonempty)
    (hs : ∀ i x a, x ∈ M i → x ∈ D a → ∀ β < a, ∃ j ≥ i + 1, ∃ y ∈ M j ∩ D β, SpecLE x y) :
    ∃ z : ℕ → X, (∀ i, ∃ j ≥ i, z i ∈ K j) ∧ ∀ i, SpecLE (z i) (z (i+1)) := by
  classical
  have cover (i j : ℕ) (x : X) : ∃ s : Finset ℕ, x ∈ M i → x ∈ b j →
      K i \ b j ⊆ ⋃ l ∈ s, b l ∧ ∀ l ∈ s, x ∉ b l := by
    by_cases h : x ∈ M i ∧ x ∈ b j
    · obtain ⟨s, h'⟩ := minimal_finite_cover (hk i) hb (hm i x h.1).2 h.2
      exact ⟨s, fun _ _ ↦ h'⟩
    · exact ⟨∅, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose s hs' using cover
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Bool × Finset ℕ)
  let cert := fun i j x ↦ e (decide (x ∈ b j), s i j x)
  obtain ⟨k, f, hki, hf, hc⟩ := fusion SpecLE M cert D hd h0 hs
  have lim (i : ℕ) : ∃ z ∈ K (k i), ∀ j, z ∈ b j ↔ ∀ᶠ n in atTop, f n i ∈ b j := by
    let y := fun n ↦ if h : f n i ∈ M (k i) then f n i else f (hf i).exists.choose i
    have hy (n) : y n ∈ M (k i) := by
      unfold y
      split
      · assumption
      · exact (hf i).exists.choose_spec.1
    have eq : ∀ᶠ n in atTop, y n = f n i := (hf i).mono fun n hn ↦ dite_eq_left hn.1
    have fix (j) : ∃ x ∈ M (k i), ∀ᶠ n in atTop,
        (y n ∈ b j ↔ x ∈ b j) ∧ s (k i) j (y n) = s (k i) j x := by
      obtain ⟨c, h⟩ := hc i j
      have ev : ∀ᶠ n in atTop, cert (k i) j (y n) = c := by
        filter_upwards [eq, h] with n hn h' using hn.symm ▸ h'
      obtain ⟨m, hm'⟩ := ev.exists
      refine ⟨y m, hy m, ev.mono fun n hn ↦ ?_⟩
      have hpair := he (hn.trans hm'.symm)
      simpa using hpair
    have stable (j) : (∀ᶠ n in atTop, y n ∈ b j) ∨ (∀ᶠ n in atTop, y n ∉ b j) := by
      obtain ⟨x, _, h⟩ := fix j
      by_cases hx : x ∈ b j
      · exact Or.inl (h.mono fun _ hn ↦ hn.1.mpr hx)
      · exact Or.inr (h.mono fun _ hn h' ↦ hx (hn.1.mp h'))
    have covers (j) (hj : ∀ᶠ n in atTop, y n ∈ b j) :
        ∃ t : Finset ℕ, K (k i) \ b j ⊆ ⋃ l ∈ t, b l ∧ ∀ l ∈ t, ∀ᶠ n in atTop, y n ∉ b l := by
      obtain ⟨x, hx, h⟩ := fix j
      obtain ⟨m, hm', hm''⟩ := (h.and hj).exists
      refine ⟨s (k i) j x, (hs' _ _ _ hx (hm'.1.mp hm'')).1, fun l hl ↦ ?_⟩
      filter_upwards [h, hj] with n hn hn'
      exact (hs' _ _ _ (hy n) hn').2 l (hn.2.symm ▸ hl)
    obtain ⟨z, hz, h⟩ := exists_limit_trace (hk (k i)) hb
      (fun n ↦ (hm _ _ (hy n)).1) stable covers
    exact ⟨z, hz, fun j ↦ (h j).trans (eventually_congr (eq.mono fun n hn ↦ by rw [hn]))⟩
  choose z hz h using lim
  refine ⟨z, fun i ↦ ⟨_, hki i, hz i⟩, fun i ↦ specLE_iff_forall_isOpen.mpr ?_⟩
  intro U ho hu
  obtain ⟨_, ⟨j, rfl⟩, hj, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  apply hsub
  apply (h (i+1) j).mpr
  filter_upwards [hf i, (h i j).mp hj] with n hn hn'
  exact specLE_iff_forall_isOpen.mp hn.2 _ (hb.isOpen (mem_range_self j)) hn'

end TopologyByExample.SecondScott
