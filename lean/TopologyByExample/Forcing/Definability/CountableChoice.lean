/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable choice in a model

An internal relation total on a countable index set has a selector in the
model. The restriction to internal relations matters even when the universe
of the model is itself countable. The sets of possible values can be arbitrary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Choice on a specified pair of sets. A relation is presented by its graph.
Unrelated pairs outside the stated domain and target do not affect the property. -/
def ChoiceOn (M : Set ZFSet.{u}) (I X : ZFSet.{u}) : Prop :=
  ∀ R ∈ M, (∀ i ∈ I, ∃ x ∈ X, ZFSet.pair i x ∈ R) →
    ∃ f ∈ M, ZFSet.IsFunc I X f ∧ ∀ i ∈ I, ZFSet.pair i (apply f i) ∈ R

/-- Countable choice, stated for set-sized relations with countable domain.
One may take the target to be the union of the family of nonempty sets. -/
def CountableChoiceIn (M : Set ZFSet.{u}) : Prop :=
  ∀ I ∈ M, IsCountableIn M I → ∀ X ∈ M, ChoiceOn M I X

variable {M : Set ZFSet.{u}}

/-- A well-order of the target suffices for any domain. -/
theorem WellOrderableIn.choiceOn [TransitiveZF M] {I X : ZFSet.{u}}
    (h : WellOrderableIn M X) (hi : I ∈ M) (hx : X ∈ M) : ChoiceOn M I X :=
  fun R hr ↦ h.select (P := fun i x ↦ ZFSet.pair i x ∈ R) hi hx
    (Delta0Pred.pair_mem_const trans nonempty hr 0 1).toDefinable

theorem TransitiveModel.countableChoice [TransitiveModel M] : CountableChoiceIn M :=
  fun _ hi _ _ hx ↦ (wellOrderableIn hx).choiceOn hi hx

/-- Make the stronger hypothesis usable by results proved with countable choice. -/
instance TransitiveModel.withCountableChoice [TransitiveModel M] :
    ModelOf CountableChoiceIn M where
  holds := TransitiveModel.countableChoice

/-- Definable predicates may be used without constructing a separate graph. -/
theorem ChoiceOn.select [TransitiveZF M] {I X : ZFSet.{u}} (hc : ChoiceOn M I X)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ M) (hx : X ∈ M)
    (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ x ∈ X, P i x) :
    ∃ f ∈ M, ZFSet.IsFunc I X f ∧ ∀ i ∈ I, P i (apply f i) := by
  obtain ⟨f, hf, hfx, hs⟩ := hc _ (pairSep_mem hp hi hx) fun i hii ↦ by
    obtain ⟨x, hxx, hix⟩ := h i hii
    exact ⟨x, hxx, pair_mem_pairSep.mpr ⟨hii, hxx, hix⟩⟩
  exact ⟨f, hf, hfx, fun i hii ↦ (pair_mem_pairSep.mp (hs i hii)).2.2⟩

/-- Countable choice applies to a definable predicate with parameters in the model. -/
theorem CountableChoiceIn.select [TransitiveZF M] (hc : CountableChoiceIn M)
    {I X : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ M) (hI : IsCountableIn M I) (hx : X ∈ M)
    (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ x ∈ X, P i x) :
    ∃ f ∈ M, ZFSet.IsFunc I X f ∧ ∀ i ∈ I, P i (apply f i) :=
  (hc I hi hI X hx).select hi hx hp h

/-- Restrict both the index set and the set of candidate values along injections. -/
theorem ChoiceOn.pullback [TransitiveZF M] {I J X Y : ZFSet.{u}} (h : ChoiceOn M J Y)
    (hi : I ∈ M) (hj : J ∈ M) (hx : X ∈ M) (hy : Y ∈ M)
    (hc : HasInjectionIn M I J) (hs : HasInjectionIn M X Y) : ChoiceOn M I X := by
  intro R hr ht
  let P (i x : ZFSet.{u}) := ZFSet.pair i x ∈ R
  have hp : Definable2 M P := by unfold P; zfdef
  obtain ⟨d, hd, hd'⟩ := hc
  obtain ⟨e, he, he'⟩ := hs
  rcases ZFSet.eq_empty_or_nonempty Y with rfl | ⟨b, hb⟩
  · exact exists_graph_of_definable hi hx hp ht fun _ _ _ hx _ _ _ _ ↦
      (ZFSet.notMem_empty _ (apply_mem_codomain he'.1 hx)).elim
  let Q (n y : ZFSet.{u}) := ∀ i ∈ I, apply d i = n → ∃ x ∈ X, P i x ∧ apply e x = y
  have hQ : Definable2 M Q := by unfold Q; zfdef [hp]
  obtain ⟨g, hg, -, hg'⟩ := h.select hj hy hQ fun n _ ↦ by
    by_cases hn : ∃ i ∈ I, apply d i = n
    · obtain ⟨i, hI, rfl⟩ := hn
      obtain ⟨x, hX, h⟩ := ht i hI
      refine ⟨_, apply_mem_codomain he'.1 hX, fun j hj e ↦ ?_⟩
      obtain rfl := hd'.apply_inj hj hI e
      exact ⟨x, hX, h, rfl⟩
    exact ⟨b, hb,
      fun i hI e ↦ (hn ⟨i, hI, e⟩).elim⟩
  obtain ⟨f, hf, hfn, hs⟩ := exists_graph_of_definable hi hx
    (P := fun i x ↦ P i x ∧ apply e x = apply g (apply d i)) (by zfdef [hp])
    (fun i hI ↦ hg' _ (apply_mem_codomain hd'.1 hI) i hI rfl)
    (fun _ _ _ hx _ hy h k ↦ he'.apply_inj hx hy (h.2.trans k.2.symm))
  exact ⟨f, hf, hfn, fun i hi ↦ (hs i hi).1⟩

/-- The usual ω-indexed formulation implies the version for arbitrary countable domains. -/
theorem countableChoiceIn_iff_omega [TransitiveZF M] :
    CountableChoiceIn M ↔ ∀ X ∈ M, ChoiceOn M ZFSet.omega X :=
  ⟨fun h ↦ h _ omega_mem isCountableIn_omega, fun h _ hi hc X hx ↦
    (h X hx).pullback hi omega_mem hx hx hc (hasInjectionIn_refl hx)⟩

end TopologyByExample.Forcing
