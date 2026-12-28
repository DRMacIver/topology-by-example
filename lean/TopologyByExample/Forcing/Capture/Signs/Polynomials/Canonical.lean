/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Project
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Transport

/-!
# Independence of representatives for polynomial projections

Each chart uses a list of distinct labels. Place its answer on the
whole set of labels by extending the coefficients by zero. A nonzero
coefficient has significant size eventually, so tightness of the other
chart supplies a finite list of possible matching representatives.
Eventual comparisons then identify the same monomial in the two lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology

variable {α ι κ ν L : Type*} {D : Filter α} {F : α → Series ι}
  {σ : α → Finset κ → Finset ι} {τ : α → Finset ν → Finset ι}
  {G : Series κ} {H : Series ν} {u : κ ↪ L} {v : ν ↪ L}

/-- Agreement on common monomials and coverage of nonzero coefficients suffice. -/
theorem carry_ext (h : ∀ m n, Finset.map u m = Finset.map v n → G m = H n)
    (hl : ∀ m, G m ≠ 0 → ∃ n, m.map u = Finset.map v n)
    (hr : ∀ n, H n ≠ 0 → ∃ m, Finset.map u m = n.map v) :
    carry u G = carry v H := by
  funext a
  by_cases hu : a ∈ Set.range (Finset.map u)
  · obtain ⟨m, rfl⟩ := hu
    rw [carry_map]
    by_cases hv : m.map u ∈ Set.range (Finset.map v)
    · obtain ⟨n, hn⟩ := hv
      rw [h m n hn.symm, ← hn, carry_map]
    rw [carry_zero v _ hv]
    exact by_contra fun hn ↦ (hl m hn).elim fun n he ↦ hv ⟨n, he.symm⟩
  rw [carry_zero u _ hu]
  by_cases hv : a ∈ Set.range (Finset.map v)
  · obtain ⟨n, rfl⟩ := hv
    rw [carry_map]
    exact (by_contra fun hn ↦ hu (hr n hn)).symm
  rw [carry_zero v _ hv]

/-- A nonzero limit supplies a fixed positive threshold. -/
theorem Projects.significant (h : Projects D σ F G) {m : Finset κ} (hm : G m ≠ 0) :
    ∃ ε > 0, ∀ᶠ x in D, ε < |F x (σ x m)| := by
  obtain ⟨ε, he, he'⟩ := exists_between (abs_pos.mpr hm)
  exact ⟨ε, he, (h m).abs.eventually_const_lt he'⟩

/-- If all the comparisons are decided, one of finitely many candidate
monomials represents a significant coefficient eventually. -/
theorem Tight.represents [D.NeBot] (h : Tight D τ F)
    {a : α → Finset ι} {ε : ℝ} (he : 0 < ε) (hs : ∀ᶠ x in D, ε ≤ |F x (a x)|)
    (hd : ∀ n, (∀ᶠ x in D, a x = τ x n) ∨ ∀ᶠ x in D, a x ≠ τ x n) :
    ∃ n, ∀ᶠ x in D, a x = τ x n := by
  obtain ⟨s, ht⟩ := h ε he
  by_contra hn
  rw [not_exists] at hn
  have hh := s.finite_toSet.eventually_all.mpr fun n _ ↦ (hd n).resolve_left (hn n)
  obtain ⟨x, ⟨hx, hy⟩, hz⟩ := ((hs.and ht).and hh).exists
  obtain ⟨n, hn, he⟩ := hy _ hx
  exact hz n hn he.symm

theorem Projects.represented [D.NeBot] (h : Projects D σ F G) (t : Tight D τ F)
    (he : ∀ m n, ∀ᶠ x in D, σ x m = τ x n ↔ m.map u = n.map v)
    (m : Finset κ) (hm : G m ≠ 0) : ∃ n, m.map u = Finset.map v n := by
  obtain ⟨ε, hε, hs⟩ := h.significant hm
  obtain ⟨s, ht⟩ := t ε hε
  have hh := s.finite_toSet.eventually_all.mpr fun n _ ↦ he m n
  obtain ⟨x, ⟨hx, hy⟩, hz⟩ := ((hs.and ht).and hh).exists
  obtain ⟨n, hn, he⟩ := hy _ hx.le
  exact ⟨n, (hz _ hn).mp he.symm⟩

/-- When the monomial names agree on all comparisons, the resulting
polynomials coincide on the common set of labels. -/
theorem Projects.canonical [D.NeBot] (h : Projects D σ F G) (k : Projects D τ F H)
    (hs : Tight D σ F) (ht : Tight D τ F)
    (he : ∀ m n, ∀ᶠ x in D, σ x m = τ x n ↔ m.map u = n.map v) :
    carry u G = carry v H := by
  refine carry_ext ?_ (h.represented ht he) ?_
  · intro m n hm
    exact tendsto_nhds_unique_of_eventuallyEq (h m) (k n) <|
      (he m n).mono fun x hx ↦ congrArg (F x) (hx.mpr hm)
  intro n hn
  obtain ⟨m, hm⟩ := k.represented (u := v) (v := u) hs
    (fun a b ↦ (he b a).mono fun _ h ↦ eq_comm.trans (h.trans eq_comm)) n hn
  exact ⟨_, hm.symm⟩

end TopologyByExample.Forcing.CaptureSmall.Walsh
