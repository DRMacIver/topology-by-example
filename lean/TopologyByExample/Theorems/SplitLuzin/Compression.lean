/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Pairs
public import TopologyByExample.Theorems.SplitLuzin.Shadows
public import TopologyByExample.Theorems.SplitLuzin.Separation
public import TopologyByExample.Theorems.SeparableCompressionMaps
public import Mathlib.Data.List.TFAE
import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Tactic.TFAE

/-!
# Exactly which subspaces of the split refinement admit compression

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ} {A : Set (Twin S)}

/-- Labels with both copies present. -/
def doubled (A : Set (Twin S)) :=
  {s : S | (⟨s, false⟩ : Twin S) ∈ A ∧ (⟨s, true⟩ : Twin S) ∈ A}

private theorem doubled_of_ne (x y : A) (he : x.val.label = y.val.label) (hn : x ≠ y) :
    x.val.label ∈ doubled A := by
  rcases x with ⟨⟨a, u⟩, hx⟩
  rcases y with ⟨⟨b, v⟩, hy⟩
  change a = b at he
  subst b
  cases u <;> cases v
  · exact (hn rfl).elim
  · exact ⟨hx, hy⟩
  · exact ⟨hy, hx⟩
  · exact (hn rfl).elim

/-- No Lindelöfness is needed to compress a subspace with only
countably many doubled labels. -/
theorem compression (hc : (doubled A).Countable) : SeparableCompression A := by
  have : Countable (doubled A) := hc.to_subtype
  let read (a : S) (x : Twin S) := (lower a.val).boolIndicator x
  have hr (a : S) : Continuous (read a) := (continuous_boolIndicator_iff_isClopen _).mpr (cut _)
  let f (x : A) := (real x.val, fun a : doubled A ↦ read a.val x.val)
  refine SeparableCompression.of_injection (f := f) ((continuous_real.comp
    continuous_subtypeVal).prodMk (continuous_pi fun a ↦ (hr a).comp continuous_subtypeVal)) ?_
  intro x y h
  by_contra hn
  have he : x.val.label = y.val.label := Subtype.ext (congrArg Prod.fst h)
  have ht := congrFun (congrArg Prod.snd h) ⟨_, doubled_of_ne x y he hn⟩
  change read x.val.label x.val = read x.val.label y.val at ht
  rcases x with ⟨⟨a, u⟩, hx⟩
  rcases y with ⟨⟨b, v⟩, hy⟩
  change a = b at he
  subst b
  cases u <;> cases v <;> first | exact hn rfl | simp [read, lower, Set.boolIndicator] at ht

/-- In a Lindelöf subspace, a small diagonal forces all but countably
many pairs to have been separated by taking the subspace. -/
theorem countable_doubled [LindelofSpace A] (h : SmallDiagonal A) :
    (doubled A).Countable := by
  let P := {p : A × A | p.1.val.label = p.2.val.label ∧ p.1 ≠ p.2}
  have hc : P.Countable := by
    by_contra hu
    obtain ⟨T, ht, hn, hd⟩ := SmallDiagonal.iff_on.mp h P (fun _ hp ↦ hp.2) hu
    exact hn (few_pairs hd fun _ hp ↦ (ht hp).1)
  apply (hc.image (fun p ↦ p.1.val.label)).mono
  rintro s ⟨h₀, h₁⟩
  refine ⟨(⟨⟨s, false⟩, h₀⟩, ⟨⟨s, true⟩, h₁⟩), ⟨rfl, ?_⟩, rfl⟩
  intro he
  exact Bool.false_ne_true (congrArg (fun x : A ↦ x.val.side) he)

/-- A small diagonal and a separable compression are each equivalent to having only
countably many doubled labels. -/
theorem classification [LindelofSpace A] :
    (SmallDiagonal A ↔ (doubled A).Countable) ∧
      (SeparableCompression A ↔ (doubled A).Countable) := by
  have hd (h : SeparableCompression A) : SmallDiagonal A := by
    have := SeparableCompression.submetrizable (X := A)
    exact SmallDiagonal.of_gdelta gdeltaDiagonal_of_submetrizable
  exact ⟨⟨countable_doubled, fun h ↦ hd (compression h)⟩,
    ⟨fun h ↦ countable_doubled (hd h), compression⟩⟩

/-- For a Lindelöf subspace the count of doubled labels decides all four diagonal and
compression properties. -/
theorem classification_tfae [LindelofSpace A] :
    List.TFAE [SmallDiagonal A, (doubled A).Countable, SeparableCompression A,
      SubmetrizableSpace A, IsGδ (diagonal A)] := by
  tfae_have 1 → 2 := countable_doubled
  tfae_have 2 → 3 := compression
  tfae_have 3 → 4 := fun _ ↦ SeparableCompression.submetrizable
  tfae_have 4 → 5 := fun _ ↦ gdeltaDiagonal_of_submetrizable
  tfae_have 5 → 1 := SmallDiagonal.of_gdelta
  tfae_finish

end TopologyByExample.SplitLuzin
