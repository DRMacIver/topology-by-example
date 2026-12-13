/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Theorems.LocalProperties

/-!
# A closed copy of Baire space in Pol's space

Prepending omega to each sequence makes membership in every extra subbasic open set
independent of the sequence. A coordinatewise retraction then gives a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Pol

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance : TopologicalSpace Level := ⊥
local instance : DiscreteTopology Level := ⟨rfl⟩

/-- The first infinite ordinal in the coordinate set. -/
def bound : Level := Ordinal.ToType.mk ⟨Ordinal.omega0, Ordinal.omega0_lt_omega_one⟩

/-- The finite ordinal attached to a natural number. -/
def digit (n : ℕ) : Level :=
  Ordinal.ToType.mk ⟨n, (Ordinal.natCast_lt_omega0 n).trans Ordinal.omega0_lt_omega_one⟩

private theorem digit_lt (n : ℕ) : digit n < bound :=
  Ordinal.ToType.mk.strictMono (Subtype.mk_lt_mk.mpr (Ordinal.natCast_lt_omega0 n))

private theorem digit_injective : Injective digit := by
  intro m n h
  have he : (m : Ordinal.{0}) = n :=
    congrArg Subtype.val (Ordinal.ToType.mk.injective h)
  exact Nat.cast_injective he

/-- Place the first infinite ordinal before a sequence of finite ordinals. -/
def baire (f : ℕ → ℕ) : Space :=
  ⟨fun n ↦ Nat.casesOn n bound (fun k ↦ digit (f k))⟩

private theorem continuous_baire : Continuous baire := by
  refine continuous_inf_rng.mpr ⟨continuous_induced_rng.mpr ?_, continuous_generateFrom_iff.mpr ?_⟩
  · apply continuous_pi
    rintro (_ | n)
    · exact continuous_const
    · change Continuous (fun f : ℕ → ℕ ↦ digit (f n))
      exact (continuous_of_discreteTopology (f := digit)).comp
        (show Continuous (fun f : ℕ → ℕ ↦ f n) from continuous_apply n)
  · rintro _ ⟨a, rfl⟩
    by_cases h : bound < a
    · have he : baire ⁻¹' initial a = univ := by
        apply eq_univ_of_forall
        intro f
        rintro (_ | n)
        · exact h
        · exact (digit_lt (f n)).trans h
      rw [he]
      exact isOpen_univ
    · have he : baire ⁻¹' initial a = ∅ := eq_empty_of_forall_notMem fun _ hf ↦ h (hf 0)
      rw [he]
      exact isOpen_empty

/-- The copy of Baire space with initial coordinate omega is closed. -/
theorem isClosedEmbedding_baire : IsClosedEmbedding baire := by
  have : SubmetrizableSpace Space := submetrizable
  let r : Space → ℕ → ℕ := fun x n ↦ invFun digit (x.coord (n + 1))
  have hr : Continuous r := by
    have hc : Continuous Space.coord :=
      continuous_inf_dom_left (t₂ := generateFrom (Set.range initial))
        (continuous_induced_dom (f := Space.coord) (t := inferInstance))
    apply continuous_pi
    intro n
    exact (continuous_of_discreteTopology (f := invFun digit)).comp
      ((continuous_apply (n + 1)).comp hc)
  have hi : LeftInverse r baire :=
    fun f ↦ funext fun n ↦ leftInverse_invFun digit_injective (f n)
  exact hi.isClosedEmbedding hr continuous_baire

/-- A closed subspace would inherit weak local compactness. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space :=
  fun _ ↦ BaireSpace.not_weaklyLocallyCompactSpace
    isClosedEmbedding_baire.weaklyLocallyCompactSpace

/-- Baire space cannot be a subspace of a scattered space. -/
theorem not_scatteredSpace : ¬ ScatteredSpace Space := by
  intro h
  have hs := scatteredSpace_of_continuous_of_finite_preimage continuous_baire
    fun y ↦ (finite_singleton y).preimage isClosedEmbedding_baire.injective.injOn
  exact not_subsingleton ℕ (scatteredSpace_pi_nat_iff.mp hs)

/-- Local countability would make the Lindelöf copy of Baire space countable. -/
theorem not_locallyCountableSpace : ¬ LocallyCountableSpace Space := by
  intro h
  have := LocallyCountableSpace.of_embedding isClosedEmbedding_baire.isEmbedding
  have hle := Cardinal.mk_le_aleph0_iff.mpr (LocallyCountableSpace.countable (X := ℕ → ℕ))
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
    Cardinal.aleph0_power_aleph0] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end
end TopologyByExample.Pol
