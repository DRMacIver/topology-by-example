/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.HereditaryRows.CopyLabels
import TopologyByExample.Forcing.CanjarQSet.Iteration

/-!
# Iterations which keep a family unbounded with labels

An increasing family of functions which is unbounded with labels stays so in a finite support
iteration if each stage keeps catching with labels for the sets of large pairs in one column, or
keeps the family unbounded with labels, or settles the relations with values in a countable set.

* `Book.KeptUnbounded`: this condition on the stages.
* `Book.labelledUnbounded_extend`: the family stays unbounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel CanjarIteration CanjarQSet

variable {M : CTM.{u}} {B : Book M} {A Z F : ZFSet.{u}}

/-- Each stage keeps the family `A` unbounded with labels, for one of two reasons, or it settles the
relations with values in a given set. -/
@[expose] def KeptUnbounded (B : Book M) (A Z F : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A Z F →
        (∀ k ∈ ZFSet.omega.{u}, KeepsLabels (M.extend _ hK).carrier (aleph1In M.carrier) Z F
          (B.rel hβ K) A (starts M.carrier k)) ∨
        Keep (M.extend _ hK).carrier (aleph1In M.carrier) A Z F (B.rel hβ K)) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier)
        (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) (B.rel hβ K)

/-- An increasing family which is unbounded with labels in the ground model is so in the extension
by each stage. -/
theorem labelledUnbounded_extend (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier) (h0 : ∅ ∈ F)
    (hFc : IsCountableIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F))
    (hA : A ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) A) (hB : B.KeptUnbounded A Z F)
    (h : LabelledUnbounded M.carrier (aleph1In M.carrier) A Z F) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A Z F := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW1 := aleph1In_mem (M := M.carrier)
  have hI := prod_mem hω hω
  -- the two forms of the property are equivalent
  have hto {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
      (h : LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A Z F)
      {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : CatchesLabelled (aleph1In M.carrier) Z F A
        (starts M.carrier k) (M.extend _ hG).carrier := by
    have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    exact h.catches hinc (hMG hW1) (hMG hZ) (hMG hF) h0 (hMG hA) hk
  have hfrom {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
      (h : ∀ k ∈ ZFSet.omega.{u}, CatchesLabelled (aleph1In M.carrier) Z F A
        (starts M.carrier k) (M.extend _ hG).carrier) :
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A Z F := by
    have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG
    rw [← h1] at h ⊢
    exact .of_catches (hMG hZ) (hMG hF) (hMG hA) h
  refine fun hα G hG ↦ hfrom hα hG fun k hk ↦ catchesLabelled_extend_of_succ
    (ι := {k // k ∈ ZFSet.omega.{u}}) (E := fun k ↦ starts M.carrier k) hZ hF hI hFc (fun _ ↦ hA)
    (fun k ↦ starts_mem k.property) (fun _ _ he ↦ subset_of_mem_starts he)
    (fun k ↦ h.catches hinc hW1 hZ hF h0 hA k.property) (fun β hβ hgood ih G hG k ↦ ?_) α hα G hG
    ⟨k, hk⟩
  have hK := res_generic (B.index_succ hβ) (B.index_lt hβ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hβc := ih β (fun _ h ↦ h) (B.index_lt hβ) _ hK
  rcases hB β hβ hgood _ hK with hS | hS
  · rcases hS (hfrom _ hK fun k hk ↦ hβc ⟨k, hk⟩) with hS | hS
    · exact catchesLabelled_succ hZ hF hβ hgood hG hK (hMK hA) (hMK (starts_mem k.property))
        (hS k k.property)
    · exact hto _ hG (unbounded_succ hZ hF hA hβ hgood hG hK hS) k.property
  · exact catchesLabelled_succ_of_settles hZ hF hI (fun _ he ↦ subset_of_mem_starts he) hβ hgood hG
      hK (hMK hA) (hMK (starts_mem k.property)) hS (hβc k)

end TopologyByExample.Forcing.Book
