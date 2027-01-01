/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeight
public import TopologyByExample.Theorems.SparseTwin046
import TopologyByExample.Cardinals.TinyBundle006
import TopologyByExample.Theorems.TinyBundle023

/-!
# Probe weights of Fortissimo spaces and the Stone–Čech compactification of ℕ

Every compact subset of a Fortissimo space is finite. In βℕ every infinite
compact subspace contains a copy of βℕ, so even one infinite image requires a
compact Hausdorff probe of weight at least the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals Cardinals.Standard

/-- Every compact Hausdorff probe into a Fortissimo space has finite image. -/
theorem not_hasProbe_fortissimo (A : Type*) : ¬ HasProbe (Fortissimo A) :=
  not_hasProbe_of_anticompact

/-- The weight of βℕ is the continuum. Its tightness gives the lower bound. -/
theorem weight_betaNat : weight (Ultrafilter ℕ) = 𝔠 := by
  refine le_antisymm ?_ ?_
  · simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ
  · have ht : 𝔠 ≤ tightness (Ultrafilter ℕ) := by
      simpa only [mk_nat, two_power_aleph0] using power_le_tightness_ultrafilter ℕ
    exact ht.trans ((tightness_le_character _).trans (character_le_weight _))

/-- The identity on βℕ has infinite image. -/
theorem hasProbe_betaNat : HasProbe (Ultrafilter ℕ) := by
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  exact ⟨_, hasProbeAtMost_weight _⟩

/-- The least weight of a compact Hausdorff probe with infinite image in βℕ
is the continuum. -/
theorem leastWeight_betaNat : leastWeight hasProbe_betaNat = 𝔠 := by
  obtain ⟨A, hc, hi, hw⟩ := (isLeast_compact_weights hasProbe_betaNat).1
  obtain ⟨g, hg⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hi hc.isClosed
  rw [← hw, ← weight_betaNat]
  exact le_antisymm (weight_subtype_le A) (weight_le_of_embedding hg.isEmbedding)

/-- The continuum is the precise threshold for βℕ. -/
theorem hasProbeAtMost_betaNat_iff {κ : Cardinal.{0}} :
    HasProbeAtMost (Ultrafilter ℕ) κ ↔ 𝔠 ≤ κ := by
  rw [hasProbeAtMost_iff hasProbe_betaNat, leastWeight_betaNat]

/-- For the indiscrete pair, every image is finite, but a probe need not be
locally constant. Send the sequence and its limit to different points. -/
theorem indiscrete_pair :
    ¬ HasProbe (WithTopology Bool ⊤) ∧
      ∃ f : C(OnePoint ℕ, WithTopology Bool ⊤), ¬ IsLocallyConstant f := by
  let e := WithTopology.equiv Bool ⊤
  have : Finite (WithTopology Bool ⊤) := Finite.of_injective _ e.injective
  let g (z : OnePoint ℕ) := OnePoint.elim z (e.symm true) (fun _ ↦ e.symm false)
  refine ⟨not_hasProbe_of_anticompact, ⟨g, continuous_of_indiscreteTopology⟩, ?_⟩
  intro h
  have ht := (OnePoint.continuous_iff_from_nat id).mp continuous_id
  obtain ⟨n, hn⟩ := (ht.eventually (h.eventually_eq OnePoint.infty)).exists
  exact Bool.false_ne_true (e.symm.injective hn)

universe u

variable {X : Type u} [TopologicalSpace X]

/-- To detect an infinite image it suffices to test the Stone–Čech compactification
of the naturals, lifting the naturals into the universe of the space. Extend a
sequence in the original source before mapping to the possibly non-Hausdorff target. -/
theorem hasProbe_iff_betaNat :
    HasProbe X ↔ ∃ f : C(Ultrafilter (ULift.{u} ℕ), X), (Set.range f).Infinite := by
  constructor
  · rintro ⟨κ, K, _, _, _, _, f, hi⟩
    have := hi.to_subtype
    let g := Infinite.natEmbedding (Set.range f)
    choose a ha using fun n ↦ (g n).property
    let b (n : ULift.{u} ℕ) := a n.down
    refine ⟨⟨f ∘ Ultrafilter.extend b, f.continuous.comp (continuous_ultrafilter_extend b)⟩,
      Set.infinite_of_injective_forall_mem (Subtype.val_injective.comp g.injective) ?_⟩
    intro n
    exact ⟨pure (ULift.up n), (congrArg f (ultrafilter_extend_pure b (ULift.up n))).trans (ha n)⟩
  · intro hf
    exact ⟨_, Ultrafilter (ULift.{u} ℕ), inferInstance, inferInstance, inferInstance, le_rfl, hf⟩

/-- The continuum bounds every least probe weight, and βℕ attains this bound. -/
theorem leastWeight_le_continuum (h : HasProbe X) : leastWeight h ≤ 𝔠 := by
  refine (hasProbeAtMost_iff h).mp ⟨Ultrafilter (ULift.{u} ℕ), inferInstance, inferInstance,
    inferInstance, ?_, hasProbe_iff_betaNat.mp h⟩
  simpa only [mk_uLift, mk_nat, lift_aleph0, two_power_aleph0] using
    weight_ultrafilter_le (ULift.{u} ℕ)

end TopologyByExample.CondensedTopology.Weight
