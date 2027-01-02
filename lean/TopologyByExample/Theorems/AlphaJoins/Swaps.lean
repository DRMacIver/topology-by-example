/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Refinements
public import TopologyByExample.Theorems.AlphaReflection
public import TopologyByExample.Theorems.PairAlternativeAlpha
public import Mathlib.Topology.Compactification.OnePoint.Basic
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.PairAlternativeAlpha

/-!
# Refining two convergent sequences by level swaps

At the levels belonging to a prescribed set, interchange the two
isolated points. Keep the limits fixed. Pulling back the topology
under this involution gives the same compact metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Swaps

open _root_.OnePoint Orthogonal

/-- Two copies of an ordinary convergent sequence. -/
abbrev Carrier := Bool × OnePoint ℕ

/-- All points in one of the two copies. -/
def column (b : Bool) : Set Carrier := {z | z.1 = b}

open scoped Classical in
/-- Swap the two isolated points at each level in a, fixing
every other point, in particular the two limits. -/
noncomputable def flip (a : Set ℕ) : Carrier ≃ Carrier := by
  let f (p : Carrier) := if p.2 ∈ ((↑) : ℕ → OnePoint ℕ) '' a then (!p.1, p.2) else p
  have h : Involutive f := by
    rintro ⟨b, n⟩
    by_cases hn : n ∈ ((↑) : ℕ → OnePoint ℕ) '' a
    · simp only [f, ite_eq_left hn, Bool.not_not]
    simp only [f, ite_eq_right hn]
  exact ⟨f, f, h, h⟩

/-- The topology after swapping at the chosen levels. -/
@[instance_reducible] noncomputable def sheet (a : Set ℕ) : TopologicalSpace Carrier :=
  induced (flip a) inferInstance

/-- The common refinement always includes the original topology. -/
@[instance_reducible] noncomputable def refinement (A : Set (Set ℕ)) : TopologicalSpace Carrier :=
  ⨅ a : ↥(insert (∅ : Set ℕ) A), sheet a

private noncomputable def pullback {X Y : Type} [TopologicalSpace Y] (e : X ≃ Y) :
    @Homeomorph X Y (induced e inferInstance) inferInstance := by
  let : TopologicalSpace X := induced e inferInstance
  exact e.toHomeomorphOfIsInducing ⟨rfl⟩

private theorem embedding {X Y : Type} [TopologicalSpace Y] (e : X ≃ Y) :
    @IsEmbedding X Y (induced e inferInstance) _ e := by
  let : TopologicalSpace X := induced e inferInstance
  exact (pullback e).isEmbedding

/-- Each individual topology is homeomorphic to the original two
convergent sequences. -/
noncomputable def copy (a : Set ℕ) :
    @Homeomorph Carrier Carrier (sheet a) inferInstance :=
  pullback (flip a)

/-- A level outside a is fixed, and a level in a changes columns. -/
theorem flip_coe (a : Set ℕ) (b : Bool) (n : ℕ) [Decidable (n ∈ a)] :
    flip a (b, ↑n) = ((if n ∈ a then !b else b), ↑n) := by
  classical
  change (if (n : OnePoint ℕ) ∈ ((↑) : ℕ → OnePoint ℕ) '' a then
    (!b, (n : OnePoint ℕ)) else (b, (n : OnePoint ℕ))) = _
  by_cases h : n ∈ a <;> simp [h]

/-- Both limits are fixed. -/
@[simp] theorem flip_infty (a : Set ℕ) (b : Bool) : flip a (b, ∞) = (b, ∞) := by
  classical
  change (if (∞ : OnePoint ℕ) ∈ ((↑) : ℕ → OnePoint ℕ) '' a then (!b, ∞) else (b, ∞)) = _
  simp

/-- The empty swap leaves the topology unchanged. -/
theorem sheet_empty : sheet ∅ = (inferInstance : TopologicalSpace Carrier) := by
  have he : ⇑(flip ∅) = id := by
    funext p
    obtain ⟨b, z⟩ := p
    induction z using _root_.OnePoint.rec with
    | infty => exact flip_infty _ _
    | coe n => simp [flip_coe]
  rw [sheet, he, induced_id]

/-- An open set in the original space stays open in the refinement. -/
theorem open_refinement (A : Set (Set ℕ)) {U : Set Carrier} (hu : IsOpen U) :
    @IsOpen Carrier (refinement A) U := by
  have h : refinement A ≤ (inferInstance : TopologicalSpace Carrier) :=
    (iInf_le (fun a : ↥(insert (∅ : Set ℕ) A) ↦ sheet a) ⟨∅, mem_insert _ _⟩).trans_eq sheet_empty
  exact h U hu

private theorem converges_column (b : Bool) : Converges (b, ∞) (column b) := by
  intro U hu
  have ht : Tendsto (fun n : ℕ ↦ ((n : OnePoint ℕ))) Filter.cofinite (𝓝 ∞) := by
    rw [← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact tendsto_coe_infty
  have he : {n : ℕ | (b, (n : OnePoint ℕ)) ∈ U} ∈ Filter.cofinite :=
    (tendsto_const_nhds.prodMk_nhds ht) hu
  have hf := (mem_cofinite.mp he).image fun n : ℕ ↦ (b, (n : OnePoint ℕ))
  refine hf.subset ?_
  rintro ⟨c, z⟩ ⟨hc, hn⟩
  change c = b at hc
  subst c
  induction z using _root_.OnePoint.rec with
  | infty => exact (hn (mem_of_mem_nhds hu)).elim
  | coe n => exact ⟨n, hn, rfl⟩

/-- Each original column is open. -/
theorem open_column (b : Bool) : IsOpen (column b) :=
  (isOpen_discrete ({b} : Set Bool)).preimage continuous_fst

/-- In a swapped topology, a set initially in column b converges to
its limit exactly when only finitely many of its levels change sides. -/
theorem test (a : Set ℕ) (b : Bool) {S : Set Carrier} (hs : S ⊆ column b) :
    @Converges Carrier (sheet a) (b, ∞) S ↔
      ({n : ℕ | (b, (n : OnePoint ℕ)) ∈ S} ∩ a).Finite := by
  classical
  let j (n : ℕ) : Carrier := (!b, ↑n)
  have hj : Injective j := fun _ _ h ↦ coe_injective (congrArg Prod.snd h)
  have he : flip a '' S \ column b =
      j '' ({n : ℕ | (b, (n : OnePoint ℕ)) ∈ S} ∩ a) := by
    ext p
    constructor
    · rintro ⟨⟨⟨c, z⟩, hz, rfl⟩, hn⟩
      have hc : c = b := hs hz
      subst c
      induction z using _root_.OnePoint.rec with
      | infty =>
        rw [flip_infty] at hn
        exact (hn rfl).elim
      | coe n =>
        rw [flip_coe] at hn ⊢
        by_cases h : n ∈ a
        · exact ⟨n, ⟨hz, h⟩, by simp [j, h]⟩
        exact (hn (by simp [column, h])).elim
    rintro ⟨n, ⟨hn, ha⟩, rfl⟩
    exact ⟨⟨(b, ↑n), hn, by simp [j, flip_coe, ha]⟩, by simp [column, j]⟩
  have hi : @IsEmbedding Carrier Carrier (sheet a) _ (flip a) := embedding (flip a)
  rw [← @converges_image_iff Carrier Carrier _ (sheet a) (b, ∞) (b, ∞) _
    hi (flip_infty _ _)]
  constructor
  · intro h
    have hf := h _ ((open_column b).mem_nhds rfl)
    rw [he] at hf
    exact Set.Finite.of_finite_image hf hj.injOn
  intro h U hu
  have hf : (flip a '' S \ column b).Finite := he ▸ h.image j
  exact (hf.union (converges_column b U hu)).subset fun z hz ↦
    (em (z ∈ column b)).elim (fun h ↦ .inr ⟨h, hz.2⟩) (fun h ↦ .inl ⟨hz.1, h⟩)

end Swaps

end TopologyByExample.Alpha
