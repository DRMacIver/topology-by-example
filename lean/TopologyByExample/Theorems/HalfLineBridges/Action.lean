/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Motion
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Homeomorphism groups in the presence of a closed interval in a chart

Increasing changes of coordinates supported on a single interval
give uncountably many homeomorphisms, some of infinite order.
A proper subinterval gives a second motion failing to commute
with the first and allows any prescribed point to stay fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bends

variable {Y : Type*} [TopologicalSpace Y] {f : ℝ → Y} {a b c d : ℝ}
    (hf : IsOpenEmbedding f) (hk : IsClosed (f '' Icc a b))

include hf hk

theorem subinterval (ha : a ≤ c) (hb : d ≤ b) :
    IsClosed (f '' Icc c d) := by
  have hs : f '' Icc c d ⊆ f '' Icc a b := image_mono (Icc_subset_Icc ha hb)
  refine isClosed_of_closure_subset fun z hz ↦ ?_
  have hy : z ∈ range f := image_subset_range _ _ (hk.closure_subset_iff.mpr hs hz)
  exact Bands.chart_trace hf (Or.inl (image_subset_range _ _))
    (isCompact_Icc.image hf.continuous) Subset.rfl hy hz

theorem many (hab : a < b) : ¬CountableHomeomorphismGroup Y := by
  obtain ⟨c, hc⟩ := nonempty_Ioo.mpr hab
  intro h
  let _ := h.out
  have hs := (countable_range fun e : Y ≃ₜ Y ↦ e (f c)).preimage hf.injective
  obtain ⟨d, hd, hn⟩ := (hs.dense_compl ℝ).inter_open_nonempty _ isOpen_Ioo ⟨c, hc⟩
  exact hn ⟨slide hf hk hc hd, slide_at _ _ hc hd⟩

theorem independent (hab : a < b) : ¬AbelianHomeomorphismGroup Y := by
  obtain ⟨p, hp, hp'⟩ := exists_between hab
  obtain ⟨u, hu, hu'⟩ := exists_between hp
  obtain ⟨v, hv, hv'⟩ := exists_between hp'
  obtain ⟨w, hw, hw'⟩ := exists_between hv'
  have hu₀ : u ∈ Ioo a b := ⟨hu, hu'.trans hp'⟩
  have hv₀ : v ∈ Ioo a b := ⟨hp.trans hv, hv'⟩
  have hv₁ : v ∈ Ioo p b := ⟨hv, hv'⟩
  have hw₁ : w ∈ Ioo p b := ⟨hv.trans hw, hw'⟩
  have hx : f u ∉ f '' Icc p b := by
    rintro ⟨t, ht, he⟩
    exact hu'.not_ge ((hf.injective he) ▸ ht.1)
  have hk' := subinterval hf hk hp.le le_rfl
  intro h
  have he := congrArg (fun g : Y ≃ₜ Y ↦ g (f u))
    (h.out (slide hf hk hu₀ hv₀) (slide hf hk' hv₁ hw₁))
  dsimp only [Homeomorph.trans_apply] at he
  rw [slide_at, slide_at, slide_outside _ _ _ _ hx, slide_at] at he
  exact hw.ne (hf.injective he.symm)

theorem endless (hab : a < b) : ¬TorsionHomeomorphismGroup Y := by
  obtain ⟨u, hu, hu'⟩ := exists_between hab
  obtain ⟨v, hv, hv'⟩ := exists_between hu'
  have hu₀ : u ∈ Ioo a b := ⟨hu, hu'⟩
  have hv₀ : v ∈ Ioo a b := ⟨hu.trans hv, hv'⟩
  let e := bend hu₀ hv₀
  let m : Y → Y := slide hf hk hu₀ hv₀
  have hg : StrictMono (fun n : ℕ ↦ (e : ℝ → ℝ)^[n] u) := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    rw [iterate_succ_apply]
    exact e.strictMono.iterate n (hv.trans_eq (at_point hu₀ hv₀).symm)
  have hi (n : ℕ) : (e : ℝ → ℝ)^[n] u ∈ Icc a b ∧
      m^[n] (f u) = f ((e : ℝ → ℝ)^[n] u) := by
    induction n with
    | zero => exact ⟨Ioo_subset_Icc_self hu₀, rfl⟩
    | succ n ih =>
      rw [iterate_succ_apply', iterate_succ_apply', ih.2]
      exact ⟨maps e (at_left _ _) (at_right _ _) ih.1,
        move_at hf hk e (at_left _ _) (at_right _ _) ih.1⟩
  intro h
  obtain ⟨n, hn, he⟩ := h.out (slide hf hk hu₀ hv₀)
  exact (hg hn).ne (hf.injective ((congrFun he (f u)).symm.trans (hi n).2))

theorem avoiding (hab : a < b) (x : Y) (hx : x ∉ f '' Icc a b) :
    ∃ e : Y ≃ₜ Y, e x = x ∧ e ≠ Homeomorph.refl Y := by
  obtain ⟨u, hu, hu'⟩ := exists_between hab
  obtain ⟨v, hv, hv'⟩ := exists_between hu'
  have hu₀ : u ∈ Ioo a b := ⟨hu, hu'⟩
  have hv₀ : v ∈ Ioo a b := ⟨hu.trans hv, hv'⟩
  refine ⟨slide hf hk hu₀ hv₀, slide_outside _ _ _ _ hx, fun he ↦ ?_⟩
  have h := slide_at hf hk hu₀ hv₀
  rw [he, Homeomorph.refl_apply] at h
  exact hv.ne (hf.injective h)

theorem fixing (hab : a < b) (x : Y) :
    ∃ e : Y ≃ₜ Y, e x = x ∧ e ≠ Homeomorph.refl Y := by
  obtain ⟨u, hu, hu'⟩ := exists_between hab
  obtain ⟨v, hv, hv'⟩ := exists_between hu'
  by_cases hx : x ∈ f '' Icc a u
  · refine avoiding hf (subinterval hf hk (hu.trans hv).le le_rfl) hv' x ?_
    obtain ⟨s, hs, rfl⟩ := hx
    rintro ⟨t, ht, he⟩
    exact hv.not_ge (ht.1.trans ((hf.injective he).trans_le hs.2))
  exact avoiding hf (subinterval hf hk le_rfl hu'.le) hu x hx

end Bends

end TopologyByExample.HalfLineBridges
