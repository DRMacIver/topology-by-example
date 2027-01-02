/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hereditarily symmetric names

Use a set closed under immediate subnames as a witness. This avoids a
class-recursion predicate in the forcing language. When constructing a
new name, only its immediate entries and its own support need to be checked.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {S : System P} {x y z p : ZFSet.{u}}

/-- A set of symmetric names closed under taking subnames. -/
def Closed (S : System P) (B : ZFSet.{u}) : Prop :=
  ∀ t ∈ B, IsName P.P t ∧ S.Supported t ∧ dom t ⊆ B

/-- The name and all its subnames are symmetric. -/
def HS (S : System P) (x : ZFSet.{u}) : Prop := ∃ B ∈ M, x ∈ B ∧ S.Closed B

theorem definable_closed (S : System P) : Definable1 M S.Closed := by
  have hn := definable1_isName P.P_mem
  have hs := S.definable_supported
  unfold Closed
  zfdef [hn, hs]

theorem definable_hs (S : System P) : Definable1 M S.HS := by
  have hd := S.definable_closed
  unfold HS
  zfdef [hd]

theorem HS.mem (h : S.HS x) : x ∈ M := by
  obtain ⟨_, hb, hx, _⟩ := h
  exact trans hb hx

theorem HS.name (h : S.HS x) : IsName P.P x := by
  obtain ⟨_, _, hx, hc⟩ := h
  exact (hc _ hx).1

theorem HS.supported (h : S.HS x) : S.Supported x := by
  obtain ⟨_, _, hx, hc⟩ := h
  exact (hc _ hx).2.1

theorem HS.child (h : S.HS x) (hy : y ∈ dom x) : S.HS y := by
  obtain ⟨B, hb, hx, hc⟩ := h
  exact ⟨B, hb, (hc _ hx).2.2 hy, hc⟩

theorem HS.entry (h : S.HS x) (hy : ZFSet.pair y p ∈ x) : S.HS y :=
  h.child (mem_dom.mpr ⟨p, hy⟩)

theorem HS.condition (h : S.HS x) (hy : ZFSet.pair y p ∈ x) : p ∈ P.P :=
  (h.name.of_pair_mem hy).2

theorem HS.cases_entry (h : S.HS x) (hz : z ∈ x) :
    ∃ y p, z = ZFSet.pair y p ∧ p ∈ P.P ∧ S.HS y := by
  obtain ⟨y, p, rfl, hp, _⟩ := isName_iff.mp h.name _ hz
  exact ⟨y, p, rfl, hp, h.entry hz⟩

/-- Close the support argument under one step of name construction. -/
theorem HS.intro (hm : x ∈ M) (hs : S.Supported x)
    (he : ∀ z ∈ x, ∃ y p, z = ZFSet.pair y p ∧ p ∈ P.P ∧ S.HS y) : S.HS x := by
  have hn : IsName P.P x := isName_iff.mpr fun z hz ↦ by
    obtain ⟨y, p, rfl, hp, hy⟩ := he z hz
    exact ⟨y, p, rfl, hp, hy.name⟩
  have hd := S.definable_closed
  have hd' : Definable2 M (fun t B ↦ t ∈ B ∧ S.Closed B) := by zfdef [hd]
  obtain ⟨A, ha, hA⟩ := collection_of_definable hd' (dom_mem hm) fun t ht ↦ by
    obtain ⟨p, hp⟩ := mem_dom.mp ht
    obtain ⟨y, q, h, _, hy⟩ := he _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hy
  let B := ZFSet.sUnion (ZFSet.sep S.Closed A)
  refine ⟨insert x B, insert_mem hm (sUnion_mem (sep_mem_of_definable hd ha)),
    ZFSet.mem_insert _ _, fun t ht ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp ht with rfl | ht
  · refine ⟨hn, hs, fun y hy ↦ ZFSet.mem_insert_of_mem _ ?_⟩
    obtain ⟨C, hc, hyc, hC⟩ := hA y hy
    exact ZFSet.mem_sUnion.mpr ⟨C, ZFSet.mem_sep.mpr ⟨hc, hC⟩, hyc⟩
  · obtain ⟨C, hc, htc⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨hn, hs, hd⟩ := (ZFSet.mem_sep.mp hc).2 t htc
    exact ⟨hn, hs, fun y hy ↦ ZFSet.mem_insert_of_mem _
      (ZFSet.mem_sUnion.mpr ⟨C, hc, hd hy⟩)⟩

/-- Every permutation of the family acts on the hereditarily symmetric names. -/
theorem HS.rename (h : S.HS x) {π : PosetAutomorphism P} (hp : S.Preserves π) :
    S.HS (π.autName x) := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    refine HS.intro (π.autName_mem h.mem) (h.supported.rename h.name hp) fun z hz ↦ ?_
    obtain ⟨y, p, hy, hq, rfl⟩ := π.mem_autName.mp hz
    exact ⟨_, _, rfl, π.apply_mem_P hq,
      ih _ (hr ▸ rank_lt_of_pair_mem_left hy) (h.entry hy) rfl⟩

/-- Every ground set has a hereditarily symmetric name. -/
theorem hs_check (S : System P) (hx : x ∈ M) : S.HS (check P.one x) := by
  induction x using ZFSet.inductionOn with
  | _ x ih =>
    refine HS.intro (check_mem P.one_mem hx) (S.supported_check x) fun z hz ↦ ?_
    obtain ⟨y, hy, rfl⟩ := mem_check.mp hz
    exact ⟨_, _, rfl, P.one_mem_P, ih y hy (trans hx hy)⟩

end TopologyByExample.Forcing.Symmetric.System
