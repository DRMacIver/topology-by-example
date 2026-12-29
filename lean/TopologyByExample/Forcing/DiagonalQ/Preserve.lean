/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Stages
public import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.DiagonalQ.Nonmeagre
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Preserving the tree and a nonmeagre family

The same iteration can be viewed as a sequence of σ-centred orders for
preservation of the tree, and as a sequence of linked orders for preservation
of the escaping family. The nonmeagre family still consists of ground reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Follows

open TransitiveModel Book

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {p : Plan M₀ M d}
  {B : Book M} {G : Set ZFSet.{u}} (h : Follows p B)

include h

theorem tree (hg : IsGeneric (B.poset B.index_top) G) {T : ZFSet.{u}} (ht : T ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier T) : IsBinarySouslinTreeIn (M.extend _ hg).carrier T :=
  fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
    (fun _ hβ hgood ↦ h.centred hβ hgood.1) B.index_top hg ht hT

theorem tame : B.Tame d (ZFSet.prod rndBinSeqs d.F) :=
  fun _ hβ _ _ hk ↦ .inl (h.localOrder hβ hk).linked

theorem escapes (hg : IsGeneric (B.poset B.index_top) G) :
    d.Escapes (M.extend _ hg).carrier := by
  obtain ⟨j, hj, hJ⟩ := p.start.join
  exact escapes_extend p.start.data p.start.index hj hJ
    (p.start.isCountableIn_prod_finite rndBinSeqs_mem isCountableIn_rndBinSeqs)
    h.tame p.start.escapes _ B.index_top _ hg

theorem uniformity (hg : IsGeneric (B.poset B.index_top) G) :
    MeagreUniformityEqAleph1In (M.extend _ hg).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw := ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hg
  refine (h.escapes hg).meagreUniformityEqAleph1In (p.start.data.mono hsub)
    (p.start.index.trans hw.symm) ?_ p.start.zero_label p.start.zero_finite
  rw [p.start.points]
  intro x hx
  obtain ⟨h₁, h₂⟩ := mem_cantorRealsIn.mp hx
  exact mem_cantorRealsIn.mpr ⟨hsub h₁, h₂⟩

theorem nonmeagre (hg : IsGeneric (B.poset B.index_top) G) :
    ∀ ℱ ∈ (M.extend _ hg).carrier, IsCountableIn (M.extend _ hg).carrier ℱ →
      (∀ T ∈ ℱ, IsNowhereDenseTree T) →
        ∃ x ∈ cantorRealsIn M.carrier, ∀ T ∈ ℱ, ¬ InTreeBody x T := by
  intro ℱ hℱ hc ht
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw := ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hg
  obtain ⟨x, hx, hx'⟩ := (h.escapes hg).nonmeagre_ran (p.start.data.mono hsub)
    (p.start.index.trans hw.symm) p.start.zero_label p.start.zero_finite ℱ hℱ hc ht
  exact ⟨x, p.start.points ▸ ran_subset_of_isFunc p.start.data.func hx, hx'⟩

end TopologyByExample.Forcing.DiagonalQ.Follows
