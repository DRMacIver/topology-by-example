/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.MADRows
public import TopologyByExample.Theorems.FrechetCompact
import all TopologyByExample.Theorems.AlphaPsiFrechet

/-!
# The nowhere maximal criterion for compactified Ψ-spaces

Fréchet–Urysohn selection at infinity is equivalent to
nonmaximality on every subset of the ground set supporting
infinitely many infinite traces. This property passes to
arbitrary subfamilies.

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

/-- A set covered modulo finite by finitely many members can have
only finitely many infinite traces. -/
theorem finite_trace_of_bounded (ha : IsAlmostDisjointFamily A) (ht : Bounded A T) :
    (trace A T).Finite := by
  obtain ⟨F, hf⟩ := ht
  refine (F.finite_toSet.image Subtype.val).subset fun a h ↦ ?_
  by_contra hn
  have hi (b : A) (hb : b ∈ F) : (a ∩ b.val).Finite :=
    ha.finite_inter h.1 b.property (fun he ↦ hn ⟨b, hb, he.symm⟩)
  apply h.2
  refine (hf.union (F.finite_toSet.biUnion hi)).subset fun z hz ↦ ?_
  by_cases hm : z ∈ ⋃ b ∈ F, b.val
  · obtain ⟨b, hb, hzb⟩ := mem_iUnion₂.mp hm
    exact .inr (mem_iUnion₂.mpr ⟨b, hb, hz.1, hzb⟩)
  exact .inl ⟨hz.2, hm⟩

/-- The nowhere maximal condition is exactly the Fréchet property
of the one-point compactification. -/
theorem frechet_iff_nowhere (ha : IsAlmostDisjointFamily A) :
    FrechetUrysohnSpace (OnePoint (PsiSpace A)) ↔ NowhereMAD A := by
  classical
  rw [frechet_iff ha]
  refine ⟨fun h T ht ↦ h T fun hb ↦ ht (finite_trace_of_bounded ha hb), ?_⟩
  intro h T ht
  by_cases hf : (trace A T).Finite
  · let I := {a : A | (a.val ∩ T).Infinite}
    have hi : I.Finite := (hf.preimage Subtype.val_injective.injOn).subset
      fun a ha' ↦ ⟨a.property, ha'⟩
    let F := hi.toFinset
    let W := T \ ⋃ a ∈ F, a.val
    refine ⟨W, sdiff_subset, fun h' ↦ ht ⟨F, h'⟩, fun a ha' ↦ ?_⟩
    by_cases hi' : (a ∩ T).Finite
    · exact hi'.subset fun _ hn ↦ ⟨hn.2, hn.1.1⟩
    have hj : (⟨a, ha'⟩ : A) ∈ F := hi.mem_toFinset.mpr hi'
    exact finite_empty.subset fun _ hn ↦
      (hn.1.2 (mem_iUnion₂.mpr ⟨⟨a, ha'⟩, hj, hn.2⟩)).elim
  exact h T hf

/-- Deleting arbitrary tips from the family preserves the strong
Fréchet property whenever the original compactum is Fréchet. -/
theorem strong_subfamily (ha : IsAlmostDisjointFamily A)
    (h : FrechetUrysohnSpace (OnePoint (PsiSpace A))) (hs : B ⊆ A) :
    StronglyFrechetUrysohn (OnePoint (PsiSpace B)) := by
  have hb : IsAlmostDisjointFamily B :=
    ⟨fun b h' ↦ ha.infinite_members b (hs h'), ha.finite_inter.mono hs⟩
  have : T2Space (PsiSpace B) := PsiSpace.t2Space hb.finite_inter
  have : FrechetUrysohnSpace (OnePoint (PsiSpace B)) := by
    apply (frechet_iff_nowhere hb).mpr
    intro T ht
    obtain ⟨Y, hy, hi, he⟩ := (frechet_iff_nowhere ha).mp h T
      (Set.Infinite.mono (show trace B T ⊆ trace A T from fun _ hz ↦ ⟨hs hz.1, hz.2⟩) ht)
    exact ⟨Y, hy, hi, fun b h' ↦ he b (hs h')⟩
  exact StronglyFrechetUrysohn.of_countablyCompact

end Psi

end TopologyByExample.Alpha
