/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaCardinality
public import TopologyByExample.Spaces.RankedSigmaSequences
public import TopologyByExample.Spaces.RankedSigmaTightness
public import TopologyByExample.Spaces.RankedSigmaCellular
public import TopologyByExample.Spaces.RankedPUltra

/-!
# Cellularity and the tightness dichotomy

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable (A : Type) [Nonempty A]

theorem cellularity (q : Rule) : Cardinals.cellularity (Model A q) = 𝔠 := by
  obtain ⟨K, hk, he⟩ := pattern_set A q
  exact cellular_eq (contains_countable q) (fun _ h ↦ (bound h).2) hk he

theorem countable_rule :
    Cardinals.tightness (RankedP.Space A .countable) = ℵ₁ := by
  refine le_antisymm ((Cardinals.tightness_le_iff aleph0_lt_aleph_one.le).mpr ?_)
    (aleph_one_le_iff.mpr (lt_of_not_ge ?_))
  · intro D x hx
    obtain ⟨z, hz, ht⟩ := closure_sequence (F := family A .countable)
      (fun _ h ↦ h.1) hx
    exact ⟨range z, range_subset_iff.mpr hz, mk_range_le.trans_eq omega_card,
      mem_closure_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _)⟩
  · intro h
    obtain ⟨x⟩ := inhabited A (.basic .countable)
    refine no_isolated (A := A) (q := .basic .countable) ⟨x, isClosed_compl_iff.mp ?_⟩
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨D, hd, he, hm⟩ := (Cardinals.tightness_le_iff le_rfl).mp h _ _ hy
    rw [(PSpace.isClosed_of_countable (le_aleph0_iff_set_countable.mp he)).closure_eq] at hm
    exact hd hm

theorem other_rules (q : Rule) (h : q ≠ .basic .countable) :
    Cardinals.tightness (Model A q) = 𝔠 := by
  have ht : ∃ S ∈ sets A q, #S = 𝔠 := by
    obtain ⟨S, hs, he⟩ := large_support A
    cases q with
    | pieces => exact exists_large A
    | basic m =>
      cases m with
      | countable => exact (h rfl).elim
      | sparse => exact ⟨S, hs, he⟩
      | full => exact ⟨S, subset_full .sparse hs, he⟩
  obtain ⟨S, hs, he⟩ := ht
  refine le_antisymm (tightness_le (fun _ h ↦ (bound h).1)) (he.ge.trans (tightness_ge ?_))
  intro T hT
  exact (inter_eq_right.mpr hT) ▸ hereditary hs T

theorem tightness :
    Cardinals.tightness (RankedP.Space A .countable) = ℵ₁ ∧
      ∀ q : Rule, q ≠ .basic .countable → Cardinals.tightness (Model A q) = 𝔠 :=
  ⟨countable_rule A, other_rules A⟩

end TopologyByExample.RankedSigma
