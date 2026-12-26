/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LastPositions.Stages
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.SigmaCompactSubmetrizable

/-!
# A Cantor subspace meeting every diagonal

Under CH arrange the tests and the diagonals in type ω₁. Each stage extends
the union of all preceding stages. Its designated requirements are then
preserved at later stages and in the final space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal

namespace TopologyByExample.LastPositions

private theorem enumerate_matrices (hCH : continuum.{0} = aleph 1) :
    ∃ M : OmegaOne → Matrix, Function.Surjective M := by
  let V := {A : Set C // Admissible A}
  let e (v : V) : {U : Set C // IsOpen U} := ⟨v.valᶜ, v.property.1.isOpen_compl⟩
  have he : Function.Injective e :=
    fun _ _ h ↦ Subtype.ext (compl_injective (congrArg Subtype.val h))
  have : CountableNetwork C :=
    CountableNetwork.of_continuous_injective continuous_id Function.injective_id
  have hv : #V ≤ 𝔠 := (mk_le_of_injective he).trans CountableNetwork.mk_isOpen_le_continuum
  have hd : #Matrix ≤ #OmegaOne := by
    simp only [Matrix, mk_arrow, lift_id, mk_nat, OrdinalCardinalities.omegaOne, ← hCH]
    exact (power_le_power_right ((power_le_power_right hv).trans_eq
      continuum_power_aleph0)).trans_eq continuum_power_aleph0
  have : Nonempty Matrix := ⟨fun _ _ ↦ ⟨univ, isClosed_univ, fun _ _ _ ↦ univ_mem⟩⟩
  obtain ⟨f⟩ := hd
  exact ⟨_, Function.invFun_surjective f.injective⟩

private theorem build (M : OmegaOne → Matrix) (g : OmegaOne → ℕ → ℕ) :
    ∃ S : OmegaOne → Stage, Monotone S ∧ ∀ a, Sound (S a) ∧ Meets (S a) (M a) (g a) := by
  let S : OmegaOne → Stage := wellFounded_lt.fix fun a old ↦
    (extend_stage (collect fun i : Iio a ↦ old i.val i.property) (M a) (g a)).choose
  let U (a : OmegaOne) := collect fun i : Iio a ↦ S i.val
  have step (a : OmegaOne) :
      U a ≤ S a ∧ (Sound (U a) → Sound (S a) ∧ Meets (S a) (M a) (g a)) := by
    have he : S a = (extend_stage (U a) (M a) (g a)).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (extend_stage _ _ _).choose_spec
  have hm : Monotone S := by
    intro a b hab
    rcases hab.eq_or_lt with h | h
    · exact h ▸ le_rfl
    exact (le_collect (fun i : Iio b ↦ S i.val) ⟨a, h⟩).trans (step b).1
  refine ⟨S, hm, ?_⟩
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (step a).2 (sound_collect (S := fun i : Iio a ↦ S i.val)
      (fun _ _ h ↦ hm h) (fun i ↦ (ih i.val i.property).1))

/-- Under CH there is a subspace of Cantor space containing the core, meeting
every diagonal of labels infinitely often at some point and admitting pointwise
eventual selections for every matrix whose rows eventually contain each point. -/
public theorem exists_space (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set C, D ⊆ X ∧
      (∀ g : ℕ → ℕ, ∃ x ∈ X, ∀ n, ∃ j ≥ n, x ∈ label (Nat.pair j (g j))) ∧
      ∀ M : Matrix, (∀ n x, x ∈ X → ∀ᶠ m in atTop, x ∈ (M n m).val) →
        ∃ k, ∀ x ∈ X, ∀ᶠ n in atTop, x ∈ selected M k n := by
  obtain ⟨M, hM⟩ := enumerate_matrices hCH
  have hc : #OmegaOne = #(ℕ → ℕ) := by
    simp only [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0, OrdinalCardinalities.omegaOne, hCH]
  obtain ⟨g⟩ := Cardinal.eq.mp hc
  obtain ⟨S, hm, hs⟩ := build M g
  refine ⟨(collect S).2, subset_union_left, ?_, ?_⟩
  · intro k
    obtain ⟨a, rfl⟩ := g.surjective k
    obtain ⟨x, hx, hh⟩ := (hs a).2.1
    exact ⟨x, (le_collect S a).2 hx, hh⟩
  intro T ht
  obtain ⟨a, rfl⟩ := hM T
  obtain ⟨k, hk⟩ := (hs a).2.2 fun n x hx ↦ ht n x ((le_collect S a).2 hx)
  exact ⟨k, fun x hx ↦ eligible_collect hm (fun i ↦ (hs i).1)
    x hx _ ((le_collect S a).1 hk)⟩

end TopologyByExample.LastPositions
