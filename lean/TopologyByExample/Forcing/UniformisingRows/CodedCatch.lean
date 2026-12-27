/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.UniformisingRows.ProductClass
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.UniformisingRows.CodedStep

/-!
# Coded iterands keep families of sets caught with labels

Let `V` be an inner model of `M` with the same `ω₁`. We consider finite support iterations over `M`
in which each iterand has a clustered colouring, or has a compatibility relation which is coded by a
relation on `ω₁` in `V`, or settles all questions in a countable set. If the rows of a relation of
`M` catch a family of sets with labels, where the labels are the sets of natural numbers of `V`,
then they do so in all extensions by the stages of the iteration.

A coded iterand is only required to be ccc, and it need not be `σ`-centred. For a name of a set of
pairs and a question `(i, O)`, consider the conditions which force that no row of an index with
label in the neighbourhood `O` contains `i`. By the countable chain condition there is a countable
ordinal `α` such that each of these conditions, for each of the countably many questions, is
compatible with one below `α`. The set of the ordinals below `α` which are not compatible with a
given condition is essentially a set of natural numbers of `V`, and we join it to the label.

* `Book.catchesLabelled_extend_coded`: the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

variable {d : EscapeData.{u}} {I r E : ZFSet.{u}}

/-- The condition `ζ` forces that no row of an index with label in the neighbourhood `O` contains
`i`, where `z` is the pair `(i, O)`. -/
private def Omits (W Z F I r R T z ζ : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ O ∈ F, z = ZFSet.pair i O → ∀ ρ ∈ W, ZFSet.pair ρ ζ ∈ R → ∀ ξ ∈ W, ∀ y ∈ Z,
    ZFSet.pair ρ (ZFSet.pair ξ y) ∈ T → ZFSet.pair ξ i ∈ r → ¬ ∀ n ∈ O, n ∉ y

/-- For a ccc poset which is coded in an inner model, densely many conditions decide the name in one
of the two ways. -/
private theorem exists_covers_or_bounds_coded {V N : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel N] (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V) (hd : d.In N)
    (hW : d.W = aleph1In N) (hZ : d.Z = powersetIn V ZFSet.omega)
    (hF : d.F = b3FinSubsetsIn V ZFSet.omega) {j T e H : ZFSet.{u}} (hj : j ∈ N)
    (hJ : IsJoin d j) (Q : ForcingPoset N) (hQ : HasCCC N Q) (hQP : Q.P = d.W) (hT : T ∈ N)
    (hI : I ∈ N) (hIc : IsCountableIn N (ZFSet.prod I d.F)) (hr : r ∈ N) (hEI : ∀ e ∈ E, e ⊆ I)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ Q.le → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hH : H ∈ V) (he : e ∈ N) (hL : CompatCoded H d.W Q.le e)
    (h : CatchesLabelled d.W d.Z d.F r E N) {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ d.W) :
    ∃ q ∈ d.W, ZFSet.pair q η₀ ∈ Q.le ∧
      (LabelCoversAt d.W d.Z d.F r E Q.le T q ∨ LabelBoundsAt d.W d.Z Q.le T q) := by
  by_cases hno : LabelBoundsAt d.W d.Z Q.le T η₀
  · exact ⟨η₀, hη₀, Q.le_refl _ (hQP ▸ hη₀), .inr hno⟩
  have hWN := hd.W
  have hZN := hd.Z
  have hFN := hd.F
  have hRN := Q.le_mem
  have hηN := trans hWN hη₀
  have hWV : d.W = aleph1In V := hW.trans h1
  -- Countably many conditions which answer the questions, and the labels for them.
  have hS : ZFSet.pairSep (Omits d.W d.Z d.F I r Q.le T) (ZFSet.prod I d.F) d.W ∈ N :=
    pairSep_mem (by
      unfold Definable2 Omits
      definable_terms) (prod_mem hI hFN) hWN
  obtain ⟨α, hα, hαS⟩ := exists_small_predense Q hQ (hQP.trans hW) (prod_mem hI hFN) hIc hS
  obtain ⟨a, haH, hac⟩ := hL.compat
  obtain ⟨l, hl, hlf, hlσ⟩ := exists_label hVN h1 he (hWV ▸ hL.func) (trans hH haH) (R := Q.le)
    (by rw [← hWV]; exact hac) (h1 ▸ hα)
  rw [← hWV, ← hZ] at hlf
  rw [← hWV] at hlσ
  let A := ZFSet.pairSep (fun ξ w ↦ ∃ z ∈ d.W, ∃ y ∈ d.Z, ∃ v ∈ d.Z,
    ZFSet.pair z η₀ ∈ Q.le ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair z v ∈ l ∧
      ZFSet.pair (ZFSet.pair y v) w ∈ j) d.W d.Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hWN hZN
  obtain ⟨η, w, hηw, e', he', hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      by_contra! hb
      refine hno ⟨β, hβ, fun z hz hzη ξ hξ y hy hzT hβξ ↦ ?_⟩
      obtain ⟨v, hv, -⟩ := hlf.2 z hz
      have hvZ := (ZFSet.pair_mem_prod.mp (hlf.1 hv)).2
      obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr ⟨hy, hvZ⟩)
      exact hb ξ w (pair_mem_pairSep.mpr ⟨hξ, (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2,
        z, hz, y, hy, v, hvZ, hzη, hzT, hv, hw⟩) hβξ
  obtain ⟨hη, -, q, hq, y, hy, v, hv, hqη, hqT, hqv, hw⟩ := pair_mem_pairSep.mp hηw
  refine ⟨q, hq, hqη, .inl ⟨η, hη, y, hy, hqT, e', he', fun O hO ha i hi q' hq' hle ↦ ?_⟩⟩
  by_contra hcon
  have hiI := hEI e' he' hi
  -- If `q'` omits `i`, then it is compatible with a condition `σ` below `α` which does so.
  obtain ⟨σ, hσ, hσS, ρ₀, hρ₀, hρ₀q, hρ₀σ⟩ := hαS _ (ZFSet.pair_mem_prod.mpr ⟨hiI, hO⟩) q'
    (hQP ▸ hq') (pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hiI, hO⟩, hq',
      fun i₁ _ O₁ _ heq ρ hρ hρq ξ hξ y' hy' hρT hri ha' ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact hcon ⟨ρ, hρ, hρq, ξ, hξ, y', hy', hρT, hri, ha'⟩⟩)
  obtain ⟨-, -, hσo⟩ := pair_mem_pairSep.mp hσS
  obtain ⟨m, hm, hmσ⟩ := hlσ σ hσ
  have hmv : m ∉ v := (hmσ q hq v hqv).mpr ⟨ρ₀, hQP ▸ hρ₀, Q.le_trans hρ₀q hle, hρ₀σ⟩
  have hmF : ({m} : ZFSet.{u}) ∈ d.F := by
    rw [hF, mem_finSubsetsIn_iff omega_mem]
    refine ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hm, ?_⟩
    simp
  obtain ⟨U, hU, hUw, hUr⟩ := hJ.refine y v w hw O hO _ hmF ha
    fun n hn ↦ ZFSet.mem_singleton.mp hn ▸ hmv
  obtain ⟨ξ, w', hξw, hri, hUw'⟩ := hcov U hU hUw i hi
  obtain ⟨hξ, -, z, hz, y', hy', v', -, -, hzT, hzv, hw'⟩ := pair_mem_pairSep.mp hξw
  obtain ⟨hOy, hmv'⟩ := hUr y' v' w' hw' hUw'
  obtain ⟨ρ, hρ, hρz, hρσ⟩ := (hmσ z hz v' hzv).mp (hmv' m (ZFSet.mem_singleton.mpr rfl))
  exact hσo i hiI O hO rfl ρ hρ hρσ ξ hξ y' hy' (hTd _ _ _ hρz hzT) hri hOy

namespace Book

variable {M : CTM.{u}} {B : Book M}

/-- Suppose that every iterand has a clustered colouring, or is coded in an inner model `V`, or
settles all relations with values in a countable set. If the rows of `r` catch a family `E` with
spines in the ground model, with labels in `V`, then they do so in the extension by each stage. -/
theorem catchesLabelled_extend_coded {V : Set ZFSet.{u}} [TransitiveModel V] (hV : V ⊆ M.carrier)
    (h1V : aleph1In M.carrier = aleph1In V) (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (hZ : d.Z = powersetIn V ZFSet.omega)
    (hF : d.F = b3FinSubsetsIn V ZFSet.omega) {j : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hJ : IsJoin d j) (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) {H : ZFSet.{u}} (hH : H ∈ V)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier (ZFSet.prod I d.F))
    (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        (∃ c ∈ (M.extend _ hK).carrier,
          Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
        (∃ e ∈ (M.extend _ hK).carrier, CompatCoded H (aleph1In M.carrier) (B.rel hβ K) e) ∨
        Settles (M.extend _ hK).carrier (aleph1In M.carrier) (ZFSet.prod I d.F) (B.rel hβ K))
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (hs : Spined M.carrier (aleph1In M.carrier) I r E)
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
  · exact h.of_no_new hMG hW1 hd.Z hd.F hI hr hE hEI fun C hC hCI ↦ no_new_zero hG hIF hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hccc := fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ hccc hK
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ hgood _ hK with ⟨c, hc, hcol⟩ | ⟨e, he, hL⟩ | hS
      · have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
          fsEvalRel_mem_ext hMK (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
        obtain ⟨hrefl, -, htr⟩ :=
          (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ)).mp hgood.1 _ hK
        exact catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η hη ↦
          hcol.exists_covers_or_bounds h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs hrefl htr hTd
            (hs.mono hMK) hβc hη
      · refine catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE)
          fun T hT hTd η hη ↦ ?_
        let Q := fsStagePoset M B.mem B.func (B.index_lt hβ) (name_mem hβ) hgood.1 hK
        have hQ : HasCCC (M.extend _ hK).carrier Q :=
          (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ) hgood.1 hccc).mp hgood.2 _
            hK
        have := exists_covers_or_bounds_coded (hV.trans hMK) (h1.trans h1V) (hd.mono hMK)
          (hW.trans h1.symm) hZ hF (hMK hj) hJ Q hQ hW.symm hT (hMK hI)
          (hIc.in_larger_model hMK) (hMK hr) hEI hTd hH he (hW.symm ▸ hL) (hW.symm ▸ hβc)
          (hW.symm ▸ hη)
        rwa [hW] at this
      · exact hnn β hm hK fun C hC hCI ↦ no_new_settles hβ hgood hG hK hIF hS hC hCI
    · exact hnn β hm hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hIF hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hIc
        (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hI) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr) (hMK hE) hEI
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hd.Z hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦ ih β hβ _ _ hK

end Book

end TopologyByExample.Forcing
