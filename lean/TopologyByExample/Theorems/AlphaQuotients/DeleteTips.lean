/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Remove
public import TopologyByExample.Theorems.AlphaQuotients.DeletionTest
import all TopologyByExample.Theorems.AlphaBranch.Remove
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Collapsing one sequence of tips

Deletion of countably infinitely many members of an almost disjoint
family is the quotient by an ordinary convergent sequence. This
provides a small collection of fibres sufficient for the Fréchet
test on compactified Ψ-spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Psi

open Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

open _root_.OnePoint PsiPartitions

private def labelled (ha : IsAlmostDisjointFamily A) : Data A where
  trace := Subtype.val
  infinite a := ha.infinite_members _ a.property
  finite := by
    intro a b h
    exact ha.finite_inter a.property b.property (fun he ↦ h (Subtype.ext he))

/-- The quotient map to a subfamily compactification. In case of
a countably infinite deletion, the only nontrivial fibre is a copy
of the ordinary convergent sequence. -/
theorem quotient_by_deletion (ha : IsAlmostDisjointFamily A) (hs : B ⊆ A)
    (hc : (A \ B).Countable) (hi : (A \ B).Infinite) :
    ∃ q : OnePoint (PsiSpace A) → OnePoint (PsiSpace B),
      Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
      (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
      Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) := by
  have hb : IsAlmostDisjointFamily B :=
    ⟨fun b h' ↦ ha.infinite_members b (hs h'), ha.finite_inter.mono hs⟩
  let U := labelled ha
  let V := labelled hb
  have hu : range U.trace = A := Subtype.range_coe
  have hv : range V.trace = B := Subtype.range_coe
  have ht : range V.trace ⊆ range U.trace := hv.subset.trans (hs.trans hu.symm.subset)
  have he (a : A) : a ∈ U.removed V ↔ a.val ∈ A \ B := by
    change a.val ∉ range V.trace ↔ _
    rw [hv]
    exact ⟨fun h ↦ ⟨a.property, h⟩, fun h ↦ h.2⟩
  have hcount : (U.removed V).Countable :=
    (hc.preimage Subtype.val_injective).mono fun a ↦ (he a).mp
  have hinf : (U.removed V).Infinite := by
    intro hf
    exact hi ((hf.image Subtype.val).subset fun a h ↦
      ⟨⟨a, h.1⟩, (he _).mpr h, rfl⟩)
  have : T2Space U.Space := U.t2Space
  have : T2Space V.Space := V.t2Space
  have hc' := Data.removeTips_continuous ht
  suffices ∃ q : U.compactum → V.compactum,
      Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
      (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
      Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) by
    unfold Data.compactum Data.Space at this
    rw [hu, hv] at this
    exact this
  exact ⟨Data.removeTips ht, hc', hc'.isClosedMap, Data.removeTips_surjective ht,
    OpenCollapse.infty (Data.inclusion ht), Data.removeTips_singletons ht,
    Data.removeTips_exceptional ht hcount hinf⟩

end Psi

end TopologyByExample.Alpha
