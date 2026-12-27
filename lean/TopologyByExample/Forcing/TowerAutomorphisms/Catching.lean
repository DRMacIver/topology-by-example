/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.QSetIteration.Preserve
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
      CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier :=
  fun hα G hG ↦ Book.catchesLabelled_extend_of_succ (ι := Unit) hZ hF hI hIc (fun _ ↦ hr)
    (fun _ ↦ hE) (fun _ ↦ hEI) (fun _ ↦ h) (fun _ hβ _ ih _ hG _ ↦
      catchesLabelled_tower_succ ok hD ht hβ hZ hF hFb hFs hr hE hs
        (fun γ hγ hγβ K hK ↦ ih γ hγβ hγ K hK ()) hG) α hα G hG ()

end TopologyByExample.Forcing.Tower
