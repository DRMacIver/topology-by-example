/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Subsequence
public import TopologyByExample.Forcing.Internal.Hereditary

/-!
# Sequential compactness inside a model

In a compact Hausdorff sequential space a sequence has a convergent
subsequence. Apply this to closures of countable sets to obtain the
implication from the Moore–Mrówka assertion and countable tightness
of separable completely normal compacta to sequential compactness of
all completely normal compacta. All three assertions refer to one model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}

/-- A nonclosed subset of a sequential space contains a sequence with a limit outside it. -/
theorem Sequential.exists_sequence (hs : Sequential M S.carrier S.opens) {D : S.Part}
    (hd : ¬ D.IsClosed) :
    ∃ g : S.Sequence, g.range ⊆ D ∧ ∃ y ∈ S.carrier, y ∉ D.val ∧
      ConvergesAlong S.opens g.graph ZFSet.omega y := by
  have hn := mt (hs D.val D.mem_power) hd
  push Not at hn
  obtain ⟨f, hf, y, hy, ht, hn⟩ := hn
  obtain ⟨hm, h⟩ := (mem_funsIn omega_mem D.mem).mp hf
  exact ⟨⟨f, hm, isFunc_mono h D.subset⟩, ran_subset_of_isFunc h, y, hy, hn, ht⟩

/-- The range minus a cluster point is not closed if the sequence escapes each point. -/
theorem Space.Sequence.not_closed_of_cluster {f : S.Sequence} (he : f.Escapes)
    {x : ZFSet.{u}} (hx : x ∈ S.carrier) (hc : ClusterAlong S.opens f.graph ZFSet.omega x) :
    S.carrier \ (f.range.val \ {x}) ∉ S.opens := by
  intro ho
  obtain ⟨k, hk, ht⟩ := he x hx
  obtain ⟨n, hn, hkn, hnu⟩ := hc _ ho
    (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_singleton.mpr rfl)⟩)
    k hk
  exact (ZFSet.mem_sdiff.mp hnu).2
    (ZFSet.mem_sdiff.mpr ⟨f.mem_range hn, fun h ↦ ht n hn hkn (ZFSet.mem_singleton.mp h)⟩)

/-- The compact Hausdorff sequential theorem, with witnesses in the model. -/
theorem Sequential.seqCompact (hs : Sequential M S.carrier S.opens)
    (hc : Compact M S.carrier S.opens) (h₂ : Hausdorff S.carrier S.opens) :
    SeqCompact M S.carrier S.opens := by
  refine Space.seqCompact_iff.mpr fun f ↦ ?_
  by_contra hn
  have hf := Space.Sequence.escapes hn
  obtain ⟨x, hx, hcl⟩ := hc.cluster S.carrier_mem S.opens_mem f.mem_funs omega_mem isInfinite_omega
  let D : S.Part := ⟨f.range.val \ {x}, by in_model,
    fun _ h ↦ f.range.subset (ZFSet.mem_sdiff.mp h).1⟩
  have hd : ¬ D.IsClosed := Space.Sequence.not_closed_of_cluster hf hx hcl
  obtain ⟨g, hg, y, hy, hny, ht⟩ := hs.exists_sequence hd
  have he := Space.Sequence.escapes_of_converges (f := g) h₂ hy (fun h ↦ hny (hg h)) ht
  exact hn (Space.Sequence.subsequence_of_range hf he
    (fun _ h ↦ (ZFSet.mem_sdiff.mp (hg h)).1) hy ht)

/-- The implication holds inside every transitive model, including forcing extensions. -/
theorem A_and_J_imp_B (ha : A M) (hj : J M) : B M := by
  refine ForSpaces.iff_forall.mpr fun S hc h₂ hn ↦ ?_
  refine Space.seqCompact_of_closures fun D hd ↦ ?_
  let Y := D.closure.subspace
  have hk : Compact M Y.carrier Y.opens := hc.closed_subspace D.isClosed_closure
  have hh : Hausdorff Y.carrier Y.opens := h₂.subspace D.closure
  have ht := hj.on Y hk hh (D.separable_closure hd) (hn.subspace D.closure)
  exact (ha.on Y hk hh ht).seqCompact hk hh

end TopologyByExample.Forcing.Internal
