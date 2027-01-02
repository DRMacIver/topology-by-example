/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.GerlitsNagy
public import TopologyByExample.Theorems.Transversal.Towers.Transition
public import TopologyByExample.Theorems.AlphaBranch.DeleteMap
import all TopologyByExample.Theorems.AlphaBranch.TowerQuotient

/-!
# A convergent-sequence quotient at the size of a generalized tower

The compactum on the tower with the finite supports maps onto the one
on the tower alone by collapsing the finite-support tips together with
infinity. Both compacta have rank three and the size of the tower.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open PsiPartitions ScaleSets SelectionPrinciples

variable {X : Set (ℕ → ℕ)}

/-- With or without the finite supports, the punctured space, compactum
and first derivative have the size of the tower. The second derivative
consists only of infinity and the third is empty. -/
theorem generalized_tower_size (h : GeneralizedTower X) :
    let Y := rangeCode '' X
    let L := ScaleSets.finiteSupport ∪ Y
    ∀ T ∈ ({L, Y} : Set (Set Bits)),
      let K := (branches T).compactum
      #T = #X ∧ #(branches T).Space = #X ∧ #K = #X ∧
        #(cbDerivedSet (univ : Set K)) = #X ∧
        cbDerivedSetIter 2 (univ : Set K) = {∞} ∧ cbDerivedSetIter 3 (univ : Set K) = ∅ := by
  intro Y L T ht
  have he : #T = #X := by
    rcases ht with rfl | ht
    · exact h.cardinal_labels
    rw [mem_singleton_iff.mp ht]
    exact h.cardinal_codes
  have hx := aleph0_lt_aleph_one.le.trans h.1
  have : Infinite T := aleph0_le_mk_iff.mp (hx.trans he.ge)
  let A := branches T
  have hs := A.cardinality_infinite.trans he
  refine ⟨he, hs, ?_, A.first_cardinality.trans he, A.second_derivative, (profile T).2.2.2.2.1⟩
  change #(Option A.Space) = #X
  rw [mk_option, hs]
  exact add_eq_left hx (one_le_aleph0.trans hx)

/-- The compacta before and after deleting the finite supports lie in the
second and third α-gaps respectively. The closed quotient fixes all nodes
and surviving tips. Its only nonsingleton fibre is a convergent sequence. -/
theorem generalized_tower_quotient (h : GeneralizedTower X) :
    let Y := rangeCode '' X
    let L := ScaleSets.finiteSupport ∪ Y
    #L = #X ∧ #Y = #X ∧ GerlitsNagy L ∧
      ¬PseudonormalSpace (branches L).Space ∧ PseudonormalSpace (branches Y).Space ∧
      Space .two (branches L).compactum ∧ ¬Space .half (branches L).compactum ∧
      Space .three (branches Y).compactum ∧ ¬Space .two (branches Y).compactum ∧
      ∃ q : (branches L).compactum → (branches Y).compactum,
        Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
        (∀ n, q ↑((branches L).pt n) = ↑((branches Y).pt n)) ∧
        (∀ y : Y, q ((branches L).compactTip ⟨y, .inr y.property⟩) =
          (branches Y).compactTip y) ∧
        (∀ x : L, x.val ∈ ScaleSets.finiteSupport → q ((branches L).compactTip x) = ∞) ∧
        (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
        Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) := by
  let Y := rangeCode '' X
  let L := ScaleSets.finiteSupport ∪ Y
  have he : L \ Y = ScaleSets.finiteSupport := by
    refine Subset.antisymm (fun _ hx ↦ hx.1.resolve_right hx.2) ?_
    intro y hy
    refine ⟨.inl hy, ?_⟩
    rintro ⟨x, hx, rfl⟩
    exact rangeCode_notMem_finiteSupport (h.2.1 x hx) hy
  have hs : Y ⊆ L := subset_union_right
  obtain ⟨q, hc, hq, ho, hi, hn, ht, hd, hy, hf⟩ :=
    quotient_by_deletion hs (he.symm ▸ countable_finiteSupport) (he.symm ▸ infinite_finiteSupport)
  obtain ⟨-, hp, hp', h₂, hh, h₃, hm⟩ := generalized_tower_transition h
  exact ⟨h.cardinal_labels, h.cardinal_codes, h.gerlitsNagy, hp, hp', h₂, hh, h₃, hm,
    q, hc, hq, ho, hi, hn, ht, fun x hx ↦ hd x (he.symm.subset hx).2, hy, hf⟩

end TopologyByExample.Alpha.Branch
