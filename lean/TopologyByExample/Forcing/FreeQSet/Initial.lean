/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.ZeroTable
public import TopologyByExample.Forcing.FreeQSet.ZeroGeneric
import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Forcing.Cohen.Power
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeQSet.Reads

/-!
# Two injective families at the first stage

Each row is the graph of a Cohen real. For any two distinct rows, a dense set of
conditions prescribes opposite bits in some column.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {M : CTM.{u}} {R e b ξ : ZFSet.{u}}
  {B : Book M} {h₁ : B.Index (insert ∅ ∅)} {G : Set ZFSet.{u}}

private theorem reads_cohen (hG : IsGeneric (B.poset h₁) G)
    (hk : IsGeneric (zeroPoset M) (cohenFilter e (B.coord G ∅))) (hξ : ξ ∈ aleph1In M.carrier) :
    Reads (decisions M e b) (genericSet (B.poset h₁) G) ξ
      (cohenReal M (prod_mem zfNat_two_mem aleph1In_mem)
        (cohenFilter e (B.coord G ∅)) (ZFSet.pair b ξ)) := by
  intro n hn l hl
  rw [decisions_iff hG (ZFSet.mem_insert _ _) hξ hn hl, mem_cohenReal]
  constructor
  · rintro ⟨-, n', -, l', -, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨p, hp, h⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨i, hi, rfl⟩ := (mem_genericSet hk.subset).mp hp
    exact ⟨i, hi, h⟩
  rintro ⟨i, hi, h⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩, n, hn, l, hl, rfl,
    ZFSet.mem_sUnion.mpr ⟨_, (mem_genericSet hk.subset).mpr ⟨i, hi, rfl⟩, h⟩⟩

private theorem rows (h : CohenCopy M R e) (hb : b ∈ zfNat 2)
    (hG : IsGeneric (B.poset h₁) G) (hk : IsGeneric (zeroPoset M) (cohenFilter e (B.coord G ∅))) :
    ∃ U ∈ (M.extend _ hG).carrier,
      IsInjection (aleph1In M.carrier) (cantorRealsIn (M.extend _ hG).carrier) U ∧
      ∀ ξ ∈ aleph1In M.carrier,
        Reads (decisions M e b) (genericSet (B.poset h₁) G) ξ (apply U ξ) := by
  let V := (M.extend _ hG).carrier
  let T := decisions M e b
  let g := genericSet (B.poset h₁) G
  let U := ZFSet.pairSep (Reads T g) (aleph1In M.carrier) (cantorRealsIn V)
  have hs : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have ht : T ∈ V := hs (decisions_mem h.mem hb)
  have hg : g ∈ V := genericSet_mem_genericExtension _ hG.toIsFilter
  have hu : U ∈ V := pairSep_mem (by unfold Reads; zfdef) (hs aleph1In_mem) cantorRealsIn_mem
  have hw : zeroRows M ∈ M.carrier := prod_mem zfNat_two_mem aleph1In_mem
  have hf : ZFSet.IsFunc (aleph1In M.carrier) (cantorRealsIn V) U := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
    have hr := (cohenReal_mem_cantorRealsIn M hw (ZFSet.pair_mem_prod.mpr ⟨hb, hξ⟩) hk).1
    obtain ⟨hm, hf⟩ := mem_cantorRealsIn.mp hr
    have hy : _ ∈ cantorRealsIn V := mem_cantorRealsIn.mpr ⟨h.subset hG hk hm, hf⟩
    have hr := reads_cohen (b := b) hG hk hξ
    refine ⟨_, pair_mem_pairSep.mpr ⟨hξ, hy, hr⟩, fun x hx ↦ ?_⟩
    obtain ⟨-, hx, hx'⟩ := pair_mem_pairSep.mp hx
    exact hx'.unique hr (mem_cantorRealsIn.mp hx).2 hf
  refine ⟨U, hu, ⟨hf, ?_⟩, fun ξ hξ ↦
    (pair_mem_pairSep.mp (pair_apply_mem_of_isFunc hf hξ)).2.2⟩
  intro ξ hξ η hη x hx h₁x h₂x
  by_contra hn
  obtain ⟨hd, hd'⟩ := cohenPoset_dense_diff hw (ZFSet.pair_mem_prod.mpr ⟨hb, hξ⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hb, hη⟩) fun he ↦ hn (ZFSet.pair_inj.mp he).2
  obtain ⟨p, hp, hp'⟩ := hk.meets_dense _ hd hd'
  obtain ⟨i, hi, rfl⟩ := hp
  obtain ⟨-, n, hn, hξ', hη'⟩ := ZFSet.mem_sep.mp hp'
  have h0 := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
  have h₁' := links_decisions hG h0 hξ (pair_mem_pairSep.mp h₁x).2.2 hi hn zfNat_one_mem_two hξ'
  have h₂' := links_decisions hG h0 hη (pair_mem_pairSep.mp h₂x).2.2 hi hn zfNat_zero_mem_two hη'
  have he := (isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2).2 n _ _ h₁' h₂'
  exact Nat.one_ne_zero (zfNat_injective he)

/-- Either decision table provides an injection into Cantor space in the first extension. -/
theorem CohenCopy.start (h : CohenCopy M R e) (hr : R ∈ M.carrier)
    (hs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (hb : b ∈ zfNat 2) :
    Start M R (decisions M e b) :=
  ⟨hr, hs, h.isCountablePreorder, decisions_mem h.mem hb, fun _ _ ↦ decisions_domain,
    fun _ hgood hfirst _ _ hG ↦ rows h hb hG (h.generic hgood hfirst hG)⟩

/-- A single presentation of Cohen forcing with decision tables for two injective families. -/
theorem exists_initial (M : CTM.{u}) :
    ∃ R e T T', CohenCopy M R e ∧ Start M R T ∧ Start M R T' ∧
      Links M e ∅ T ∧ Links M e (zfNat 1) T' := by
  obtain ⟨R, hr, hs, e, h⟩ := exists_cohenCopy M
  exact ⟨R, e, _, _, h, h.start hr hs zfNat_zero_mem_two, h.start hr hs zfNat_one_mem_two,
    links_decisions, links_decisions⟩

assert_standard_axioms exists_initial

end TopologyByExample.Forcing.FreeQSet
