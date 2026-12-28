/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.IterandCopy
public import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.FarRelationRows.RowsOfCopies
import TopologyByExample.Forcing.ProperIteration.Guarded

/-!
# Coded copies of orders in a chain of models

A submodel containing the carrier of a coded copy can recover the
original order, the map and the images of dense sets. Consequently
a simultaneous master in the original order pulls back to a
simultaneous master in the copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit ProperIteration NamedOrder RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q R : ForcingPoset V}
variable {K θ p q D : ZFSet.{u}}

/-- The data of a copy presented by a listing of the transitive closure. -/
structure Coding {V : Set ZFSet.{u}} [TransitiveModel V] (Q R : ForcingPoset V) where
  /-- Index set for the listing. -/
  κ : ZFSet.{u}
  /-- A listing with transitive range containing the code for `R`. -/
  s : ZFSet.{u}
  κ_mem : κ ∈ V
  s_mem : s ∈ V
  lists : Lists κ s (code R)
  carrier : Q.P = coded s κ
  copy : IsCopy Q R (standsMap R s κ)

namespace Coding

variable (A : Coding Q R)

/-- The map to the original forcing. -/
abbrev π := standsMap R A.s A.κ

/-- The parameters used to decode the order belong to the model. -/
structure Data (K : ZFSet.{u}) : Prop where
  index : A.κ ∈ K
  listing : A.s ∈ K
  code_mem : code R ∈ K
  one : R.one ∈ K
  map : A.π ∈ K
  conds : R.P ∈ K
  order : R.le ∈ K

theorem data (hK : Model V θ K) (hP : Q.P ∈ K) : A.Data K := by
  obtain ⟨h, H, hid⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  rw [A.carrier] at hP
  obtain ⟨hκ, hs, hc, ho, ⟨hπ, -⟩, ⟨hP, -⟩, hl, -⟩ :=
    PointProduct.FreeCopy.definable_copy_data A.κ_mem A.s_mem A.lists H hP (hid _ hP)
  exact ⟨hκ, hs, hc, ho, hπ, hP, hl⟩

theorem map_model (hK : Model V θ K) (hP : Q.P ∈ K) (hp : p ∈ Q.P) (hpK : p ∈ K) :
    apply A.π p ∈ K := by
  have h := A.data hK hP
  exact A.copy.map_mem_submodel hK h.map h.conds hp hpK

include A in
theorem chainMasters (hm : ChainMasters R) : ChainMasters Q := by
  intro θ T p hT hn hP _ hp hpT
  have h (N) (hN : N ∈ T) := A.data (hT.model N hN) (hP N hN)
  obtain ⟨q, hq, hg⟩ := hm hT hn (fun N hN ↦ (h N hN).conds)
    (fun N hN ↦ (h N hN).order) (A.copy.map_mem hp)
    fun N hN ↦ A.map_model (hT.model N hN) (hP N hN) hp (hpT N hN)
  obtain ⟨r, hr, he⟩ := A.copy.onto q hq.mem_left
  subst q
  refine ⟨r, (A.copy.le_iff r hr p hp).mpr hq, fun N hN ↦ ?_⟩
  exact A.copy.isNGenericIn (hT.model N hN) (h N hN).map (h N hN).conds hr (hg N hN)

include A in
theorem proper (hp : IsPicIn V R) (ht : TotallyProper V R) : IsPicIn V Q ∧ TotallyProper V Q := by
  have hd (θ K₁ K₂ h) (H : IsoPair V θ K₁ K₂ h) (_ : powersetIn V Q.P ∈ heredCardLtIn V θ)
      (hp : Q.P ∈ K₁) (_ : Q.le ∈ K₁) (hf : apply h Q.P = Q.P) (_ : apply h Q.le = Q.le) := by
    rw [A.carrier] at hp hf
    exact PointProduct.FreeCopy.definable_copy A.κ_mem A.s_mem A.lists H hp hf
  exact ⟨(A.copy.transfersPic hd).isPicIn hp,
    FarRelationRows.totallyProper_of_copy A.copy ht hd⟩

/-- The image of a dense set, for making moves in the original order. -/
@[expose] def image (D : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ ∃ d ∈ D, ZFSet.pair d q ∈ A.π) R.P

theorem image_model (hK : Model V θ K) (hP : Q.P ∈ K) (hD : D ∈ K) : A.image D ∈ K :=
  hK.sep (A.data hK hP).conds (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)) [D, A.π]
    (by simp [hD, (A.data hK hP).map]) fun _ _ ↦ Iff.rfl

theorem image_dense (hd : Q.IsDense D) : R.IsDense (A.image D) := by
  intro q hq
  obtain ⟨r, hr, rfl⟩ := A.copy.onto q hq
  obtain ⟨d, hd, hdr⟩ := hd r hr
  exact ⟨_, ZFSet.mem_sep.mpr ⟨A.copy.map_mem hdr.mem_left, d, hd,
    (A.copy.pair_iff hdr.mem_left).mpr rfl⟩, (A.copy.le_iff _ hdr.mem_left _ hr).mp hdr⟩

theorem preimage (hK : Model V θ K) (hP : Q.P ∈ K) (hD : D ∈ K) (hs : D ⊆ Q.P)
    (hq : q ∈ A.image D) (hqK : q ∈ K) : ∃ p ∈ D, p ∈ K ∧ apply A.π p = q := by
  obtain ⟨p, hpK, hpD, he⟩ := hK.witness hD (P := fun p ↦ ZFSet.pair p q ∈ A.π)
    (PureDelta0.pair_mem 0 1 2) [q, A.π] (by simp [hqK, (A.data hK hP).map])
      (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hq).2
  exact ⟨p, hpD, hpK, (A.copy.pair_iff (hs hpD)).mp he⟩

end Coding

/-- When no coded order was chosen, the trivial order has the required properties. -/
theorem trivial_stage (h : ∀ p ∈ Q.P, p = ∅) :
    ChainMasters Q ∧ IsPicIn V Q ∧ TotallyProper V Q := by
  have ht : TotallyProper V Q := totallyProper_of_subsingleton fun p hp q hq ↦
    (h p hp).trans (h q hq).symm
  refine ⟨?_, isPicIn_of_countable ht.isProperIn fun p hp ↦ ?_, ht⟩
  · intro θ T p hT _ _ _ hp hpT
    refine ⟨p, .refl hp, fun K hK ↦ ⟨hp, fun D _ _ hd r hr ↦ ?_⟩⟩
    obtain ⟨q, hq, hl⟩ := hd p hp
    obtain rfl : p = q := (h p hp).trans (h q hl.mem_left).symm
    exact ⟨p, ZFSet.mem_inter.mpr ⟨hq, hpT K hK⟩, r, hr.mem_left, .refl hr.mem_left, hr⟩
  · rw [h _ hp]
    exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

end TopologyByExample.Forcing.NoNewReals
