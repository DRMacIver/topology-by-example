/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Programme
public import TopologyByExample.Forcing.DowCompacta.LiftRule

/-!
# Transporting the neighbourhood instructions

The old names need not list all possible requests after an extra
forcing. The local argument only needs the positions of the two
kinds of stages, the labels, and a name for each request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- Retain the same book of requests without demanding that it cover new names. -/
@[expose] def Layout.over {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
    (p : Layout V) (hs : V ⊆ U) (h1 : aleph1In U = aleph1In V) (h2 : aleph2In U = aleph2In V) :
    Layout U where
  free := p.free
  block := p.block
  v := p.v
  m := p.m
  raw := p.raw
  free_mem := hs p.free_mem
  block_mem := hs p.block_mem
  v_mem := hs p.v_mem
  m_mem := hs p.m_mem
  raw_mem := hs p.raw_mem
  func := h2.symm ▸ isFunc_mono p.func (fsNicePreorders_mono hs h1 h2)
  labels d hd := by
    rw [h1]
    exact (p.labels d (h2 ▸ hd)).mono hs (TransitiveModel.trans aleph2In_mem (h2 ▸ hd))
  disjoint := p.disjoint
  free_not_limit := p.free_not_limit
  block_not_limit := p.block_not_limit

variable {M : CTM.{u}} {T : ForcingPoset M.carrier} {J : Set ZFSet.{u}}
  {b : Book M} {p : Layout M.carrier} {d : ZFSet.{u}}

/-- If the two orders on the prefix agree then the lifted order has the same instructions. -/
theorem Follows.over {hd : d ∈ aleph2In M.carrier} (h : Follows p b d hd) (hj : IsGeneric T J)
    {c : Book (M.extend T hj)} (hs : M.carrier ⊆ (M.extend T hj).carrier)
    (h1 : aleph1In (M.extend T hj).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend T hj).carrier = aleph2In M.carrier) (hf : c.f = b.f)
    {hd' : d ∈ aleph2In (M.extend T hj).carrier}
    (he : c.poset (c.index_lt hd') = (b.poset (b.index_lt hd)).after hj) :
    Follows (p.over hs h1 h2) c d hd' := by
  intro hn K hk
  obtain ⟨hk', hu, he', hav⟩ := commute_listed hj h1 he hk
  dsimp only [Layout.over]
  rw [h1, he', hf, hav, hav]
  have hm : M.carrier ⊆ (M.extend _ hk').carrier := subset_genericExtension _ hk'.one_mem
  exact (h hn K hk').mono hu (hm aleph1In_mem) (hm p.v_mem) (hm p.block_mem) (hm p.m_mem)
    (hm (trans aleph2In_mem hd)) (genericSet_mem_genericExtension _ hk'.toIsFilter)
    (b.listed_mem _ (apply_mem_codomain p.func hd) hk')

end TopologyByExample.Forcing.DowCompacta
