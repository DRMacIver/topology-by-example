/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Family
public import TopologyByExample.Forcing.FreeQSet.Reads
public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
import TopologyByExample.Forcing.Boolean.Elementary.Relations
import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Low rows in the lifted elementary model

Use one approximation to the check-name function on the binary grid. It turns
the decision table at an index in the model into a name for that row in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T x ξ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A binary sequence read from ground parameters in the submodel belongs to its
generic extension. -/
theorem Reads.low (h : Reads T (genericSet P G) ξ x)
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hg : IsGeneric P G) (hk : ForcingModel P θ K) (ht : T ∈ K) (hξ : ξ ∈ K) :
    x ∈ genericSubmodel P K G := by
  let A := ZFSet.prod ZFSet.omega (zfNat 2)
  have k := hk.toElemModel
  have hp := hk.points
  have ha : A ∈ K := k.prod_mem k.omega_in (k.omega_sub (zfNat_mem_omega 2))
  obtain ⟨f, hf, hc, hd⟩ := k.find ((pureDelta0_isCheckApprox 1 0).and (PureDelta0.mem_dom 2 0))
    [P.one, A] (by simp [hk.one, ha]) (P := fun f ↦ IsCheckApprox P.one f ∧ A ∈ dom f)
    (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨f, hf, hc, hd, -⟩ := exists_checkApprox_mem_heredCardLtIn
        k.mem k.regular k.omega (k.member hk.one) (k.member ha)
      exact ⟨f, hf, hc, hd⟩)
  let C := ZFSet.sUnion (ZFSet.sUnion f)
  have hC : C ∈ K := k.sUnion_mem (k.sUnion_mem hf)
  let D := ZFSet.prod C P.P
  have hD : D ∈ K := k.prod_mem hC hp
  let σ := ZFSet.sep (fun w ↦ ∃ c ∈ C, ∃ p ∈ P.P, w = ZFSet.pair c p ∧
    ∃ z ∈ A, ZFSet.pair z c ∈ f ∧ ∃ t ∈ T, t = ZFSet.pair p (ZFSet.pair ξ z)) D
  have hσ : σ ∈ K := by unfold σ; elem_sep_mem
  have iff (w) : w ∈ σ ↔ ∃ z ∈ A, ∃ p ∈ P.P, w = ZFSet.pair (check P.one z) p ∧
      ZFSet.pair p (ZFSet.pair ξ z) ∈ T := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, c, -, p, hp, rfl, z, hz, hf', t, ht, rfl⟩
      have he := (apply_eq_of_mem hc.1 hf').symm.trans (hc.apply_eq (hc.2.1 _ hd hz))
      exact ⟨z, hz, p, hp, by rw [he], ht⟩
    rintro ⟨z, hz, p, hp, rfl, ht⟩
    have hz' := hc.2.1 _ hd hz
    have hf' := pair_apply_mem hc.1 hz'
    rw [hc.apply_eq hz'] at hf'
    have hm := snd_mem_sUnion_sUnion hf'
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hp⟩, _, hm, p, hp, rfl, z, hz, hf', _, ht, rfl⟩
  refine (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨σ, hσ, isName_iff.mpr ?_, ?_⟩
  · intro w hw
    obtain ⟨z, -, p, hp, rfl, -⟩ := (iff w).mp hw
    exact ⟨_, _, rfl, hp, isName_check P.one_mem_P z⟩
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hw, hp, rfl⟩
    obtain ⟨z, hz, q, -, he, ht⟩ := (iff _).mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [val_check hg.one_mem]
    exact (h n hn b hb).mpr ⟨_, (mem_genericSet hg.subset).mpr hp, ht⟩
  intro hz
  have hz' := hx.1 hz
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz'
  obtain ⟨p, hp, ht⟩ := (h n hn b hb).mp hz
  have hg' := (mem_genericSet hg.subset).mp hp
  exact ⟨_, _, (iff _).mpr ⟨_, hz', p, hg.subset hg', rfl, ht⟩, hg', val_check hg.one_mem _⟩

variable {B : Book M} {α R U : ZFSet.{u}}

/-- At a nonempty prefix all sequence values with indices in the elementary
submodel belong to its lift. -/
theorem Start.low (ht : Start M R T) (hS : Stages B R T) (hα : B.Index α) (hpos : ∅ ∈ α)
    (hG : IsGeneric (B.poset hα) G) (hk : ForcingModel (B.poset hα) θ K) (hTk : T ∈ K)
    (hu : FamilyIn T (genericSet (B.poset hα) G) (aleph1In M.carrier) U (M.extend _ hG).carrier)
    (hξ : ξ ∈ aleph1In M.carrier) (hξk : ξ ∈ K) :
    apply U ξ ∈ genericSubmodel (B.poset hα) K G := by
  obtain ⟨U', -, hi, hr⟩ := ht.exists_family hS hα hpos hG
  have hx := (mem_cantorRealsIn.mp (apply_mem_codomain hi.1 hξ)).2
  rw [(hu.2.2 _ hξ).unique (hr _ hξ)
    (mem_cantorRealsIn.mp (apply_mem_codomain hu.2.1.1 hξ)).2 hx]
  exact (hr _ hξ).low hx hG hk hTk hξk

end TopologyByExample.Forcing.FreeQSet
