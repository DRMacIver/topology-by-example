/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Weight
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Transfer of coefficient arrays

A substitution of monomials eventually preserves degree and separates any
fixed pair of monomials. Convergence of every coefficient under such a
substitution already gives bounds on the transferred series. Tightness
records that all large input coefficients are captured.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology

variable {α β ι κ : Type*} {D : Filter α} {σ : α → Finset κ → Finset ι}
  {F : α → Series ι} {G : Series κ} {d : ℕ} {C ε : ℝ}

/-- Preservation of finite monomial patterns modulo a filter. -/
structure Separates (D : Filter α) (σ : α → Finset κ → Finset ι) : Prop where
  /-- The degree of each monomial is eventually preserved. -/
  card : ∀ m, ∀ᶠ a in D, (σ a m).card = m.card
  /-- Different monomials eventually give different images. -/
  ne : ∀ m n, m ≠ n → ∀ᶠ a in D, σ a m ≠ σ a n

/-- Coefficientwise transfer along a substitution. -/
def Projects (D : Filter α) (σ : α → Finset κ → Finset ι)
    (F : α → Series ι) (G : Series κ) : Prop :=
  ∀ m, Tendsto (fun a ↦ F a (σ a m)) D (𝓝 (G m))

/-- Every coefficient of significant size comes from a fixed finite set. -/
def Tight (D : Filter α) (σ : α → Finset κ → Finset ι) (F : α → Series ι) : Prop :=
  ∀ ε > 0, ∃ S : Finset (Finset κ), ∀ᶠ a in D, ∀ n, ε ≤ |F a n| → ∃ m ∈ S, σ a m = n

/-- Each non-negligible monomial evaluates to the required sign in the limit. -/
def Agrees (D : Filter α) (σ : α → Finset κ → Finset ι) (G : Series κ)
    (z : ι → Bool) (z' : κ → Bool) : Prop :=
  ∀ m, G m ≠ 0 → ∀ᶠ a in D, char (σ a m) z = char m z'

/-- The maximum absolute coefficient tends to zero. -/
def Diffuse (D : Filter α) (F : α → Series ι) : Prop :=
  ∀ ε > 0, ∀ᶠ a in D, ∀ m, |F a m| < ε

theorem Separates.finite (h : Separates D σ) (s : Finset (Finset κ)) :
    ∀ᶠ a in D, Set.InjOn (σ a) s := by
  have hh : ∀ᶠ a in D, ∀ m ∈ s, ∀ n ∈ s, σ a m = σ a n → m = n := by
    refine s.finite_toSet.eventually_all.mpr fun m _ ↦ s.finite_toSet.eventually_all.mpr
      fun n _ ↦ ?_
    by_cases hmn : m = n
    · exact .of_forall fun _ _ ↦ hmn
    exact (h.ne m n hmn).mono fun _ hn he ↦ (hn he).elim
  exact hh.mono fun _ ha _ hm _ hn ↦ ha _ hm _ hn

theorem Projects.weight [D.NeBot] (h : Projects D σ F G) (hs : Separates D σ)
    (hw : ∀ᶠ a in D, Weight (F a) d C) : Weight G d C := by
  classical
  constructor
  · intro m hm
    refine tendsto_nhds_unique_of_eventuallyEq (h m) tendsto_const_nhds ?_
    filter_upwards [hs.card m, hw] with a he ha
    exact ha.degree _ (by rwa [he])
  intro s
  have ht : Tendsto (fun a ↦ ∑ m ∈ s, |F a (σ a m)|) D (𝓝 (∑ m ∈ s, |G m|)) :=
    tendsto_finsetSum _ fun m _ ↦ (h m).abs
  refine le_of_tendsto ht ?_
  filter_upwards [hs.finite s, hw] with a he ha
  have hh := ha.cost (s.image (σ a))
  rwa [Finset.sum_image he] at hh

theorem Projects.constant (h : Projects D σ F G) (hs : Separates D σ) :
    Tendsto (fun a ↦ F a ∅) D (𝓝 (G ∅)) := by
  refine (h ∅).congr' ?_
  filter_upwards [hs.card ∅] with a ha
  rw [Finset.card_empty, Finset.card_eq_zero] at ha
  rw [ha]

theorem Projects.abs_le [D.NeBot] (h : Projects D σ F G) (hs : Separates D σ)
    (hw : ∀ᶠ a in D, ∀ m, m ≠ ∅ → |F a m| ≤ C) (m : Finset κ) (hm : m ≠ ∅) :
    |G m| ≤ C := by
  refine le_of_tendsto (h m).abs ?_
  filter_upwards [hs.card m, hw] with a he ha
  exact ha _ (fun hz ↦ hm (Finset.card_eq_zero.mp (he.symm.trans (by rw [hz]; rfl))))

theorem Weight.large_finite (h : Weight G d C) (he : 0 < ε) :
    {m | ε ≤ |G m|}.Finite := by
  have hh := h.summable.tendsto_cofinite_zero.eventually_lt_const he
  exact (mem_cofinite.mp hh).subset fun m hm ↦ not_lt.mpr hm

end Walsh

end TopologyByExample.Forcing.CaptureSmall
