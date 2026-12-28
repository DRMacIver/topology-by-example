/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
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

open TransitiveModel Tower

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
  refine fun hα G hG ↦ Book.catchesLabelled_extend_of_succ (ι := Unit) hd.Z hd.F hI hIc
    (fun _ ↦ hr) (fun _ ↦ hE) (fun _ ↦ hEI) (fun _ ↦ h) (fun β hβ hgood ih G hG _ ↦ ?_) α hα G hG ()
  by_cases hT : β ∈ D.T
  · exact catchesLabelled_tower_succ ok hD ht hβ hT hd.Z hd.F hFb hFs hr hE hs
      (fun γ hγ hγβ K hK ↦ ih γ hγβ hγ K hK ()) hG
  · have hK := Book.res_generic (B.index_succ hβ) (B.index_lt hβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    exact Book.catchesLabelled_succ_of_tempered hd hW hj hJ hFb hFs hI hr hE hEI hs hβ hgood hG hK
      (hB β hβ hT hgood _ hK) (ih β (fun _ h ↦ h) (B.index_lt hβ) _ hK ())

end TopologyByExample.Forcing.MixedTower
