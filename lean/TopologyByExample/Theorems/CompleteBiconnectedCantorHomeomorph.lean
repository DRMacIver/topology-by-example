/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorphBackAndForth

/-!
# Relative countable-dense homogeneity of Cantor spaces

A homeomorphism between closed nowhere-dense subsets of two compact perfect
zero-dimensional metrizable spaces extends to the whole spaces, while matching
prescribed countable dense subsets whenever the original map already respects
their traces. The countable back-and-forth is constructed in the preceding modules.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [PerfectSpace X] [PerfectSpace Y]
  [Nonempty X] [Nonempty Y] [SecondCountableTopology X] [SecondCountableTopology Y]

/-- Extend a closed nowhere-dense homeomorphism while matching the two countable dense subsets. -/
theorem exists_relative_homeomorph {D : Set X} {E : Set Y}
    (hD : Dense D) (hDc : D.Countable) (hE : Dense E) (hEc : E.Countable)
    {A : Set X} {B : Set Y} (hAc : IsClosed A)
    (hA : IsNowhereDense A) (hB : IsNowhereDense B)
    (h0 : A ≃ₜ B) (h0D : ∀ a : A, a.val ∈ D ↔ (h0 a).val ∈ E) :
    ∃ e : X ≃ₜ Y, (∀ a : A, e a.val = (h0 a).val) ∧ e '' D = E := by
  let : CompactSpace A := isCompact_iff_compactSpace.mp hAc.isCompact
  let g (a : A) : X × Y := (a.val, (h0 a).val)
  let K := range g
  have hKc : IsCompact K := isCompact_range
    (continuous_subtypeVal.prodMk (continuous_subtypeVal.comp h0.continuous))
  have hfst : Prod.fst '' K = A := by
    ext x
    constructor
    · rintro ⟨p, ⟨a, rfl⟩, rfl⟩
      exact a.property
    · intro hx
      exact ⟨g ⟨x, hx⟩, mem_range_self _, rfl⟩
  have hsnd : Prod.snd '' K = B := by
    ext y
    constructor
    · rintro ⟨p, ⟨a, rfl⟩, rfl⟩
      exact (h0 a).property
    · intro hy
      obtain ⟨a, ha⟩ := h0.surjective ⟨y, hy⟩
      exact ⟨g a, mem_range_self _, congrArg Subtype.val ha⟩
  let initial : MatchingState D E := {
    graph := K
    compact_graph := hKc
    fst_inj := by
      rintro p ⟨a, rfl⟩ q ⟨b, rfl⟩ hab
      exact congrArg g (Subtype.ext hab)
    snd_inj := by
      rintro p ⟨a, rfl⟩ q ⟨b, rfl⟩ hab
      exact congrArg g (h0.injective (Subtype.ext hab))
    fst_thin := hfst.symm ▸ hA
    snd_thin := hsnd.symm ▸ hB
    dense_agree := by
      rintro p ⟨a, rfl⟩
      exact h0D a
    pairs := ∅
    finite_pairs := finite_empty
    corresponds := corresponds_empty
    respects := fun _ h ↦ h.elim }
  obtain ⟨e, he, hDE⟩ := exists_homeomorph_of_matchingState hD hDc hE hEc initial
  exact ⟨e, fun a ↦ he (g a) (mem_range_self a), hDE⟩

/-- A homeomorphism between Cantor spaces can match prescribed countable dense sets. -/
theorem exists_homeomorph_dense {D : Set X} {E : Set Y}
    (hD : Dense D) (hDc : D.Countable) (hE : Dense E) (hEc : E.Countable) :
    ∃ e : X ≃ₜ Y, e '' D = E := by
  let initial : MatchingState D E := {
    graph := ∅
    compact_graph := isCompact_empty
    fst_inj := by simp
    snd_inj := by simp
    fst_thin := by simp
    snd_thin := by simp
    dense_agree := fun _ h ↦ h.elim
    pairs := ∅
    finite_pairs := finite_empty
    corresponds := corresponds_empty
    respects := fun _ h ↦ h.elim }
  obtain ⟨e, _, h⟩ := exists_homeomorph_of_matchingState hD hDc hE hEc initial
  exact ⟨e, h⟩

end TopologyByExample.Conj5CantorHomeomorph
