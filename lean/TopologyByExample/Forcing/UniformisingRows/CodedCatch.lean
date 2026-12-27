/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.UniformisingRows.ProductClass
import TopologyByExample.Forcing.PartitionForcing.Definability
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

open TransitiveModel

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
    (hF : d.F = finSubsetsIn V ZFSet.omega) {j T e H : ZFSet.{u}} (hj : j ∈ N)
    (hJ : IsJoin d j) (Q : ForcingPoset N) (hQ : HasCCC N Q) (hQP : Q.P = d.W) (hT : T ∈ N)
    (hI : I ∈ N) (hIc : IsCountableIn N (ZFSet.prod I d.F)) (hr : r ∈ N) (hEI : ∀ e ∈ E, e ⊆ I)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ Q.le → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hH : H ∈ V) (he : e ∈ N) (hL : CompatCoded H d.W Q.le e)
    (h : CatchesLabelled d.W d.Z d.F r E N) {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ d.W) :
    ∃ q ∈ d.W, ZFSet.pair q η₀ ∈ Q.le ∧
      (LabelCoversAt d.W d.W d.Z d.F r E Q.le T q ∨ LabelBoundsAt d.W d.W d.Z Q.le T q) := by
  by_cases hno : LabelBoundsAt d.W d.W d.Z Q.le T η₀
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
      zfdef) (prod_mem hI hFN) hWN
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
    zfdef) hWN hZN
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
    (hF : d.F = finSubsetsIn V ZFSet.omega) {j : ZFSet.{u}} (hj : j ∈ M.carrier)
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
  refine fun hα G hG ↦ catchesLabelled_extend_of_succ (ι := Unit) hd.Z hd.F hI hIc (fun _ ↦ hr)
    (fun _ ↦ hE) (fun _ ↦ hEI) (fun _ ↦ h) (fun β hβ hgood ih G hG _ ↦ ?_) α hα G hG ()
  have hK := res_generic (B.index_succ hβ) (B.index_lt hβ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
  have hβc := ih β (fun _ h ↦ h) (B.index_lt hβ) _ hK ()
  have htemp := catchesLabelled_succ_of_tempered hd hW hj hJ hFb hFs hI hr hE hEI hs hβ hgood hG hK
  rcases hB β hβ hgood _ hK with hc | ⟨e, he, hL⟩ | hS
  · exact htemp (.inl hc) hβc
  · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hccc := fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
    refine catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η hη ↦ ?_
    let Q := fsStagePoset M B.mem B.func (B.index_lt hβ) (name_mem hβ) hgood.1 hK
    have hQ : HasCCC (M.extend _ hK).carrier Q :=
      (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ) hgood.1 hccc).mp hgood.2 _ hK
    have := exists_covers_or_bounds_coded (hV.trans hMK) (h1.trans h1V) (hd.mono hMK)
      (hW.trans h1.symm) hZ hF (hMK hj) hJ Q hQ hW.symm hT (hMK hI) (hIc.in_larger_model hMK)
      (hMK hr) hEI hTd hH he (hW.symm ▸ hL) (hW.symm ▸ hβc) (hW.symm ▸ hη)
    rwa [hW] at this
  · exact htemp (.inr (.inr hS)) hβc

end Book

end TopologyByExample.Forcing
