/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import all TopologyByExample.Forcing.RandomTreeIteration.Labels
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.TowerAutomorphisms.CatchStep

/-!
# The iteration of tower forcings keeps catching families of sets

If the rows of a relation catch a family with spines in the ground model, with labels, then they do
so in the extension by each stage of the iteration of tower forcings.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

/-- If the rows of `r` catch a family `E` with spines in the ground model, with labels, then they do
so in the extension by each stage of the iteration of tower forcings. -/
theorem catchesLabelled_tower {D : Code.{u}} {M : CTM.{u}} {B : Book M} (ok : D.Ok M.carrier)
    (hD : D.Full M.carrier) (ht : IsTower D B) {I r E Z F : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hF : F ∈ M.carrier) (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier (ZFSet.prod I F))
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (hs : Spined M.carrier (aleph1In M.carrier) I r E)
    (h : CatchesLabelled (aleph1In M.carrier) Z F r E M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hW1 := aleph1In_mem (M := M.carrier)
  have hIF := prod_mem hI hF
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact h.of_no_new hMG hW1 hZ hF hI hr hE hEI fun C hC hCI ↦ Book.no_new_zero hG hIF hC hCI
  · refine catchesLabelled_tower_succ ok hD ht hβ hZ hF hFb hFs hr hE hs
      (fun γ hγ hγβ K hK ↦ ih γ ?_ hγ K hK) hG
    rcases (B.index_ordinal hγ).mem_trichotomous (B.index_ordinal (B.index_lt hβ)) with h' | h' | h'
    exacts [ZFSet.mem_insert_of_mem _ h', h' ▸ ZFSet.mem_insert _ _,
      (ZFSet.mem_irrefl _ (hγβ h')).elim]
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := Book.no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hIc
        (code_mem (hMG hW1) (hMG hZ) (hMG hF) (hMG hI) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hZ) (hMK hF) (hMK hI) (hMK hr) (hMK hE) hEI
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact Book.catchesLabelled_limit hZ hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦
        ih β hβ _ _ hK

end TopologyByExample.Forcing.Tower
