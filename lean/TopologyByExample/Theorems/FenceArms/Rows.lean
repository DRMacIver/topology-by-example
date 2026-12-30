/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Spectrum
public import TopologyByExample.Theorems.FenceArms.Fortissimo
public import TopologyByExample.Theorems.DenseSets

/-!
# Profiles of the fence spaces for infinite sets of arms

For infinitely many arms the isolated points are dense and the space is not submaximal.
The examples use one fixed free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

open Cardinal

instance [Nonempty I] : Nontrivial X := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact ⟨pt (i, 0), p, Option.some_ne_none _⟩

/-- The odd vertices are isolated. -/
theorem isolated (a : A) (ha : a.2 % 2 ≠ 0) : IsOpen ({pt a} : Set X) := by
  have he : star (𝒰 := 𝒰) a = {pt a} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr (own a))
    rintro _ ⟨b, rfl | h, rfl⟩
    · rfl
    exact (ha h.1).elim
  rw [← he]
  exact starOpen _

/-- The arm points with odd index. -/
def odd : Set X := pt '' {a | a.2 % 2 ≠ 0}

/-- An open set that reaches an arm always reaches an odd vertex. -/
theorem dense_odd [Nonempty I] (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) : Dense (odd : Set X) := by
  refine fun x ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_
  have he : ∃ a, pt a ∈ V := by
    cases x with
    | none =>
      obtain ⟨i⟩ := ‹Nonempty I›
      obtain ⟨n, -, hn⟩ := escape h𝒰 (((op _).mp hv).2 hx) i 0
      exact ⟨(i, n), not_not.mp hn⟩
    | some a => exact ⟨a, hx⟩
  obtain ⟨⟨i, n⟩, hn⟩ := he
  by_cases h : n % 2 = 0
  · have hr : R (i, n) (i, n + 1) := .inr ⟨h, rfl, by dsimp; omega, by simp⟩
    exact ⟨pt (i, n + 1), ((op _).mp hv).1 _ _ hn hr, _, by simp; omega, rfl⟩
  exact ⟨pt (i, n), hn, _, h, rfl⟩

theorem dense_isolated [Nonempty I] (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) :
    DenseIsolatedPoints X := by
  refine (dense_odd h𝒰).mono ?_
  rintro _ ⟨a, ha, rfl⟩
  exact isolated a ha

/-- A dense set containing the tip can miss all even nodes. -/
theorem not_submaximal [Nonempty I] (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) :
    ¬SubmaximalSpace X := by
  intro h
  have ho : IsOpen (insert p odd) := h _ ((dense_odd h𝒰).mono (subset_insert _ _))
  obtain ⟨C, hc, hf⟩ := ((op _).mp ho).2 (mem_insert _ _)
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨k, hk⟩ := ((hf 1).image Prod.snd).bddAbove
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem
    (inter_mem (hc i) (h𝒰 (finite_Iic (k + 1)).compl_mem_cofinite))
  have hn'' : k + 1 < n := lt_of_not_ge hn'
  let m := n - n % 2
  have hm : (i, m) ∈ M (insert p odd) := by
    rintro (he | ⟨a, ha, he⟩)
    · exact Option.some_ne_none _ he
    have he' : a = (i, m) := Option.some.inj he
    subst a
    exact ha (show m % 2 = 0 by unfold m; omega)
  have he : (i, m) ∈ N 1 C :=
    ⟨(i, n), hn, rfl, by dsimp [m]; omega, by dsimp [m]; omega⟩
  have hle : m ≤ k := hk ⟨(i, m), ⟨hm, he⟩, rfl⟩
  unfold m at hle
  omega

/-- Use a fixed free ultrafilter for the catalogue members. -/
abbrev Example (J : Type) := Space J (hyperfilter ℕ)

theorem example_size {J : Type} [Infinite J] {κ : Cardinal.{0}} (h : #J = κ) :
    #(Example J) = κ := cardinality.trans h

theorem set_real_size : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]

theorem set_real_uncountable : Uncountable (Set ℝ) := by
  rw [← aleph0_lt_mk_iff, set_real_size]
  exact aleph0_lt_continuum.trans (cantor 𝔠)

end

end TopologyByExample.FenceArms
