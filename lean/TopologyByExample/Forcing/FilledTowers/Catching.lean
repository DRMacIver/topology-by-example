/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import all TopologyByExample.Forcing.RandomTreeIteration.Labels
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.FilledTowers.CatchStep

/-!
# Iterations with tower forcings keep catching families of sets

Consider an iteration with tower forcings at the stages in `D.T`, whose other stages have a
clustered colouring, or a linked colouring with labels, or add no reals. If the rows of a relation
catch a family with spines in the ground model, with labels, then they do so in the extension by
each stage of the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CanjarIteration Tower

/-- The relation used at every stage outside `D.T` has a clustered colouring, or a linked colouring
with labels, or settles relations with values in `I`. -/
@[expose] def TemperedAt (D : Code.{u}) {M : CTM.{u}} (B : Book M) (d : EscapeData.{u})
    (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier,
        Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
      (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
        Linked d (B.rel hβ K) c e) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the ground model, with labels, then they do
so in the extension by each stage of the iteration. -/
theorem catchesLabelled_extend {D : Code.{u}} {M : CTM.{u}} {B : Book M} (ok : D.Ok M.carrier)
    (hD : D.Full M.carrier) (ht : IsTower D B) {I r E : ZFSet.{u}} {d : EscapeData.{u}}
    (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier (ZFSet.prod I d.F))
    (hB : TemperedAt D B d (ZFSet.prod I d.F)) (hr : r ∈ M.carrier) (hE : E ∈ M.carrier)
    (hEI : ∀ e ∈ E, e ⊆ I) (hs : Spined M.carrier (aleph1In M.carrier) I r E)
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hW1 := aleph1In_mem (M := M.carrier)
  have hIF := prod_mem hI hd.F
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  -- No new subsets of `I × F` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ ZFSet.prod I d.F → C ∈ (M.extend _ hK).carrier) :
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih β hβ _ _ hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr)
        (hMK hE) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact h.of_no_new hMG hW1 hd.Z hd.F hI hr hE hEI fun C hC hCI ↦ Book.no_new_zero hG hIF hC hCI
  · have hK := Book.res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hT : β ∈ D.T
    · refine catchesLabelled_tower_succ ok hD ht hβ hT hd.Z hd.F hFb hFs hr hE hs
        (fun γ hγ hγβ K hK ↦ ih γ ?_ hγ K hK) hG
      rcases (B.index_ordinal hγ).mem_trichotomous (B.index_ordinal (B.index_lt hβ)) with h | h | h
      exacts [ZFSet.mem_insert_of_mem _ h, h ▸ hm, (ZFSet.mem_irrefl _ (hγβ h)).elim]
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
      have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
        fsEvalRel_mem_ext hMK (Book.name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
      obtain ⟨hrefl, -, htr⟩ :=
        (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ)).mp hgood.1 _ hK
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ hT hgood _ hK with ⟨c, hc, hcol⟩ | ⟨c, hc, e, he, hL⟩ | hS
      · exact Book.catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η
          hη ↦ hcol.exists_covers_or_bounds h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs hrefl htr
            hTd (hs.mono hMK) hβc hη
      · refine Book.catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE)
          fun T hT hTd η hη ↦ ?_
        have := hL.exists_covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hMK hj) hJ hR hT hc he
          (hW.symm ▸ hrefl) hTd (hW.symm ▸ hβc) (hW.symm ▸ hη)
        rwa [hW] at this
      · exact hnn β hm hK fun C hC hCI ↦ Book.no_new_settles hβ hgood hG hK hIF hS hC hCI
    · exact hnn β hm hK fun C hC hCI ↦ Book.no_new_bad hβ hgood hG hK hIF hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := Book.no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hIc
        (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hI) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr) (hMK hE) hEI
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact Book.catchesLabelled_limit hd.Z hα h0 hlim hK hKc hKα hcof hG
        fun β hβ hK ↦ ih β hβ _ _ hK

end TopologyByExample.Forcing.MixedTower
