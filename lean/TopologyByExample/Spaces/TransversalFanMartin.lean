/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanStandard
public import TopologyByExample.Spaces.TransversalFanUniform
public import TopologyByExample.Spaces.TransversalFanRecursion

/-!
# A weakly uniform basis without a point-countable basis

Thinning at each level under Martin's axiom preserves the
large-transversal obstruction while making every pair of
selected sets meet only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Cardinal SetTheory Thinning

variable {K : Type}

theorem martin_data (hk : #K = ℵ₁) (hma : MartinsAxiomKappa ℵ₁)
    (hc : continuum.{0} = aleph 2) :
    ∃ M : Data K, M.Full ∧ M.Sharp ∧ M.CapturesUncountable := by
  choose B hb he using enumerate hk hma hc
  let M : Data K := {
    level n := range (selected (B n))
    valid := by
      rintro n _ ⟨a, rfl⟩
      exact (hb n a).mono (selected_good (B n) hma a).subset }
  refine ⟨M, full_of_pairs ?_, overlaps (small := Set.Finite) (fun _ h ↦ h)
    (fun n ↦ selected_pairwise (B n) hma), ?_⟩
  · intro n x y h
    obtain ⟨a, ha⟩ := he n {x, y} h.pair
    have hf : (B n a).Finite := ha.symm ▸ (finite_singleton y).insert x
    exact ⟨a, ((selected_good (B n) hma a).finite hf).trans ha⟩
  intro n D ht hd
  obtain ⟨a, rfl⟩ := he n D ht
  exact selected_captures (B n) hma a hd

theorem martin_fan (hma : MartinsAxiomKappa ℵ₁) (hc : continuum.{0} = aleph 2) :
    ∃ M : Data First, M.Full ∧ M.Sharp ∧ M.CapturesUncountable ∧
      WeaklyUniform M.basis ∧ StronglyMonolithic M.Space ∧ ¬M.PointCountable ∧
      ¬MetaLindelofSpace M.Space := by
  have : Uncountable First := not_countable_iff.mp fun h ↦
    aleph0_lt_aleph_one.not_ge (first_size.symm.trans_le (mk_le_aleph0_iff.mpr h))
  obtain ⟨M, hf, hs, hu⟩ := martin_data first_size hma hc
  exact ⟨M, hf, hs, hu, hs.weaklyUniform, hs.thin.strong,
    hu.not_pointCountable, hu.not_metaLindelof⟩

end TopologyByExample.TransversalFans.Data
