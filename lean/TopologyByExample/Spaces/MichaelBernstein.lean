/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelCardinalities
public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Spaces.MichaelImages
public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# A Bernstein partition of integer sequence space

The uncountable closed sets admit an enumeration in continuum many
steps. At each step select two fresh points of the current closed set.
The first choices form the isolated part of the modification, while all
other points retain their old neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open Cardinal BernsteinRecursion

noncomputable section

/-- The family of all uncountable closed sets used in the construction. -/
abbrev LargeClosed := {K : Set (ℕ → ℤ) // IsClosed K ∧ ¬K.Countable}

/-- Every nonempty open subset of integer sequence space is uncountable. -/
theorem uncountable_open {U : Set (ℕ → ℤ)} (hu : IsOpen U) (hne : U.Nonempty) :
    ¬U.Countable :=
  fun h ↦ not_isMeagre_of_isOpen hu hne (LuzinCH.isMeagre_of_countable h)

/-- Each uncountable closed set admits a copy of the Cantor space. -/
theorem size_closed (K : LargeClosed) : #K.val = 𝔠 := by
  obtain ⟨f, hs, _, hf⟩ := K.property.1.exists_nat_bool_injection_of_not_countable K.property.2
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  calc
    𝔠 = #(ℕ → Bool) := by rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
    _ = #(range f) := (mk_range_eq f hf).symm
    _ ≤ #K.val := mk_le_mk_of_subset hs

/-- A countable base allows an enumeration by the continuum. -/
theorem enumerate_closed : ∃ f : Index → LargeClosed, Surjective f := by
  let e : LargeClosed → LuzinGeneric.OpenSequences (ℕ → ℤ) :=
    fun K _ _ ↦ ⟨K.valᶜ, K.property.1.isOpen_compl⟩
  have he : Injective e := by
    intro K H h
    exact Subtype.ext (compl_injective
      (congrArg (fun z : Opens _ ↦ (z : Set (ℕ → ℤ))) (congrFun (congrFun h 0) 0)))
  have hl : #LargeClosed ≤ #Index := by
    rw [cardinal_index]
    exact (mk_le_of_injective he).trans LuzinGeneric.cardinal_openSequences
  have : Nonempty LargeClosed :=
    ⟨univ, isClosed_univ, uncountable_open isOpen_univ univ_nonempty⟩
  obtain ⟨i⟩ := hl
  exact ⟨invFun i, (leftInverse_invFun i.injective).surjective⟩

/-- The closed set visited at one stage of the recursion. -/
def step (a : Index) : Set (ℕ → ℤ) := (enumerate_closed.choose a).val

/-- The size of the set at each stage. -/
theorem size_step (a : Index) : #(step a) = 𝔠 :=
  size_closed (enumerate_closed.choose a)

/-- The first point selected at each stage belongs to the isolated part. -/
def bernL : Set (ℕ → ℤ) := range fun a ↦ (pairs step size_step a).1

/-- All remaining sequences retain their ordinary neighbourhoods. -/
def bernD : Set (ℕ → ℤ) := bernLᶜ

/-- Both parts meet each uncountable closed set. -/
theorem bern_meets {K : Set (ℕ → ℤ)} (hk : IsClosed K) (hu : ¬K.Countable) :
    (K ∩ bernL).Nonempty ∧ (K ∩ bernD).Nonempty := by
  obtain ⟨a, ha⟩ := enumerate_closed.choose_spec ⟨K, hk, hu⟩
  have he : step a = K := congrArg Subtype.val ha
  obtain ⟨h₁, h₂, _⟩ := pairs_spec step size_step a
  rw [he] at h₁ h₂
  exact ⟨⟨_, h₁, mem_range_self _⟩,
    ⟨_, h₂, fun hx ↦ disjoint_left.mp (disjoint_ranges step size_step) hx (mem_range_self _)⟩⟩

/-- The two sets are both dense. -/
theorem bern_dense : Dense bernD ∧ Dense (bernL \ bernD) := by
  have h : ∀ U : Set (ℕ → ℤ), IsOpen U → U.Nonempty →
      (U ∩ bernL).Nonempty ∧ (U ∩ bernD).Nonempty := by
    rintro U hu ⟨x, hx⟩
    obtain ⟨V, hv, hxv, hs⟩ := exists_isClopen_mem_of_isOpen hu hx
    obtain ⟨⟨p, hp, hp'⟩, q, hq, hq'⟩ := bern_meets hv.1 (uncountable_open hv.2 ⟨x, hxv⟩)
    exact ⟨⟨_, hs hp, hp'⟩, ⟨_, hs hq, hq'⟩⟩
  have he : bernL \ bernD = bernL := by simp [bernD]
  rw [he]
  exact ⟨fun p ↦ mem_closure_iff.mpr fun U hu hp ↦ (h U hu ⟨p, hp⟩).2,
    fun p ↦ mem_closure_iff.mpr fun U hu hp ↦ (h U hu ⟨p, hp⟩).1⟩

/-- The first coordinates give continuum many isolated points. -/
theorem bern_large : Large bernD bernL := by
  have he : bernL \ bernD = bernL := by simp [bernD]
  rw [Large, he, bernL, mk_range_eq _ (first_injective step size_step),
    cardinal_index]

/-- Ordinary open neighbourhoods of the retained subset have countable complement. -/
theorem bern_concentrated : Concentrated bernD bernL := by
  intro V hv hs
  by_contra hu
  obtain ⟨x, hx, hd⟩ := (bern_meets hv.isClosed_compl
    (fun hc ↦ hu (hc.mono (fun _ h ↦ h.2)))).2
  exact hx (hs hd)

/-- Forgetting the new isolated points recovers the full integer sequence space. -/
theorem bern_covers : CoversPower bernD bernL := by
  refine ⟨id, continuous_id, fun x _ ↦ ⟨x, ?_, rfl⟩⟩
  exact or_iff_not_imp_right.mpr id

end

end TopologyByExample.MichaelModification
