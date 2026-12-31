/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Columns
public import TopologyByExample.Forcing.Orbit.Action
public import TopologyByExample.Forcing.QSetIteration.Stage

/-!
# Lifting label permutations to the finite-support order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M}
  {R D π N z j e C Y A p q i α β g h : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

/-- Translating an earlier generic and changing both labels preserves a comparison. -/
@[expose] def Equivariant (B : Book M) (π e C Y A : ZFSet.{u}) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∀ H, IsGeneric (B.poset (B.index_lt hβ)) H →
  ∀ g ∈ finSubsetsIn M.carrier (aleph1In M.carrier),
  ∀ i ∈ aleph1In M.carrier, ∀ k ∈ aleph1In M.carrier,
    ZFSet.pair i k ∈ B.rel hβ H →
    ZFSet.pair (apply (labels M.carrier π e C Y β g) i) (apply (labels M.carrier π e C Y β g) k) ∈
      B.rel hβ (move (B.poset (B.index_lt hβ)) A g H)

namespace Table

variable (t : Table M.carrier π e C Y A) (l : Layout M.carrier R D π N z j e C Y)

include t l

private theorem mono (hα : B.Index α)
    (ha : ∀ β ∈ α, ∀ hb : β ∈ κ, Action (B.poset (B.index_lt hb)) W A)
    (he : ∀ β ∈ α, ∀ hb : β ∈ κ, Equivariant B π e C Y A hb)
    (hg : g ∈ Γ) (hle : (B.poset hα).Le p q) :
    (B.poset hα).Le (apply (apply A g) p) (apply (apply A g) q) := by
  have hs := B.index_subset hα
  have hm := B.index_mem hα
  obtain ⟨hp, hq, hd, hv⟩ := (mem_fsIterLe_iff hs hm).mp hle
  have hp' := fsDomain_mono hm aleph2In_mem hs hp
  have hq' := fsDomain_mono hm aleph2In_mem hs hq
  refine (mem_fsIterLe_iff hs hm).mpr
    ⟨t.prefix_mem hg hm hs hp, t.prefix_mem hg hm hs hq, ?_, ?_⟩
  · rwa [t.support hg hp', t.support hg hq']
  intro β hβ hgood
  rw [t.support hg hq'] at hβ
  have hmβ := ((mem_fsDomain_iff_dom_subset hm aleph2In_mem hs).mp hq).2 hβ
  have hb := hs hmβ
  have hi := B.index_lt hb
  have a := ha β hmβ hb
  have hpβ := restrict_mem_fsDomain hm (B.index_mem hi) (B.subset_of_mem hα hmβ) hp
  have hpi := label_mem hp' (hd hβ)
  have hqi := label_mem hq' hβ
  have hh := (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem hb)
    hpβ hpi hqi).mp (hv β hβ hgood)
  rw [t.cut hg hp' (B.index_mem hi) (B.index_subset hi), t.value hg hp' (hd hβ),
    t.value hg hq' hβ]
  refine (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem hb)
    (a.point g hg _ hpβ) (apply_mem_codomain (l.func hg β) hpi)
    (apply_mem_codomain (l.func hg β) hqi)).mpr fun H hH hpt ↦ ?_
  have hH' := a.generic hg hH
  have h := he β hmβ hb _ hH' g hg _ hpi _ hqi (hh _ hH' ⟨hpβ, hpt⟩)
  rw [a.move_mul hg hg, add_self, a.move_empty hH] at h
  exact h

/-- Equivariance of all earlier comparisons gives an action on the iteration. -/
theorem action (hα : B.Index α)
    (he : ∀ β ∈ α, ∀ hb : β ∈ κ, Equivariant B π e C Y A hb) :
    Action (B.poset hα) W A := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hm := B.index_mem hα
    have hs := B.index_subset hα
    refine ⟨aleph1In_mem, t.mem, fun _ hg _ hp ↦ t.prefix_mem hg hm hs hp,
      fun _ hg ↦ t.one hg, fun _ hp ↦ t.id l (fsDomain_mono hm aleph2In_mem hs hp),
      fun _ hg _ hh _ hp ↦ t.mul l hg (fsDomain_mono hm aleph2In_mem hs hp) hh,
      fun _ hg _ _ h ↦ t.mono l hα ?_ he hg h⟩
    exact fun β hβ hb ↦ ih β hβ (B.index_lt hb)
      fun γ hγ ↦ he γ (B.subset_of_mem hα hβ hγ)

end Table

end TopologyByExample.Forcing.Orbit
