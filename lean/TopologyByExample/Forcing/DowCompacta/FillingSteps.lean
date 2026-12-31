/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.FillingColours
public import TopologyByExample.Forcing.DowCompacta.Acceptance
public import TopologyByExample.Forcing.MixedIteration.Axiom
import TopologyByExample.Forcing.MixedIteration.Posets

/-!
# Filling in the neighbourhood stages

A presentation on the labels preserves the filling condition.
The block stages are σ-centred. At the colouring stages use the
countable reductions given by the earlier neighbourhood system.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel Filling

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W v B m d g Z R f : ZFSet.{u}}

private theorem Copy.fills {Q : ForcingPoset V} {e : ZFSet.{u}} (h : Copy Q W e R)
    (he : Labels V d W e) (hs : Q.P ⊆ codes V d) (hq : FillsRel V W f Q.P Q.le) :
    FillsRel V W f W R := by
  obtain ⟨π, hp⟩ := exists_decoding Q he.width he.mem
  exact hq.pullback he.width he.width hp.mem hp.func (hp.onto he.lists hs) (hp.presents.mp h)

theorem Rule.fills (h : Rule V W v B m d g Z R) (hw : W = aleph1In V)
    (hv : v ∈ V) (hB : B ∈ V) (hm : m ∈ V) (hd : d ∈ V) (hg : g ∈ V) (hz : Z ∈ V)
    (he : Labels V d W (apply v d)) (o : ZFSet.IsOrdinal d)
    (hs : Sound V d (square W v B g d)) (hf : f ∈ V) (hfill : Fills V W f) :
    FillsRel V W f W R := by
  subst W
  have hh := square_mem he.width hv hB hg hd
  by_cases hb : d ∈ B
  · have ht := apply_mem hv (apply_mem hm hd)
    have hd' := targets_mem hd ht hz
    have hb' := (blockRule_iff hd hh hd').mp (h.1 hb)
    exact hb'.fills he (block_codes hd hh hd' targets_sub) (fillsRel_of_isSigmaCentredIn hfill
      (block_centred hd hh hd' o hs.rows targets_sub (targets_countable hd ht hz)))
  exact ((colourRule_iff hd hh).mp (h.2 hb)).fills he (colour_codes hd hh)
    (colour_fills hs.rows hs.tight hf hfill)

variable {M : CTM.{u}} {p : Plan M.carrier} {b : Book M}

/-- The prescribed stages take a filling initial segment to a filling two-step iteration. -/
theorem Runs.stage_fills (h : Runs p b) (hd : d ∈ aleph2In M.carrier) (hn : d ∉ p.free)
    (hf : f ∈ M.carrier) (ih : FillsRel M.carrier (aleph1In M.carrier) f
      (fsDomain M.carrier d) (fsIterLe M.carrier b.f d)) :
    StageFills M.carrier f d (fsIterLe M.carrier b.f d) (apply b.f d) := by
  let I := fsFrame M.carrier
  refine stageFills_of_fillsRel b.mem b.func hd fun K hk ↦ ?_
  have hd' := b.index_lt hd
  obtain ⟨N, hl, he⟩ := exists_levels (I := I) (hb := b.mem) (hbf := b.func) hd' hk
  have hs := (h.along hl).sound
  rw [he, history, cut_eq (I := I) (hb := b.mem) (hbf := b.func) (hd := hd') hk] at hs
  have hu : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  have hw : I.W = aleph1In (M.extend _ hk).carrier :=
    (ccc_aleph1In_eq M _ (b.hasCCC hd') hk).symm
  have hdm := trans aleph2In_mem hd
  have hg := genericSet_mem_genericExtension _ hk.toIsFilter
  exact (h _ hd hn K hk).fills hw (hu p.v_mem) (hu p.block_mem) (hu p.m_mem) (hu hdm) hg
    (I.eval_mem_ext hu (apply_mem_codomain p.func hd) hg)
    ((p.labels d hd).mono hu hdm) (isOrdinal_aleph2In.mem hd) hs (hu hf)
    (fills_of_fillsRel M (b.poset hd') aleph1In_mem hf ih hk)

end TopologyByExample.Forcing.DowCompacta
