/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Projection

/-!
# A positive part of a promise

At a limiting position outside a small exceptional set, the part of the
promise containing the position has positive union. Each such neighbourhood
contains one patch from a countable local family relative to the limit set.
By compactness it works already relative to the closure for one request.
Only countably many choices occur, so a single patch and a single request
work for a positive part of the promise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L h θ T A P v u : ZFSet.{u}}

/-- Some fibre of a countable cover of a promise is a promise. -/
theorem Ideal.some_fibre (H : Ideal V I J) (hp : Promises V I J v P)
    (ha : A ∈ V) (hc : IsCountableIn V A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V R) (he : ∀ U ∈ P, ∃ a ∈ A, R a U) :
    ∃ a ∈ A, ∃ B, Promises V I J v B ∧ B ⊆ P ∧ ∀ U ∈ B, R a U := by
  obtain ⟨hv, hp, hs, hn⟩ := hp
  by_contra h
  have hd' : Definable2 V fun a W ↦ W = ZFSet.sUnion (ZFSet.sep (R a) P) := by
    simp only [eq_sUnion_iff, ZFSet.mem_sep, and_imp, and_assoc]
    zfdef [hd]
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable ha H.memJ hd' fun a haa ↦ by
    have hav := trans ha haa
    have hm : ZFSet.sep (R a) P ∈ V := sep_mem_of_definable (by zfdef [hd]) hp
    refine ⟨_, ?_, rfl⟩
    exact Classical.byContradiction fun he' ↦ h ⟨a, haa, _, ⟨hv, hm, fun _ h ↦
      hs (ZFSet.sep_subset h), he'⟩, ZFSet.sep_subset, fun _ hu ↦ (ZFSet.mem_sep.mp hu).2⟩
  refine hn (H.of_covered ((mem_basis H.mem).mpr ⟨_, hv, opens_sUnion H.mem hp hs⟩)
    ((mem_ctbl H.memJ).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
      isCountableIn_ran ha hc hf hff⟩) fun x hx ↦ ?_)
  obtain ⟨U, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
  obtain ⟨a, haa, hr⟩ := he U hu
  refine ZFSet.mem_sUnion.mpr ⟨_, (in_range hff).mpr ⟨_, haa, rfl⟩, ?_⟩
  rw [hh a haa]
  exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sep.mpr ⟨hu, hr⟩, hx⟩

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem through_limit (H : Ideal V I J) (ht : T ∈ V) (ha : Usable V I J K T)
    (hp : P ∈ promises V I J) (hk : P ∈ L) :
    ∃ u ∈ L, ∃ x ∈ limitSet V I J K h T u, Promises V I J u (through P x) := by
  obtain ⟨v, hvk, hv⟩ := S.target.support hp hk
  obtain ⟨W, hwk, hw, hb⟩ := S.target.cover_bad H hv hk
  obtain ⟨w, hk, hw', ho⟩ := S.target.small_support H hw hwk
  have hu := union_mem_finSubsetsIn H.mem hv.1 hw'
  have huk := union_model S.target.toModel hvk hk
  obtain ⟨x, hx⟩ := S.limit_nonempty H ht ha hu
  have hX := (mem_limitSet.mp hx).1
  exact ⟨_, huk, x, hx, hu, through_mem hv.2.1 (trans (tuples_mem H.mem) hX),
    fun _ h ↦ opens_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
      (hv.2.2.1 (mem_through.mp h).1),
    fun h ↦ S.limit_avoids H hu huk hw (opens_mono
      (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) ho) hwk hx (hb (mem_bad.mpr ⟨hX, h⟩))⟩

theorem prune (H : Ideal V I J) (ht : T ∈ V) (ha : Usable V I J K T)
    (hp : P ∈ promises V I J) (hk : P ∈ L) :
    ∃ r, Request V I J K r ∧ ∃ G ∈ basis V I, Usable V I J K (cut T h G) ∧
      ∃ B ∈ promises V I J, B ⊆ P ∧ ∀ U ∈ B, projected V I J K h (cut T h G) r ⊆ U := by
  obtain ⟨u, huk, x, hx, hp⟩ := S.through_limit H ht ha hp hk
  have hu := hp.1
  have huV := mem_of_mem_finSubsetsIn H.mem hu
  have hl := S.limit_mem ht huV
  have hX := tuples_mem H.mem
  have hO := opens_mem H.mem huV
  have hm : Definable2 V (fun y W ↦ y ∈ closure V I u W) := by
    simp only [mem_closure]
    zfdef
  obtain ⟨D, hd, he, hf⟩ := H.localFamily hu hl
    (subset_closure (fun _ h ↦ (mem_limitSet.mp h).1) hx)
  obtain ⟨hdV, hdo, hdc⟩ := (mem_ctbl hO).mp hd
  obtain ⟨G, hg, A, hA, hs, hh⟩ := H.some_fibre hp hdV hdc
    (R := fun G U ↦ ∀ y ∈ limitSet V I J K h T u, y ∈ closure V I u G → y ∈ U)
    (by zfdef [hm]) fun _ h ↦ hf _ (hp.2.2.1 h) (mem_through.mp h).2
  have hgc := closure_mem H.mem huV (((mem_opens H.mem).mp (hdo hg)).1)
  have hr := S.def_closed ht huV
  obtain ⟨r, hr, B, hb, hba, hb'⟩ := H.some_fibre hA S.source.requests_mem
    S.source.countable_requests (R := fun r U ↦ ∀ y ∈ closure V I u G,
      y ∈ closure V I u (projected V I J K h T r) → y ∈ U) (by zfdef [hr]) fun U hu' ↦
    (S.decreasing H ht huV).thin H.toSystem hu (hdo hg) (hA.2.2.1 hu') fun y hy h ↦
      hh U hu' y (mem_limitSet.mpr ⟨(mem_closure.mp hy).1, h⟩) hy
  obtain ⟨z, hz, hzg⟩ := he G hg
  have hreq := S.source.mem_requests.mp hr
  refine ⟨_, hreq, G, (mem_basis H.mem).mpr ⟨u, hu, hdo hg⟩, S.cut_usable H hu huk (hdo hg) hz hzg,
    B, (mem_promises H.mem).mpr ⟨_, hb⟩, fun _ h ↦ (mem_through.mp (hs (hba h))).1,
    fun U hU y hy ↦ hb' U hU y ?_ ?_⟩
  · obtain ⟨-, x, -, hx, rfl⟩ := ZFSet.mem_sep.mp hy
    exact subset_closure ((mem_opens H.mem).mp (hdo hg)).2.1 (mem_cut.mp (centre_mem hreq hx)).2
  · exact subset_closure sub_projected (projected_mono ZFSet.sep_subset .refl hy)

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
