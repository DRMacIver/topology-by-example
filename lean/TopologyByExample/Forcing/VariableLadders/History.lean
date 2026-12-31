/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Elementary

/-!
# Finite beginnings of a variable ladder

A beginning records the pairs of lower tips and thresholds.
The tips increase strictly, so this finite set retains their order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {e i j s t θ K : ZFSet.{u}}

/-- The possible finite sets of tip and threshold pairs below a given ordinal. -/
def beginnings (V : Set ZFSet.{u}) [TransitiveModel V] (e : ZFSet.{u}) : ZFSet.{u} :=
  finSubsetsIn V (ZFSet.prod e ZFSet.omega)

theorem beginnings_mem (he : e ∈ V) : beginnings V e ∈ V :=
  finSubsetsIn_mem (prod_mem he omega_mem)

theorem beginnings_mono (he : e ∈ aleph1In V) :
    beginnings V e ⊆ beginnings V (aleph1In V) := by
  intro s hs
  have hm := prod_mem (trans aleph1In_mem he) omega_mem
  refine mem_finSubsetsIn_of_finite (prod_mem aleph1In_mem omega_mem)
    (finite_of_mem_finSubsetsIn hm hs) fun z hz ↦ ?_
  obtain ⟨x, hx, i, hi, rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn hm hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.subset_of_mem he hx, hi⟩

/-- A bounded description of the image of an initial segment. -/
def ImageOf (f : ZFSet.{u} → ZFSet.{u}) (i s : ZFSet.{u}) : Prop :=
  (∀ j ∈ i, f j ∈ s) ∧ ∀ z ∈ s, ∃ j ∈ i, z = f j

theorem ImageOf.mem {f : ZFSet.{u} → ZFSet.{u}} (h : ImageOf f i s) {z : ZFSet.{u}} :
    z ∈ s ↔ ∃ j ∈ i, z = f j := by
  refine ⟨h.2 _, ?_⟩
  rintro ⟨j, hj, rfl⟩
  exact h.1 _ hj

theorem ImageOf.unique {f : ZFSet.{u} → ZFSet.{u}} (h : ImageOf f i s)
    (h' : ImageOf f i t) : s = t := ZFSet.ext fun _ ↦ h.mem.trans h'.mem.symm

theorem ImageOf.empty (f : ZFSet.{u} → ZFSet.{u}) : ImageOf f ∅ ∅ :=
  ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem ImageOf.succ {f : ZFSet.{u} → ZFSet.{u}} (h : ImageOf f i s) :
    ImageOf f (insert i i) (insert (f i) s) := by
  constructor
  · intro j hj
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (h.1 _ hj)]
  intro z hz
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · exact ⟨_, ZFSet.mem_insert _ _, rfl⟩
  obtain ⟨j, hj, rfl⟩ := h.2 _ hz
  exact ⟨_, ZFSet.mem_insert_of_mem _ hj, rfl⟩

namespace Edges

/-- The pairs strictly preceding position i. -/
def past (D : Edges.{u}) (e i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ j ∈ i, z = ZFSet.pair (D.tip e j) (D.cut e j)) (ZFSet.prod e ZFSet.omega)

theorem Valid.past_image (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) :
    ImageOf (fun j ↦ ZFSet.pair (D.tip e j) (D.cut e j)) i (D.past e i) := by
  refine ⟨fun j hj ↦ ?_, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩
  have hj' := isOrdinal_omega.subset_of_mem hi hj
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨h.tip_lt he hj', h.cut_nat he hj'⟩, _, hj, rfl⟩

theorem Valid.past_finite (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) :
    {z | z ∈ D.past e i}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  refine ((finite_zfNat n).image (fun j ↦ ZFSet.pair (D.tip e j) (D.cut e j))).subset ?_
  intro z hz
  obtain ⟨j, hj, rfl⟩ := (h.past_image he (zfNat_mem_omega n)).2 _ hz
  exact ⟨j, hj, rfl⟩

theorem Valid.past_mem (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) :
    D.past e i ∈ beginnings V e :=
  mem_finSubsetsIn_of_finite (prod_mem (trans aleph1In_mem (h.sub he)) omega_mem)
    (h.past_finite he hi) ZFSet.sep_subset

end Edges

theorem beginning_in_model (hK : Model V θ K) (hx : t ∈ K)
    (hs : s ∈ beginnings V (Model.height V K)) : s ∈ K := by
  have hm := prod_mem (trans aleph1In_mem hK.height_mem) omega_mem
  refine hK.finite_mem hx (finite_of_mem_finSubsetsIn hm hs) fun z hz ↦ ?_
  obtain ⟨x, hxe, i, hi, rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn hm hs hz)
  exact hK.pair (ZFSet.mem_inter.mp hxe).1
    (hK.countable_subset (hK.omega_mem hx) isCountableIn_omega hi)

end TopologyByExample.Forcing.VariableLadders
