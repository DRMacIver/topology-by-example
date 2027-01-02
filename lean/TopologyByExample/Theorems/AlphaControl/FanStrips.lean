/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Grid
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Thinning a grid away from ultrafilter limits

An ultrafilter which does not converge to any of a countable list of
points contains a sequence of sets eventually missing a neighbourhood
of each point. We shall use this both for single rows of a grid and
for a free ultrafilter of the row ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Control.Fans

variable {X : Type*} {t : ℕ × ℕ → X}

/-- Given one potential limit per row, retain infinitely many rows
such that every retained row contains only finitely many of the
remaining potential limits. -/
theorem thin_limits (ht : Injective t) (y : ℕ → X) :
    ∃ b : ℕ → ℕ, Injective b ∧
      ∀ i, (range (fun j ↦ t (b i, j)) ∩ range (y ∘ b)).Finite := by
  let J (i : ℕ) := {k | y k ∈ range (fun j ↦ t (i, j))}
  by_cases h : ∃ i, (J i).Infinite
  · obtain ⟨i, hi⟩ := h
    let e := (hi.sdiff (finite_singleton i)).natEmbedding _
    let b : ℕ → ℕ := Subtype.val ∘ e
    refine ⟨b, Subtype.val_injective.comp e.injective, fun k ↦ finite_empty.subset ?_⟩
    rintro _ ⟨⟨j, rfl⟩, l, hl⟩
    obtain ⟨m, hm⟩ := (e l).property.1
    exact ((e k).property.2 (Prod.mk.inj (ht (hm.trans hl))).1.symm).elim
  refine ⟨id, injective_id, fun i ↦ ?_⟩
  have hf : (J i).Finite := not_infinite.mp fun hi ↦ h ⟨i, hi⟩
  refine (hf.image y).subset ?_
  rintro _ ⟨hm, j, rfl⟩
  exact ⟨j, hm, rfl⟩

/-- Each of a sequence of large sets of indices offers a distinct choice. -/
theorem pick_large (A : ℕ → Set ℕ) (ha : ∀ n, A n ∈ hyperfilter ℕ) :
    ∃ e : ℕ → ℕ, Injective e ∧ ∀ n, e n ∈ A n :=
  choose_distinct A fun n hf ↦ hf.notMem_hyperfilter (ha n)

variable [TopologicalSpace X] [T2Space X]

/-- Sets from an ultrafilter can eventually miss a neighbourhood
of every point in a countable list of nonlimits. -/
theorem strips [Nonempty X] (p : Ultrafilter X) {S : Set X} (hs : S.Countable)
    (hn : lim (p : Filter X) ∉ S) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ p) ∧
      ∀ z ∈ S, ∃ U ∈ 𝓝 z, ∀ᶠ n in atTop, Disjoint U (V n) := by
  classical
  have h (z : X) (hz : z ∈ S) : ∃ U ∈ 𝓝 z, Uᶜ ∈ p := by
    by_contra! hc
    have hp : (p : Filter X) ≤ 𝓝 z :=
      fun U hu ↦ by_contra fun h ↦ hc U hu (Ultrafilter.compl_mem_iff_notMem.mpr h)
    exact hn ((lim_eq hp).symm ▸ hz)
  choose! U hu hm using h
  obtain ⟨code, hc⟩ := countable_iff_exists_injOn.mp hs
  let F (n : ℕ) := S ∩ code ⁻¹' Iic n
  have hf (n : ℕ) : (F n).Finite :=
    (finite_Iic n).of_injOn (f := code) (fun _ h ↦ h.2) (hc.mono inter_subset_left)
  refine ⟨fun n ↦ ⋂ z ∈ F n, (U z)ᶜ, fun n ↦ ?_, fun z hz ↦ ⟨_, hu z hz, ?_⟩⟩
  · exact (biInter_mem (hf n)).mpr fun z hz ↦ hm z hz.1
  exact (eventually_ge_atTop (code z)).mono fun n hn ↦
    disjoint_left.mpr fun _ hy ht ↦ mem_iInter₂.mp ht z ⟨hz, hn⟩ hy

end TopologyByExample.Alpha.Control.Fans
