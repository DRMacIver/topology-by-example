/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Hereditary
public import TopologyByExample.Forcing.Internal.Compacta.FreePairs
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Free sequences contradict countable tightness

The closure of the cut realizations contains a point in every right-hand closure.
Every countable set of realizations lies in one left-hand closure. Thus this point
does not have a countable witness to adherence. An internal principle yielding free
sequences for splitting far relations now proves sequential compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

namespace FreePairs

variable {d : S.Sequence} (p : FreePairs d)

/-- All points realizing some cut. No choice of individual realizations is needed. -/
def realizations : S.Part where
  val := ZFSet.sep (fun x ↦ ∃ η ∈ aleph1In M,
    RealizesCut M S.opens d.graph p.left p.right η x) S.carrier
  mem := by in_model
  subset := ZFSet.sep_subset

theorem mem_realizations {x : ZFSet.{u}} :
    x ∈ p.realizations.val ↔ x ∈ S.carrier ∧ ∃ η ∈ aleph1In M,
      RealizesCut M S.opens d.graph p.left p.right η x := by
  simp only [realizations, ZFSet.mem_sep]

/-- A point adhering to all cut realizations and lying in every right-hand closure. -/
theorem exists_right_point (hc : Compact M S.carrier S.opens) :
    ∃ x ∈ p.realizations.closure.val,
      ∀ ξ ∈ aleph1In M, TraceAdherent S.opens d.graph (apply p.right ξ) x := by
  let K := p.realizations.closure
  have hk : Compact M K.subspace.carrier K.subspace.opens :=
    hc.closed_subspace p.realizations.isClosed_closure
  refine hk.fip aleph1In_mem (P := fun ξ x ↦ TraceAdherent S.opens d.graph (apply p.right ξ) x)
    (by in_model) ?_ ?_
  · intro ξ _ x hx hn
    obtain ⟨U, hu, hxu, he⟩ := missing_trace hn
    refine ⟨_, K.trace_open hu, ZFSet.mem_inter.mpr ⟨hxu, hx⟩, fun y hy h ↦ ?_⟩
    obtain ⟨n, hn, h⟩ := h U hu (ZFSet.mem_inter.mp hy).1
    exact he n hn h
  · intro F hf
    obtain ⟨-, hs, hf⟩ := (mem_finSubsetsIn aleph1In_mem).mp hf
    obtain ⟨η, hη, h⟩ := exists_bound_finite_subset_limit isOrdinal_aleph1In
      isLimitOrdinal_aleph1In.2.1 isLimitOrdinal_aleph1In.2.2 hs hf
    obtain ⟨x, hx, hcut⟩ := p.realize hc hη
    have hx' : x ∈ p.realizations.val := p.mem_realizations.mpr ⟨hx, η, hη, hcut⟩
    exact ⟨x, p.realizations.subset_closure hx', fun ξ hi ↦
      (hcut ξ (hs hi)).1 ((isOrdinal_aleph1In.mem hη).subset_of_mem (h hi))⟩

include p in
/-- Countable tightness is incompatible with these cuts. -/
theorem not_countablyTight (hc : Compact M S.carrier S.opens) :
    ¬ CountablyTight M S.carrier S.opens := by
  intro ht
  obtain ⟨x, hx, hright⟩ := p.exists_right_point hc
  obtain ⟨hx, hcl⟩ := p.realizations.mem_closure_val.mp hx
  obtain ⟨C, hC, hcnt, ha⟩ := ht _ p.realizations.mem_power x hx hcl
  obtain ⟨hC, hs⟩ := (mem_powersetIn p.realizations.mem).mp hC
  obtain ⟨γ, hγ, h⟩ := exists_countable_bound hC hcnt
    (R := fun y η ↦ RealizesCut M S.opens d.graph p.left p.right η y)
    (by in_model) fun _ h ↦ (p.mem_realizations.mp (hs h)).2
  refine p.far hγ x hx (fun U hu hxu ↦ ?_) (hright γ hγ)
  obtain ⟨y, hy, hyu⟩ := ha U hu hxu
  obtain ⟨η, hη, hcut⟩ := h y hy
  exact (hcut γ hγ).2 hη U hu hyu

end FreePairs

/-- A sequence with no convergent subsequence has a free sequence of pairs
under the internal free-sequence principle. -/
theorem Space.Sequence.freePairs (d : S.Sequence) (hs : SplittingFarHasFreeSequenceIn M)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hn : ¬ d.HasConvergentSubsequence) : Nonempty (FreePairs d) := by
  obtain ⟨A, ha, B, hb, h⟩ :=
    hs _ d.farRelation_mem (d.isFarOn hc hh) (d.isSplittingFarOn hc hh hn)
  exact ⟨⟨A, B, ha, hb, h⟩⟩

/-- Countably tight compact Hausdorff spaces are sequentially compact in every model
of the free-sequence principle. -/
theorem CountablyTight.seqCompact (ht : CountablyTight M S.carrier S.opens)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hs : SplittingFarHasFreeSequenceIn M) : SeqCompact M S.carrier S.opens := by
  refine Space.seqCompact_iff.mpr fun d ↦ ?_
  by_contra hn
  obtain ⟨p⟩ := d.freePairs hs hc hh hn
  exact p.not_countablyTight hc ht

end TopologyByExample.Forcing.Internal
