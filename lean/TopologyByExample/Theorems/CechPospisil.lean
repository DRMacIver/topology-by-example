/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BinaryClosedTree
public import TopologyByExample.Theorems.PerfectCardinality
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# The Čech–Pospíšil lower-character theorem

For uncountable kappa, transfinite recursion constructs closed G-delta cuts
at every binary prefix below the initial ordinal of kappa. A node cannot be
a singleton because fewer than kappa G-delta conditions give smaller local
character. Compactness supplies the limit nodes and all full branches. The
countable case uses perfect-set splitting. No regularity of kappa is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal Function
open scoped Ordinal

namespace TopologyByExample.CardinalFunctions

namespace CechPospisil

open BinaryClosedTree

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}}

/-- Stages run through the initial ordinal of the lower character bound. -/
abbrev Index (κ : Cardinal.{u}) := κ.ord.ToType

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] in
/-- The index type has the prescribed cardinality. -/
theorem cardinal_index (κ : Cardinal.{u}) : #(Index κ) = κ := mk_ord_toType κ

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] in
/-- Every proper initial segment has cardinality below the lower character bound. -/
theorem cardinal_initial (a : Index κ) : #(Iio a) < κ := by
  have he : Cardinal.ord #(Index κ) = typeLT (Index κ) := by
    rw [cardinal_index, Ordinal.type_toType]
  simpa only [cardinal_index] using Cardinal.mk_Iio_lt a he

/-- A valid history can be split at every prefix of its next level. -/
theorem exists_next (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) (hg : Good old) (s : Prefix a) :
    ∃ C : GdeltaSplitting.Cuts X, ∀ v, (piece old s ∩ C.carrier v).Nonempty := by
  apply GdeltaSplitting.exists_cuts_meeting
  exact nontrivial_iInter_gdelta hκ hχ (cardinal_initial a)
    (fun b => (old b (restrict s b)).carrier (s b))
    (fun b => (old b (restrict s b)).isGdelta (s b)) (piece_nonempty old hg s)

/-- Choose the next full level, with empty cuts only for invalid histories. -/
def next (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) : Prefix a → GdeltaSplitting.Cuts X := by
  classical
  exact if hg : Good old then fun s => (exists_next hκ hχ a old hg s).choose
    else fun _ => GdeltaSplitting.Cuts.empty

/-- Every cut chosen on a valid history meets its node on both sides. -/
theorem next_spec (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) (hg : Good old) (s : Prefix a) (v : Bool) :
    (piece old s ∩ (next hκ hχ a old s).carrier v).Nonempty := by
  simp only [next, dite_eq_left hg]
  exact (exists_next hκ hχ a old hg s).choose_spec v

/-- The actual transfinite binary splitting construction. -/
def cuts (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) : Tree (Index κ) X :=
  wellFounded_lt.fix fun a old => next hκ hχ a (fun b => old b.val b.property)

/-- The recursive equation at each level of the constructed tree. -/
theorem cuts_eq (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) (a : Index κ) :
    cuts hκ hχ a = next hκ hχ a (history (cuts hκ hχ) a) := by
  rw [cuts, WellFounded.fix_eq]
  rfl

/-- Well-founded induction validates every level, including singular-length limit histories. -/
theorem cuts_valid (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) :
    Valid (cuts hκ hχ) := by
  intro a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Index κ → Index κ → Prop)).induction
      with
  | h a ih =>
    have hg : Good (history (cuts hκ hχ) a) := fun b s v => ih b.val b.property s v
    intro s v
    rw [cuts_eq]
    exact next_spec hκ hχ a (history (cuts hκ hχ) a) hg s v

/-- The uncountable instance of the lower-character theorem. -/
theorem two_power_le_cardinal (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) :
    2 ^ κ ≤ #X := by
  have hinj := point_injective (cuts_valid hκ hχ)
  calc
    2 ^ κ = #(Index κ → Bool) := by simp
    _ ≤ #X := mk_le_of_injective hinj

end CechPospisil

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}}

/-- Čech–Pospíšil: compact Hausdorff spaces with character at least kappa everywhere have 2^kappa
points. -/
theorem two_power_le_cardinal_of_le_localCharacter (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, κ ≤ localCharacter x) : 2 ^ κ ≤ #X := by
  rcases lt_or_eq_of_le hκ with hlt | heq
  · exact CechPospisil.two_power_le_cardinal hlt hχ
  · subst κ
    simpa only [two_power_aleph0] using continuum_le_cardinal_of_aleph0_le_localCharacter hχ

end TopologyByExample.CardinalFunctions
