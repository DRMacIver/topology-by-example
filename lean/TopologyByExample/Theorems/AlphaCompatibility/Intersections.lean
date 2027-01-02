/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformPatterns
public import TopologyByExample.Theorems.AlphaReplacement.Products
import all TopologyByExample.Theorems.AlphaArity.UniformPatterns

/-!
# A common intersection criterion for arbitrary α₄ products

Each array of convergent sequences at a point of X gives a set of
good diagonals. It is nonempty when X has α₄. A product has α₄
exactly when any choice of one such set per coordinate has nonempty
intersection. There is no bound on the cardinality of X.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Arity.Uniform CardinalCharacteristics

/-- The common set of possible replies has size continuum. -/
abbrev Reply := Set ℕ

/-- A nonempty set of possible replies. -/
abbrev Choice := {S : Set Reply // S.Nonempty}

/-- Every choice of one set per coordinate has a common element. -/
def Intersects {I : Type*} (F : I → Set Choice) : Prop :=
  ∀ g : ∀ i, ↥(F i), ∃ t, ∀ i, t ∈ (g i).val.val

/-- Represent a pattern by families of nonempty sets on a set of size continuum.
Only the number of possible replies is bounded by the continuum. -/
def ByIntersections {V : Type*} (Q : ∀ J : Type, (J → V) → Prop) : Prop :=
  ∃ F : V → Set Choice, (∀ v, (F v).Nonempty) ∧
    ∀ (J : Type) (f : J → V), Q J f ↔ #J < 𝔠 ∧ Intersects (F ∘ f)

/-- A diagonal selects one entry in each of an increasing sequence of rows. -/
abbrev Diag := {p : (ℕ → ℕ) × (ℕ → ℕ) // StrictMono p.1}

variable {V : Type*} {J : Type} {X : V → Type*} [∀ v, TopologicalSpace (X v)]
  {d : Reply → Diag}

/-- Encode the sets of good diagonals. -/
def replies (d : Reply → Diag) (Y : Type*) [TopologicalSpace Y] : Set Choice :=
  {S | ∃ (x : Y) (s : ℕ → ℕ → Y), (∀ n, Tendsto (s n) atTop (𝓝 x)) ∧
    ∀ t, t ∈ S.val ↔ Tendsto (fun k ↦ s ((d t).val.1 k) ((d t).val.2 k)) atTop (𝓝 x)}

/-- The constant array allows every reply. -/
theorem replies_nonempty (d : Reply → Diag) (Y : Type*) [TopologicalSpace Y] [Nonempty Y] :
    (replies d Y).Nonempty := by
  let x := Classical.arbitrary Y
  exact ⟨⟨univ, univ_nonempty⟩, x, fun _ _ ↦ x, fun _ ↦ tendsto_const_nhds,
    fun _ ↦ iff_of_true (mem_univ _) tendsto_const_nhds⟩

/-- Code all diagonal selection problems simultaneously. -/
theorem criterion (hd : Surjective d) (hx : ∀ v, Space .four (X v)) (f : J → V) :
    Space .four (∀ j, X (f j)) ↔ Intersects (fun j ↦ replies d (X (f j))) := by
  rw [four_iff_diagonal]
  constructor
  · intro h g
    choose x s hs he using fun j ↦ (g j).property
    let u (n m : ℕ) (j : J) := s j n m
    obtain ⟨r, c, hr, ht⟩ := h x u fun n ↦ tendsto_pi_nhds.mpr fun j ↦ hs j n
    obtain ⟨t, ht'⟩ := hd ⟨(r, c), hr⟩
    refine ⟨t, fun j ↦ (he j t).mpr ?_⟩
    rw [ht']
    exact tendsto_pi_nhds.mp ht j
  intro h x s hs
  let S (j) := {t | Tendsto (fun k ↦ s ((d t).val.1 k) ((d t).val.2 k) j) atTop (𝓝 (x j))}
  have ht (j) (n) := tendsto_pi_nhds.mp (hs n) j
  have hn (j) : (S j).Nonempty := by
    obtain ⟨r, c, hr, he⟩ := four_iff_diagonal.mp (hx (f j)) (x j)
      (fun n m ↦ s n m j) (ht j)
    obtain ⟨t, ht'⟩ := hd ⟨(r, c), hr⟩
    exact ⟨t, by unfold S; simp only [mem_ofPred_eq, ht']; exact he⟩
  obtain ⟨t, h'⟩ := h (fun j ↦ ⟨⟨S j, hn j⟩, x j, fun n m ↦ s n m j,
    ht j, fun _ ↦ Iff.rfl⟩)
  exact ⟨(d t).val.1, (d t).val.2, (d t).property, tendsto_pi_nhds.mpr h'⟩

/-- Necessity for all products of non-indiscrete α₄ spaces, however large. -/
theorem of_products [∀ v, NontrivialTopology (X v)] {Q : ∀ J : Type, (J → V) → Prop}
    (hx : ∀ v, Space .four (X v))
    (hp : ∀ (J : Type) (f : J → V), Space .four (∀ j, X (f j)) ↔ Q J f) :
    ByIntersections Q := by
  have : ∀ v, Nontrivial (X v) := fun _ ↦ Replacement.nontrivial _
  obtain ⟨d, hd⟩ := diagonals
  refine ⟨fun v ↦ replies d (X v), fun _ ↦ replies_nonempty _ _, fun J f ↦ ?_⟩
  rw [← hp]
  exact (criterion hd hx f).trans (and_iff_right_of_imp fun h ↦
    (Arity.small_of_four ((criterion hd hx f).mpr h)).trans_le boundingNumber_le_continuum).symm

end TopologyByExample.Alpha.Compatibility
