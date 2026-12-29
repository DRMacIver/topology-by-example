/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Coding
public import TopologyByExample.Forcing.PointChains.Chains
import TopologyByExample.Forcing.ProperIteration.Guarded

/-!
# Copies of the forcing for one point family

The conditions of the copy carry a code of the original order. A model
containing the carrier can therefore recover the original order, its
parameters and the map. In particular all the chain masters constructed
for the original poset can be pulled back to the copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel PPointLimit ProperIteration NamedOrder RowHitting NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {K θ p q D : ZFSet.{u}}

/-- A coded copy of the forcing for a single family, at index `∅`. -/
structure Diagram {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) where
  /-- The table of points for the single coordinate. -/
  τ : ZFSet.{u}
  /-- The associated table of covers. -/
  φ : ZFSet.{u}
  /-- The maximal ideal used to form the point order. -/
  J : ZFSet.{u}
  /-- Index set for the listing of the order code. -/
  κ : ZFSet.{u}
  /-- A listing with transitive range containing the order code. -/
  s : ZFSet.{u}
  single : Single V {∅} τ φ J ∅
  κ_mem : κ ∈ V
  s_mem : s ∈ V
  lists : Lists κ s (code single.poset)
  carrier : Q.P = coded s κ
  copy : IsCopy Q single.poset (standsMap single.poset s κ)

namespace Diagram

variable (A : Diagram Q)

/-- The coding, independently of the type of point family. -/
abbrev coding : Coding Q A.single.poset :=
  ⟨A.κ, A.s, A.κ_mem, A.s_mem, A.lists, A.carrier, A.copy⟩

/-- The map to the original forcing. -/
abbrev π := standsMap A.single.poset A.s A.κ

/-- The point family. -/
abbrev points := sec V natPairs A.τ ∅

/-- All the parameters used to decode the order belong to the model. -/
structure Data (K : ZFSet.{u}) : Prop extends A.coding.Data K where
  pars : HasPars V {∅} A.τ A.φ A.J K

theorem data (hK : Model V θ K) (hP : Q.P ∈ K) : A.Data K := by
  have h := A.coding.data hK hP
  exact ⟨h, (pars_model hK A.single.poset.one_mem_P h.one).1⟩

theorem map_model (hK : Model V θ K) (hP : Q.P ∈ K) (hp : p ∈ Q.P) (hpK : p ∈ K) :
    apply A.π p ∈ K := A.coding.map_model hK hP hp hpK

include A in
theorem chainMasters : ChainMasters Q := by
  apply A.coding.chainMasters
  intro θ T p hT _ hP hL hp hpT
  obtain ⟨q, hq, hg⟩ := A.single.chain_master hT hP hL hp hpT
  exact ⟨q, hq, fun N hN ↦ (hg N hN).generic hq.mem_left⟩

include A in
theorem proper : IsPicIn V Q ∧ TotallyProper V Q :=
  A.coding.proper A.single.isPicIn A.single.totallyProper

/-- The image of a dense set, for making moves in the original order. -/
abbrev image (D : ZFSet.{u}) := A.coding.image D

theorem image_model (hK : Model V θ K) (hP : Q.P ∈ K) (hD : D ∈ K) : A.image D ∈ K :=
  A.coding.image_model hK hP hD

theorem image_dense (hd : Q.IsDense D) : A.single.poset.IsDense (A.image D) :=
  A.coding.image_dense hd

theorem preimage (hK : Model V θ K) (hP : Q.P ∈ K) (hD : D ∈ K) (hs : D ⊆ Q.P)
    (hq : q ∈ A.image D) (hqK : q ∈ K) : ∃ p ∈ D, p ∈ K ∧ apply A.π p = q :=
  A.coding.preimage hK hP hD hs hq hqK

end Diagram

/-- Either a forcing for one family or the trivial order. -/
@[expose] def Eligible (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  Nonempty (Diagram Q) ∨ ∀ p ∈ Q.P, p = ∅

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier}

theorem Eligible.chainMasters (h : Eligible N Q) : ChainMasters Q := by
  rcases h with h | h
  · exact (Classical.choice h).chainMasters
  · exact (trivial_stage h).1

theorem Eligible.proper (h : Eligible N Q) : IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q := by
  rcases h with h | h
  · exact (Classical.choice h).proper
  · exact (trivial_stage h).2

end TopologyByExample.Forcing.PointProduct.Single
