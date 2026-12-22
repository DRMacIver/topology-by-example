/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.DispersionOpenCovers
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Density bounds from dispersion sets and isolated points

Outside a dispersion set, the closure of a singleton has no other points
outside that set. Isolated points with the same punctured closure may be
transposed by homeomorphisms. A bound on the size of each such family gives
a bound on the density of a locally connected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.DispersionIsolatedCardinal

open Cardinals

variable {X : Type*} [TopologicalSpace X]

private def fibre (s : Set X) : Set X :=
  {x | IsOpen ({x} : Set X) ∧ closure {x} \ {x} = s}

/-- Two isolated points with equal punctured closures can be transposed. -/
private theorem swap {s : Set X} {x y : X} (hx : x ∈ fibre s) (hy : y ∈ fibre s) :
    ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, z ≠ x → z ≠ y → e z = z := by
  classical
  have hc : Continuous (Equiv.swap x y) := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    rcases eq_or_ne z x with rfl | hzx
    · exact Filter.mem_of_superset (hx.1.mem_nhds rfl) (singleton_subset_iff.mpr hz)
    rcases eq_or_ne z y with rfl | hzy
    · exact Filter.mem_of_superset (hy.1.mem_nhds rfl) (singleton_subset_iff.mpr hz)
    have he : z ∈ closure ({x} : Set X) ↔ z ∈ closure ({y} : Set X) := by
      have h := congrArg (fun t : Set X ↦ z ∈ t) (hx.2.trans hy.2.symm)
      simpa [hzx, hzy] using h
    have hzu : z ∈ U := by
      rwa [mem_preimage, Equiv.swap_apply_of_ne_of_ne hzx hzy] at hz
    by_cases h : z ∈ closure ({x} : Set X)
    · refine Filter.mem_of_superset (hu.mem_nhds hzu) fun w hw ↦ ?_
      rw [mem_preimage]
      rcases eq_or_ne w x with rfl | hwx
      · rw [Equiv.swap_apply_left]
        exact (specializes_iff_mem_closure.mpr (he.mp h)).mem_open hu hzu
      rcases eq_or_ne w y with rfl | hwy
      · rw [Equiv.swap_apply_right]
        exact (specializes_iff_mem_closure.mpr h).mem_open hu hzu
      rwa [Equiv.swap_apply_of_ne_of_ne hwx hwy]
    have hn : z ∉ closure ({x} : Set X) ∪ closure {y} :=
      fun hz' ↦ h (hz'.elim id he.mpr)
    refine Filter.mem_of_superset ((hu.sdiff (isClosed_closure.union isClosed_closure)).mem_nhds
      ⟨hzu, hn⟩) fun w hw ↦ ?_
    have hne : w ≠ x := fun h' ↦ hw.2 (.inl (subset_closure h'))
    have hne' : w ≠ y := fun h' ↦ hw.2 (.inr (subset_closure h'))
    rw [mem_preimage, Equiv.swap_apply_of_ne_of_ne hne hne']
    exact hw.1
  exact ⟨⟨Equiv.swap x y, hc, by simpa using hc⟩, Equiv.swap_apply_left _ _,
    fun _ hzx hzy ↦ Equiv.swap_apply_of_ne_of_ne hzx hzy⟩

private theorem countable_fibre_abelian [AbelianHomeomorphismGroup X] (s : Set X) :
    (fibre s).Countable := by
  rcases (fibre s).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact countable_empty
  have hs : (fibre s \ {x}).Subsingleton := by
    rintro y ⟨hy, hyx⟩ z ⟨hz, hzx⟩
    by_contra hne
    obtain ⟨f, hf, hf'⟩ := swap hx hy
    obtain ⟨g, hg, hg'⟩ := swap hx hz
    have h : g (f x) = f (g x) :=
      congrArg (fun e : X ≃ₜ X ↦ e x) (AbelianHomeomorphismGroup.out f g)
    rw [hf, hg, hg' y hyx hne, hf' z hzx (Ne.symm hne)] at h
    exact hne h
  exact (hs.finite.insert x).countable.mono fun y hy ↦
    or_iff_not_imp_left.mpr fun h ↦ ⟨hy, h⟩

private theorem countable_fibre [CountableHomeomorphismGroup X] (s : Set X) :
    (fibre s).Countable := by
  rcases (fibre s).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact countable_empty
  have := CountableHomeomorphismGroup.out (X := X)
  refine (countable_range fun f : X ≃ₜ X ↦ f x).mono ?_
  intro y hy
  obtain ⟨f, hf, _⟩ := swap hx hy
  exact ⟨f, hf⟩

variable [LocallyConnectedSpace X] [HasCountableDispersionSet X]

private theorem density_bound (hf : ∀ s : Set X, (fibre s).Countable) : density X ≤ 𝔠 := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  let A (s : 𝒫 D) := fibre s.val
  refine (density_le_iff aleph0_le_continuum).mpr ⟨D ∪ ⋃ s, A s, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    rintro U ho ⟨x, hx⟩
    by_contra hn
    have hUD : U ⊆ Dᶜ := fun y hy hyD ↦ hn ⟨y, hy, Or.inl hyD⟩
    have hi := DispersionOpenCovers.isolated hd ho hx (fun ⟨_, hy, hyD⟩ ↦ hUD hy hyD)
    exact hn ⟨x, hx, Or.inr (mem_iUnion.mpr
      ⟨⟨_, DispersionOpenCovers.punctured_subset hd (hUD hx)⟩, hi, rfl⟩)⟩
  · have hD := le_aleph0_iff_set_countable.mpr hc
    have hp : #(𝒫 D) ≤ 𝔠 := by
      rw [mk_powerset, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero hD
    refine (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      (hD.trans aleph0_le_continuum) ((mk_iUnion_le A).trans ?_))
    exact mul_le_of_le aleph0_le_continuum hp (ciSup_le' fun s ↦
      (le_aleph0_iff_set_countable.mpr (hf s.val)).trans aleph0_le_continuum)

/-- Commuting homeomorphisms allow at most two isolated points per punctured closure. -/
theorem density_of_abelian [AbelianHomeomorphismGroup X] : density X ≤ 𝔠 :=
  density_bound countable_fibre_abelian

/-- With countably many homeomorphisms each family of interchangeable points is countable. -/
theorem density_of_countable [CountableHomeomorphismGroup X] : density X ≤ 𝔠 :=
  density_bound countable_fibre

end TopologyByExample.DispersionIsolatedCardinal
