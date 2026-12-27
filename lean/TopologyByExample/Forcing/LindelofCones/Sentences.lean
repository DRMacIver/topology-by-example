/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Definability.PureNotions
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Lindelöf cones, slaloms and ladder uniformisation in models of set theory

We state the principle of Lindelöf cones and the principle of ladder uniformisation for a transitive
model of ZFC. The first is stated in the form of a family of countable subsets of `ω₁`. Together
with the slalom property, they are expressed by closed sentences of the language of set theory.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The principle of Lindelöf cones in a transitive model. There is a closed set `Y` of countable
subsets of `ω₁` such that each ordinal below `ω₁` is in a member of `Y`, different ordinals are in
different members, and each set `U` of pairs `(s, t)` of finite sets has a countable subset `V` such
that each member of `Y` which contains `s` and is disjoint from `t` for a pair in `U` has the same
property for a pair in `V`. -/
@[expose] def LindelofConesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ Y ∈ M, (∀ y ∈ Y, y ⊆ aleph1In M ∧ IsCountableIn M y) ∧
    (∀ z ∈ M, z ⊆ aleph1In M →
      (∀ s ∈ M, FinitePartIn M (aleph1In M) s → ∃ y ∈ Y, ∀ b ∈ s, b ∈ y ↔ b ∈ z) → z ∈ Y) ∧
    (∀ b ∈ aleph1In M, ∃ y ∈ Y, b ∈ y) ∧
    (∀ b ∈ aleph1In M, ∀ c ∈ aleph1In M, b ≠ c → ∃ y ∈ Y, ¬(b ∈ y ↔ c ∈ y)) ∧
    ∀ U ∈ M, (∀ x ∈ U, ∃ s ∈ M, ∃ t ∈ M, x = ZFSet.pair s t ∧ FinitePartIn M (aleph1In M) s ∧
      FinitePartIn M (aleph1In M) t) →
      ∃ V ∈ M, V ⊆ U ∧ IsCountableIn M V ∧ ∀ y ∈ Y, ∀ s ∈ M, ∀ t ∈ M, ZFSet.pair s t ∈ U →
        s ⊆ y → (∀ b ∈ t, b ∉ y) →
          ∃ s' ∈ M, ∃ t' ∈ M, ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y

/-- Ladder uniformisation in a transitive model. There are a stationary set `E` of countable limit
ordinals and a ladder `h d` for each `d` in `E`, such that for all functions `F d` on `ω` there is
one function `u` on `ω₁` which agrees with `F d` along almost all of the ladder of `d`, for each `d`
in `E`. -/
@[expose] def LadderUniformisationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ E ∈ M, ∃ h ∈ M, IsStationaryIn M E ∧ (∀ d ∈ E, IsLadder d (apply h d)) ∧
    ∀ F ∈ M, (∀ d ∈ E, ZFSet.IsFunc ZFSet.omega ZFSet.omega (apply F d)) →
      ∃ u ∈ M, ZFSet.IsFunc (aleph1In M) ZFSet.omega u ∧
        ∀ d ∈ E, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
          apply u (apply (apply h d) n) = apply (apply F d) n

/-- That the section of a set of pairs at `n` has at most `n + 1` elements is uniformly
definable. -/
private theorem uniform_section : TreePoset.Uniform.{u} fun K _ ρ ↦ HasInjectionIn K
    (ZFSet.sep (fun x ↦ ZFSet.pair (ρ 0) x ∈ ρ 1) ZFSet.omega) (insert (ρ 0) (ρ 0)) := by
  have h : TreePoset.Uniform.{u} fun K _ ρ ↦ ∃ s ∈ K, (∀ x ∈ K, x ∈ s ↔ x ∈ ZFSet.omega ∧
      ZFSet.pair (ρ 0) x ∈ ρ 1) ∧ HasInjectionIn K s (insert (ρ 0) (ρ 0)) := by uform_auto
  refine h.of_iff fun K _ ρ hρ ↦ ⟨fun ⟨s, hs, h, hi⟩ ↦ ?_, fun h ↦ ?_⟩
  · have e : ZFSet.sep (fun x ↦ ZFSet.pair (ρ 0) x ∈ ρ 1) ZFSet.omega = s := by
      ext x
      rw [ZFSet.mem_sep]
      exact ⟨fun hx ↦ (h x (trans omega_mem hx.1)).mpr hx, fun hx ↦ (h x (trans hs hx)).mp hx⟩
    rwa [e]
  · have h0 := hρ 0
    have h1 := hρ 1
    exact ⟨_, sep_mem_of_definable (by zfdef) omega_mem, fun _ _ ↦ ZFSet.mem_sep, h⟩

/-- A closed sentence expresses the slalom property in each transitive model. -/
theorem SlalomPropertyIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ SlalomPropertyIn M :=
  HasSentence.of_uniform (by unfold SlalomPropertyIn; uform_auto [uniform_section])

/-- A closed sentence expresses the principle of Lindelöf cones in each transitive model. -/
theorem LindelofConesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ LindelofConesIn M :=
  HasSentence.of_uniform (by unfold LindelofConesIn; uform_auto)

/-- A closed sentence expresses ladder uniformisation in each transitive model. -/
theorem LadderUniformisationIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ LadderUniformisationIn M :=
  HasSentence.of_uniform (by unfold LadderUniformisationIn IsLadder; uform_auto)

end TopologyByExample.Forcing
