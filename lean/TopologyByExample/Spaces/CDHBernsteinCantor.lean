/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinDefs
public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Logic.Equiv.Nat

/-!
# Continuum many disjoint Cantor sets

Fixing half the coordinates in a Cantor set gives continuum many
pairwise disjoint Cantor subsets. A Bernstein color must meet each one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

/-- A binary sequence. -/
abbrev Bits := ℕ → Bool

theorem card_bits : #Bits = 𝔠 := by
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

/-- Interleave two binary sequences. -/
noncomputable def interleave : Bits × Bits ≃ₜ Bits :=
  (Homeomorph.sumPiEquivProdPi ℕ ℕ (fun _ ↦ Bool)).symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Equiv.natSumNatEquivNat)

variable {V : Type} [TopologicalSpace V] [PolishSpace V]

/-- An uncountable closed set contains a copy of the product of two
Cantor spaces. -/
theorem two_cantor {F : Set V} (hc : IsClosed F) (hu : ¬F.Countable) :
    ∃ f : Bits × Bits → V, range f ⊆ F ∧ Continuous f ∧ Injective f := by
  obtain ⟨f, hr, hf, hi⟩ := hc.exists_nat_bool_injection_of_not_countable hu
  exact ⟨f ∘ interleave, (range_comp_subset_range _ _).trans hr,
    hf.comp interleave.continuous, hi.comp interleave.injective⟩

/-- Every Bernstein color meets each uncountable closed set
in continuum many points. -/
theorem Bernstein.trace {X F : Set V} (hX : Bernstein X) (hc : IsClosed F) (hu : ¬F.Countable) :
    #(F ∩ X : Set V) = 𝔠 := by
  obtain ⟨f, hr, hf, hi⟩ := two_cantor hc hu
  let g (u v : Bits) := f (u, v)
  have hg (u : Bits) : ∃ v, g u v ∈ X := by
    have hj : Injective (g u) := fun _ _ h ↦ congrArg Prod.snd (hi h)
    have hcl : IsClosed (range (g u)) :=
      (isCompact_range (hf.comp (continuous_const.prodMk continuous_id))).isClosed
    have hunc : ¬(range (g u)).Countable := by
      rw [← le_aleph0_iff_set_countable, mk_range_eq _ hj, card_bits]
      exact aleph0_lt_continuum.not_ge
    obtain ⟨_, ⟨v, rfl⟩, hv⟩ := (hX _ hcl hunc).1
    exact ⟨v, hv⟩
  choose v hv using hg
  let e (u : Bits) : ↥(F ∩ X : Set V) := ⟨g u (v u), hr (mem_range_self _), hv u⟩
  have he : Injective e := fun _ _ h ↦ congrArg Prod.fst (hi (congrArg Subtype.val h))
  exact cardinal_mk_le_continuum_of_secondCountable_t0.antisymm
    (card_bits.symm.le.trans (mk_le_of_injective he))

end TopologyByExample.CDHBernstein
