/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Spectra
public import TopologyByExample.Theorems.AlphaCompanion.All
public import TopologyByExample.Theorems.AlphaArity.Lists
public import TopologyByExample.Theorems.AlphaArity.Powers
import all TopologyByExample.Theorems.AlphaInjection

/-!
# All α₄ product patterns on height-three compacta

The same pattern can be imposed on countable strongly Fréchet spaces
and compact non-Fréchet spaces. In the compact family all countable
products are sequential, even at and beyond a failure of α₄. In
the countable family the countable products lose sequentiality
exactly when they lose α₄.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Companion

open Arity CardinalCharacteristics

/-- The compact side of the simultaneous realization. -/
structure CompactWitness (K : Type) [TopologicalSpace K] : Prop extends HeightThree K where
  /-- No Fréchet selection at the second derivative point. -/
  not_frechet : ¬FrechetUrysohnSpace K
  /-- The last positive property. -/
  four : Space .four K
  /-- The first failure going back up the hierarchy. -/
  not_three : ¬Space .three K

variable {X : Type} [TopologicalSpace X] {I V : Type}

/-- Compactify any of the countable witnesses while retaining the product data. -/
theorem of_witness (h : Witness X) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactWitness K ∧ Represents X K := by
  have := h.hausdorff
  have := h.countable
  obtain ⟨x, -, ho⟩ := h.almostDiscrete.exists_not_isOpen_singleton
  have hn : ¬Selects .one x :=
    fun hx ↦ h.not_three (two_three (one_two ((space_iff_at ho .one).mpr hx)))
  obtain ⟨A, -, hk, hf, he⟩ := large_representation ho hn
  exact ⟨OnePoint (PsiSpace A), inferInstance, ⟨hk, hf, (he.profile .four).mpr h.gap.1,
    fun h' ↦ h.not_three ((he.profile _).mp h')⟩, he⟩

/-- Transfer any pattern of the countable witnesses without further set theory. -/
theorem compactify {Y : V → Type} [∀ v, TopologicalSpace (Y v)]
    {Q : ∀ J : Type, (J → V) → Prop}
    (hw : ∀ v, Witness (Y v)) (hp : ∀ (J : Type) (f : J → V), Space .four (∀ j, Y (f j)) ↔ Q J f) :
    ∃ (K : V → Type) (_ : ∀ v, TopologicalSpace (K v)),
      (∀ v, CompactWitness (K v) ∧ Represents (Y v) (K v)) ∧
      ∀ (J : Type) (f : J → V), ProductFacts J (∀ j, K (f j)) ∧
        (Space .four (∀ j, K (f j)) ↔ Q J f) ∧
        ∀ (Z : Type) [TopologicalSpace Z] (k : Kind),
          Space k (Z × ∀ j, K (f j)) ↔ Space k (Z × ∀ j, Y (f j)) := by
  choose K u hk hh using fun v ↦ of_witness (hw v)
  let _ : ∀ v, TopologicalSpace (K v) := u
  have ha v := (hw v).almostDiscrete
  have ht v := (hw v).hausdorff
  have hn (v) : Nontrivial (Y v) := AlmostDiscreteSpace.nontrivial
  have hs (v) : HasNontrivialConvergentSequence (Y v) :=
    by_contra fun h ↦ (hw v).not_three (two_three (one_two (of_no_sequence h)))
  refine ⟨K, u, fun v ↦ ⟨hk v, hh v⟩, fun J f ↦ ?_⟩
  have h (j) := hh (f j)
  exact ⟨HeightThree.products (K := fun j ↦ K (f j))
      (fun j ↦ (hk _).toHeightThree) (fun j ↦ (hk _).not_frechet),
    (Represents.pi_iff (X := fun j ↦ Y (f j)) (K := fun j ↦ K (f j)) h
      (show Kind.four ≠ .half from nofun)).trans (hp J f),
    fun _ _ ↦ Represents.products (X := fun j ↦ Y (f j)) (K := fun j ↦ K (f j))
      h (fun j ↦ hs (f j)) _⟩

/-- The exact restrictions on α₄ product patterns are unchanged by demanding
compactness, height three, and failure of the Fréchet property in every factor. -/
theorem classify_compact (h : pseudoIntersectionNumber = 𝔠) [Nonempty V] (hv : #V ≤ 𝔠)
    (Q : ∀ J : Type, (J → V) → Prop) :
    (∃ (K : V → Type) (_ : ∀ v, TopologicalSpace (K v)), (∀ v, CompactWitness (K v)) ∧
      ∀ (J : Type) (f : J → V), ProductFacts J (∀ j, K (f j)) ∧
        (Space .four (∀ j, K (f j)) ↔ Q J f)) ↔ Pattern Q := by
  constructor
  · rintro ⟨K, t, hk, hp⟩
    have ht v := (hk v).hausdorff
    have hi (v) : Infinite (K v) := aleph0_le_mk_iff.mp
      ((hk v).size.symm ▸ aleph0_le_continuum)
    exact pattern_of_products (X := K) (fun v ↦ (hk v).four) fun J f ↦ (hp J f).2
  intro hp
  obtain ⟨Y, t, hy, hh⟩ := (Arity.classify h hv Q).mpr hp
  obtain ⟨K, u, hk, hs⟩ := compactify (Q := Q) hy fun J f ↦ (hh J f).four
  exact ⟨K, u, fun v ↦ (hk v).1, fun J f ↦ ⟨(hs J f).1, (hs J f).2.1⟩⟩

/-- Every possible first failure in the powers, with both types of witnesses
and the full comparison in the presence of any fixed partner. -/
theorem paired_cutoff (h : pseudoIntersectionNumber = 𝔠)
    {κ : Cardinal.{0}} (hk : 1 < κ) (hu : κ ≤ 𝔠) :
    ∃ (Y K : Type) (_ : TopologicalSpace Y) (_ : TopologicalSpace K),
      Witness Y ∧ CompactWitness K ∧ ∀ J : Type, Outcome J (J → Y) (#J < κ) ∧
        ProductFacts J (J → K) ∧ (Space .four (J → K) ↔ #J < κ) ∧
        ∀ (Z : Type) [TopologicalSpace Z] (k : Kind),
          Space k (Z × (J → K)) ↔ Space k (Z × (J → Y)) := by
  obtain ⟨Y, t, hy, hh⟩ := realize_cutoff h hk hu
  obtain ⟨K, u, hw, hp⟩ := compactify (Y := fun _ : Unit ↦ Y) (Q := fun J _ ↦ #J < κ)
    (fun _ ↦ hy) fun J _ ↦ (hh J).four
  exact ⟨Y, K (), t, u (), hy, (hw ()).1, fun J ↦ ⟨hh J, hp J (fun _ ↦ ())⟩⟩

end TopologyByExample.Alpha.Companion
