/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Stars

/-!
# Adding the dimensions of two disjoint cubes

The union of two disjoint families remembers each piece separately.
We will use a three-cube attached to a branch point together with a
two-cube at an ordinary point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] [T2Space X]
  {F : Cube 3 → Set X} {G : Cube 2 → Set X}

private def front (p : Cube 5) (i : Fin 3) := p (i.castLE (by decide))
private def back (p : Cube 5) (i : Fin 2) := p (i.natAdd 3)

private theorem front_back {p q : Cube 5} (h : front p = front q) (k : back p = back q) :
    p = q := by
  funext i
  fin_cases i
  · exact congrFun h 0
  · exact congrFun h 1
  · exact congrFun h 2
  · exact congrFun k 0
  · exact congrFun k 1

omit [TopologicalSpace X] [T2Space X] in
private theorem union_independent {A B C D : Set X} (he : A ∪ B = C ∪ D)
    (had : Disjoint A D) (hbc : Disjoint B C) : A = C ∧ B = D := by
  have aux {S T U : Set X} (h : S ⊆ T ∪ U) (hd : Disjoint S U) : S ⊆ T :=
    fun _ hx ↦ (h hx).resolve_right (disjoint_left.mp hd hx)
  refine ⟨Subset.antisymm (aux (subset_union_left.trans he.subset) had)
      (aux (subset_union_left.trans he.symm.subset) hbc.symm), ?_⟩
  rw [union_comm A B, union_comm C D] at he
  exact Subset.antisymm (aux (subset_union_left.trans he.subset) hbc)
    (aux (subset_union_left.trans he.symm.subset) had.symm)

/-- Two continuously and injectively parametrized families of disjoint sweeps
give a five-cube of hyperspace members. -/
theorem combine_five (hf : Family F) (hg : Family G) (hi : Injective F) (hj : Injective G)
    (hd : ∀ p q, Disjoint (F p) (G q)) :
    ∃ f : Cube 5 → Member X, Continuous f ∧ Injective f ∧
      ∀ p, ∃ a b, (f p).val = F a ∪ G b := by
  have hf' : Family (F ∘ front) :=
    ⟨hf.toVaries.comp (continuous_pi fun _ ↦ continuous_apply _),
      fun _ ↦ hf.compact _, fun _ ↦ hf.connected _⟩
  have hg' : Family (G ∘ back) :=
    ⟨hg.toVaries.comp (continuous_pi fun _ ↦ continuous_apply _),
      fun _ ↦ hg.compact _, fun _ ↦ hg.connected _⟩
  refine ⟨combine hf' hg', continuous_combine hf' hg', ?_, fun p ↦ ⟨front p, back p, rfl⟩⟩
  intro p q h
  have he : F (front p) ∪ G (back p) = F (front q) ∪ G (back q) := congrArg Member.val h
  obtain ⟨h₁, h₂⟩ := union_independent he (hd _ _) (hd _ _).symm
  exact front_back (hi h₁) (hj h₂)

end TopologyByExample.DendriteC2
