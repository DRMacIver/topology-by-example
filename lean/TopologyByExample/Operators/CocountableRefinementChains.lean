/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinementSupports
public import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Tactic.TypeStar

/-!
# Cocountable refinements and disjoint open sets

Disjoint nonempty refined open sets give disjoint nonempty original
open sets under the category hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CocountableRefinement

variable {X : Type*}

/-- The refinement leaves the underlying set unchanged. -/
def equiv : CocountableRefinement X ≃ X := ⟨toOrig, ofOrig, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The two spaces have the same cardinality. -/
theorem cardinality : Cardinal.mk (CocountableRefinement X) = Cardinal.mk X :=
  Cardinal.mk_congr equiv

/-- Finiteness of the underlying set is unchanged. -/
theorem finite_iff : Finite (CocountableRefinement X) ↔ Finite X := equiv.finite_iff

/-- Countability of the underlying set is unchanged. -/
theorem countable_iff : Countable (CocountableRefinement X) ↔ Countable X :=
  equiv.countable_iff

variable [TopologicalSpace X]

/-- A hyperconnected crowded Baire T₁ space stays hyperconnected. -/
theorem preirreducibleSpace [BaireSpace X] [T1Space X] [PreirreducibleSpace X]
    (h : ¬HasIsolatedPoint X) : PreirreducibleSpace (CocountableRefinement X) := by
  apply (preirreducibleSpace_iff_open_dense _).mpr
  intro U ho hn x
  apply (mem_closure_iff_envelope h ho x).mpr
  exact (preirreducibleSpace_iff_open_dense X).mp inferInstance (isOpen_envelope U)
    (nonempty_envelope ho hn) x.val

/-- The countable chain condition in the refinement implies it in the original space. -/
theorem reflect_ccc
    (hc : ∀ S : Set (Set (CocountableRefinement X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_continuous_surjective continuous_toOrig toOrig_surjective hc

/-- A crowded Baire T₁ space with the countable chain condition retains it. -/
theorem preserve_ccc [BaireSpace X] [T1Space X] (h : ¬HasIsolatedPoint X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (CocountableRefinement X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hs hd
  have hn (U) (hu : U ∈ S) := nonempty_envelope (hs _ hu).1 (hs _ hu).2
  have hdis : S.PairwiseDisjoint envelope := by
    intro U hu V hv hne
    exact disjoint_left.mpr fun x hx hy ↦ (not_disjoint_iff_nonempty_inter.mpr
      (inter_of_envelope h ⟨x, hx, hy⟩)) (hd hu hv hne)
  refine MapsTo.countable_of_injOn (mapsTo_image envelope S) ?_ (hc _ ?_ ?_)
  · intro U hu V hv he
    by_contra hne
    obtain ⟨x, hx⟩ := hn U hu
    exact disjoint_left.mp (hdis hu hv hne) hx (he ▸ hx)
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨isOpen_envelope _, hn U hu⟩
  · rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩ hne
    exact hdis hu hv (fun he ↦ hne (he ▸ rfl))

end CocountableRefinement

end TopologyByExample
