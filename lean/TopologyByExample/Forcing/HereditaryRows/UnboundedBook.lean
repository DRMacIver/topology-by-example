/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.RandomTreeIteration.Runs
public import TopologyByExample.Forcing.HereditaryRows.CopyLabels
import all TopologyByExample.Forcing.CanjarQSet.Iteration
import all TopologyByExample.Forcing.RandomTreeIteration.Labels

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
  have hIF := prod_mem hI hF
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
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hEI {k : ZFSet.{u}} : ∀ e ∈ starts M.carrier k, e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
    fun e he ↦ subset_of_mem_starts he
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier,
        C ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F → C ∈ (M.extend _ hK).carrier) :
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A Z F := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact hfrom hα hG fun k hk ↦ (hto _ hK (ih β hβ _ _ hK) hk).of_no_new
      (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ) (B.subset_of_mem hα hβ) hK hG
        rfl) (hMK hW1) (hMK hZ) (hMK hF) (hMK hI) (hMK hA) (hMK (starts_mem hk)) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact hfrom hα hG fun k hk ↦ (h.catches hinc hW1 hZ hF h0 hA hk).of_no_new hMG hW1 hZ hF
      hI hA (starts_mem hk) hEI fun C hC hCI ↦ no_new_zero hG hIF hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ hgood _ hK with hS | hS
      · rcases hS hβc with hS | hS
        · exact hfrom hα hG fun k hk ↦ catchesLabelled_succ hZ hF hβ hgood hG hK (hMK hA)
            (hMK (starts_mem hk)) (hS k hk)
        · exact unbounded_succ hZ hF hA hβ hgood hG hK hS
      · exact hnn β hm hK fun C hC hCI ↦ no_new_settles hβ hgood hG hK hIF hS hC hCI
    · exact hnn β hm hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hIF hC hCI
  · refine hfrom hα hG fun k hk ↦ ?_
    by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hFc
        (code_mem (hMG hW1) (hMG hZ) (hMG hF) (hMG hI) (hMG hA) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (hto _ hK (ih β hβ _ _ hK) hk).of_code (hMK hW1) (hMK hZ) (hMK hF) (hMK hI)
        (hMK hA) (hMK (starts_mem hk)) hEI hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hZ hα h0 hlim hK hKc hKα hcof hG
        fun β hβ hK ↦ hto _ hK (ih β hβ _ _ hK) hk

end TopologyByExample.Forcing.Book
