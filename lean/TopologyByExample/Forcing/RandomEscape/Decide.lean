/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Bits
import TopologyByExample.Forcing.FSRandom.Coordinate

/-!
# Deciding the first bit at a coordinate

A generic for the full iteration contains a singleton tag for the first
bit of each random real. Restricting the generic to an initial segment
containing the coordinate gives the corresponding density statement
in that segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

/-- An internal choice of labels for the constant bit trees. -/
structure Bits {M : CTM.{u}} (b : Book M) (I : ZFSet.{u}) : Prop where
  mem : I ∈ M.carrier
  func : ZFSet.IsFunc
    (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega (zfNat 2))) (aleph1In M.carrier) I
  spec : BitSpec b I

variable {M : CTM.{u}} {b : Book M} {I α i p q : ZFSet.{u}}

theorem le_of_subset (b : Book M) (ha : Stage M α)
    (hp : p ∈ fsDomain M.carrier α) (hq : q ∈ fsDomain M.carrier α) (h : q ⊆ p) :
    ZFSet.pair p q ∈ fsIterLe M.carrier b.book α := by
  have href := (fsIterLe_preorder_and_restrict (book := b.book) α ha).1 p hp
  have hs := ((mem_fsIterLe_iff ha.sub ha.mem).mp href).2.2.2
  have hf := ((mem_fsDomain ha.mem).mp hp).2.2.1
  have hg := ((mem_fsDomain ha.mem).mp hq).2.2.1
  have hd : dom q ⊆ dom p := fun j hj ↦ mem_dom.mpr ⟨_, h (pair_apply_mem hg hj)⟩
  refine (mem_fsIterLe_iff ha.sub ha.mem).mpr ⟨hp, hq, hd, ?_⟩
  intro j hj hgood
  rw [← apply_eq_of_mem hf (h (pair_apply_mem hg hj))]
  exact hs j (hd hj) hgood

/-- Every full generic contains a tag for the first bit at each coordinate. -/
theorem Bits.tag_in_generic (h : Bits b I) (hi : i ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier b.book b.book_mem b.func (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∃ v ∈ zfNat 2, tag I i v ∈ G := by
  have ha : Stage M (aleph2In M.carrier) := ZFSet.mem_insert _ _
  have hr := (fsRndReal_mem_cantorRealsIn M b.book_mem b.func b.enum b.stage b.good
    h.mem h.func h.spec hi hG).1
  obtain ⟨v, hv, _⟩ := (mem_cantorRealsIn.mp hr).2.2 _ (zfNat_mem_omega 0)
  obtain ⟨_, n, _, w, hw, he, r, hr, hiw⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hrG := (mem_genericSet hG.subset).mp hr
  have ht := tag_mem h.spec ha hi hw
  refine ⟨_, hw, hG.upward hrG ht (le_of_subset b ha (hG.subset hrG) ht ?_)⟩
  exact fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hiw

/-- A condition can be extended within its segment to decide the first bit
at any coordinate of that segment. -/
theorem Bits.decide (h : Bits b I) (ha : Stage M α) (hi : i ∈ α)
    (hp : p ∈ fsDomain M.carrier α) :
    ∃ v ∈ zfNat 2, ∃ q ∈ fsDomain M.carrier α,
      ZFSet.pair q p ∈ fsIterLe M.carrier b.book (aleph2In M.carrier) ∧
      ZFSet.pair q (tag I i v) ∈ fsIterLe M.carrier b.book (aleph2In M.carrier) := by
  have hfull : Stage M (aleph2In M.carrier) := ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b.book b.book_mem b.func (aleph2In M.carrier) hfull
  obtain ⟨G, hG, hpG⟩ := exists_generic M P (fsDomain_mono ha.mem aleph2In_mem ha.sub hp)
  obtain ⟨v, hv, htG⟩ := h.tag_in_generic (ha.sub hi) hG
  have ht := tag_mem h.spec ha hi hv
  have hG' := fsIter_generic_restrict b.book_mem b.func hfull ha ha.sub hG
  obtain ⟨q, hq, hqp, hqt⟩ := hG'.directed ⟨hpG, hp⟩ ⟨htG, ht⟩
  exact ⟨v, hv, q, hq.2, (fsIter_le_iff_of_mem hfull ha ha.sub hq.2 hp).mpr hqp,
    (fsIter_le_iff_of_mem hfull ha ha.sub hq.2 ht).mpr hqt⟩

end TopologyByExample.Forcing.RandomEscape
