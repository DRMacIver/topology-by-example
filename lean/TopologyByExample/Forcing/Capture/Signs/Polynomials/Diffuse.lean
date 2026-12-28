/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Atoms
import Mathlib.Tactic.Linarith

/-!
# Removing the atomic part

The active atoms recover every transferred coefficient in the limit.
Both the original series and the recovered part have their large
coefficients on a finite set of moving monomials. Thus the difference
has maximal coefficient tending to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {α ι κ : Type*} {D : Filter α} {σ : α → Finset κ → Finset ι}
  {F F' : α → Series ι} {G G' : Series κ} {d : ℕ} {C : ℝ}

theorem Weight.atomic_tight (h : Weight G d C) (D : Filter α)
    (σ : α → Finset κ → Finset ι) : Tight D σ fun a ↦ Walsh.atomic (σ a) G := by
  classical
  intro ε he
  refine ⟨(h.large_finite he).toFinset, .of_forall fun a n hn ↦ ?_⟩
  change ε ≤ |Walsh.atomic (σ a) G n| at hn
  by_cases ht : n ∈ Set.range (placement (σ a) G)
  · obtain ⟨m, rfl⟩ := ht
    rw [atomic_place] at hn
    exact ⟨m, (h.large_finite he).mem_toFinset.mpr hn, rfl⟩
  rw [atomic_zero ht, abs_zero] at hn
  exact (he.not_ge hn).elim

theorem Weight.atomic_projects (h : Weight G d C) (hs : Separates D σ) :
    Projects D σ (fun a ↦ Walsh.atomic (σ a) G) G := by
  intro m
  by_cases hm : G m ≠ 0
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [h.eventually_active hs hm] with a ha
    exact (atomic_apply ha).symm
  replace hm := not_not.mp hm
  rw [hm, Metric.tendsto_nhds]
  intro ε he
  have ht : ∀ᶠ a in D, ∀ n, ε ≤ |G n| → σ a m ≠ σ a n := by
    refine (h.large_finite he).eventually_all.mpr fun n hn ↦ hs.ne _ _ ?_
    intro he'
    change ε ≤ |G n| at hn
    rw [← he', hm, abs_zero] at hn
    exact he.not_ge hn
  filter_upwards [ht] with a ha
  rw [Real.dist_eq, sub_zero]
  by_contra! hn
  by_cases hh : σ a m ∈ Set.range (placement (σ a) G)
  · obtain ⟨n, hne⟩ := hh
    rw [← hne, atomic_place] at hn
    exact ha n hn hne.symm
  rw [atomic_zero hh, abs_zero] at hn
  exact he.not_ge hn

theorem Tight.sub (h : Tight D σ F) (h' : Tight D σ F') :
    Tight D σ (fun a n ↦ F a n - F' a n) := by
  classical
  intro ε he
  obtain ⟨S, hs⟩ := h _ (half_pos he)
  obtain ⟨T, ht⟩ := h' _ (half_pos he)
  refine ⟨S ∪ T, ?_⟩
  filter_upwards [hs, ht] with a ha hb n hn
  rcases le_total |F' a n| |F a n| with hle | hle
  · obtain ⟨m, hm, he⟩ := ha n (by linarith [abs_sub (F a n) (F' a n)])
    exact ⟨m, Finset.mem_union_left _ hm, he⟩
  obtain ⟨m, hm, he⟩ := hb n (by linarith [abs_sub (F a n) (F' a n)])
  exact ⟨m, Finset.mem_union_right _ hm, he⟩

theorem Projects.sub (h : Projects D σ F G) (h' : Projects D σ F' G') :
    Projects D σ (fun a n ↦ F a n - F' a n) (fun m ↦ G m - G' m) :=
  fun m ↦ (h m).sub (h' m)

theorem Tight.diffuse (h : Tight D σ F) (hp : Projects D σ F (fun _ ↦ 0)) :
    Diffuse D F := by
  intro ε he
  obtain ⟨S, hs⟩ := h ε he
  have ht : ∀ᶠ a in D, ∀ m ∈ S, |F a (σ a m)| < ε := by
    refine S.finite_toSet.eventually_all.mpr fun m _ ↦ ?_
    exact (hp m).abs.eventually_lt_const (by rwa [abs_zero])
  filter_upwards [hs, ht] with a ha hb n
  by_contra! hn
  obtain ⟨m, hm, rfl⟩ := ha n hn
  exact hn.not_gt (hb _ hm)

/-- Subtract the transported dominant atoms. -/
def residue (f : Finset κ → Finset ι) (F : Series ι) (G : Series κ) : Series ι :=
  fun n ↦ F n - atomic f G n

theorem Projects.diffuse (h : Projects D σ F G) (hs : Separates D σ)
    (ht : Tight D σ F) (hg : Weight G d C) :
    Diffuse D (fun a ↦ residue (σ a) (F a) G) := by
  apply (ht.sub (hg.atomic_tight D σ)).diffuse
  simpa only [sub_self] using h.sub (hg.atomic_projects hs)

end Walsh

end TopologyByExample.Forcing.CaptureSmall
