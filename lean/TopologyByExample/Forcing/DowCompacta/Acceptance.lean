/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Progress
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom

/-!
# The frame accepts the prescribed orders

For each stage first use the accepted earlier stages to verify the
neighbourhood axioms in all the intermediate extensions. In each
of them the next relation is then a ccc preorder on the same first
uncountable ordinal. Thus it passes the test in the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {M : CTM.{u}} {b : Book M} {d : ZFSet.{u}}

/-- Acceptance only uses the instructions through this stage. -/
theorem good_at {p : Layout M.carrier} (hd : d ∈ aleph2In M.carrier) (hn : d ∉ p.free)
    (h : ∀ a ∈ insert d d, ∀ ha : a ∈ aleph2In M.carrier, Follows p b a ha)
    (hi : ∀ a ∈ d, a ∉ p.free → b.Good a) : b.Good d := by
  let I := fsFrame M.carrier
  refine FSFrame.cccPreorders_good b.mem aleph2In_mem isOrdinal_aleph2In
    b.func hd (b.name_mem hd) ?_
  intro K hk
  have hd' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hd
  obtain ⟨N, hl, he⟩ := exists_levels (I := I) (hb := b.mem) (hbf := b.func) hd' hk
  have s : Along p b K N d :=
    ⟨hl, fun a ha ↦ h a (ZFSet.mem_insert_of_mem _ ha), hi⟩
  have hs : Sound (M.extend _ hk).carrier d (square I.W p.v p.block
      (genericSet (b.poset hd') K) d) := by
    have hs' := s.sound
    rw [he, history, cut_eq (I := I) (hb := b.mem) (hbf := b.func) (hd := hd') hk] at hs'
    exact hs'
  have hu : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  have hw : I.W = aleph1In (M.extend _ hk).carrier :=
    (ccc_aleph1In_eq M _ (b.hasCCC hd') hk).symm
  have hdm := trans aleph2In_mem hd
  have hg := genericSet_mem_genericExtension _ hk.toIsFilter
  exact (h _ (ZFSet.mem_insert _ _) hd hn K hk).bounded hw (hu p.v_mem) (hu p.block_mem)
    (hu p.m_mem) (hu hdm) hg
    (I.eval_mem_ext hu (apply_mem_codomain p.func hd) hg)
    ((p.labels d hd).mono hu hdm) (isOrdinal_aleph2In.mem hd) hs

variable {p : Plan M.carrier}

theorem Runs.good (h : Runs p b) (hd : d ∈ aleph2In M.carrier) (hn : d ∉ p.free) :
    b.Good d := by
  induction d using ZFSet.inductionOn with
  | _ d ih =>
    exact good_at (p := p.toLayout) hd hn (fun a _ ↦ h a)
      (fun a ha ↦ ih a ha (isOrdinal_aleph2In.isTransitive _ hd ha))

theorem Runs.along (h : Runs p b) {G : Set ZFSet.{u}} {N : ZFSet.{u} → CTM.{u}}
    (hl : Levels (fsFrame M.carrier) b.mem b.func G N d) : Along p.toLayout b G N d :=
  ⟨hl, fun a _ ↦ h a, fun _ ha ↦ h.good (hl.lt ha)⟩

end TopologyByExample.Forcing.DowCompacta
