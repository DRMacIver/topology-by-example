/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanReflection.SameReals
public import TopologyByExample.Wip.BooleanReflection.SectionTransfer
import Mathlib.Tactic.FinCases

/-!
# Making every position equal to the first uncountable cardinal

The hypothesis on the old model is a pattern of exact values. The new
model may contain additional sets of reals. For both ideals, inclusion
between two coded sections is unchanged, as this is tested on individual
reals. The exact minima transfer via the presentations. This also recovers
the σ-ideal laws for the new model, including any new internal families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {e : Pattern 4} {v : Fin 10 → ZFSet.{u}}

private theorem ordinal_at (ho : ExactIn M v) (i : Fin 10) : (v i).IsOrdinal := by
  fin_cases i
  · exact ho.one.symm ▸ isOrdinal_aleph1In
  · exact ho.addNull.2.1.1
  · exact ho.covNull.2.1.1
  · exact ho.bounding.2.1.1
  · exact ho.nonMeagre.2.1.1
  · exact ho.covMeagre.2.1.1
  · exact ho.dominating.2.1.1
  · exact ho.nonNull.2.1.1
  · exact ho.cofNull.2.1.1
  · exact ho.continuum.2.1.1

private theorem uncountable_at (ho : ExactIn M v) (hg : Gaps v e) (i : Fin 10) :
    omega ∈ v i := by
  induction i using Fin.induction with
  | zero => rw [ho.one]; exact omega_mem_aleph1In
  | succ i ih =>
    have he := hg i
    split at he
    · exact (ordinal_at ho _).isTransitive.mem_trans ih he
    · exact he ▸ ih

/-- The all-equal pattern in any CH extension adding no reals. Only the
old model needs to realise an ordered diagram, with arbitrary ties. -/
theorem SameReals.all_equal (h : SameReals M N) (hc : CHIn N) (hp : PatternIn M e) :
    ExactIn N (fun _ => aleph1In N) := by
  obtain ⟨v, ho, hg⟩ := hp
  have hw := uncountable_at ho hg
  have hi := h.internal ho.nullTest
  have hj := h.internal ho.meagreTest
  obtain ⟨_, hπ⟩ := exists_cantorMap (N := M)
  obtain ⟨_, hρ⟩ := exists_cantorMap (N := N)
  have hm := hπ.presentation ho.nullTest
  have hn := hρ.presentation hi
  have ht := ho.meagreTest
  have hna := hn.add_iff.mp (h.minimum hc
    (fun a b => not_congr (h.inclusion NullTest b a)) (hw 1) (hm.add_iff.mpr ho.addNull))
  have hnu := hn.non_iff.mp (h.minimum_same hc (hw 7) (hm.non_iff.mpr ho.nonNull))
  have hma := hj.add_iff.mp (h.minimum hc
    (fun a b => not_congr (h.inclusion MeagreRegion b a)) (hw 3) (ht.add_iff.mpr ho.addMeagre))
  have hmu := hj.non_iff.mp (h.minimum_same hc (hw 4) (ht.non_iff.mpr ho.nonMeagre))
  exact ⟨rfl, hi, hj, hn.sigmaIdeal hna hnu omega_mem_aleph1In omega_mem_aleph1In,
    hj.baire.sigmaIdeal hma hmu omega_mem_aleph1In omega_mem_aleph1In, hna,
    hn.cov_iff.mp (h.minimum_same hc (hw 2) (hm.cov_iff.mpr ho.covNull)),
    minimum_unbounded_iff.mp (h.minimum_same hc (hw 3) (minimum_unbounded_iff.mpr ho.bounding)),
    hma, hmu, hj.cov_iff.mp (h.minimum_same hc (hw 5) (ht.cov_iff.mpr ho.covMeagre)),
    minimum_dominating_iff.mp (h.minimum_same hc (hw 6) (minimum_dominating_iff.mpr ho.dominating)),
    hj.cof_iff.mp (h.minimum hc (h.inclusion MeagreRegion) (hw 6) (ht.cof_iff.mpr ho.cofMeagre)),
    hnu, hn.cof_iff.mp (h.minimum hc (h.inclusion NullTest) (hw 8) (hm.cof_iff.mpr ho.cofNull)),
    minimum_continuum_iff.mp (h.minimum_same hc (hw 9) (minimum_continuum_iff.mpr ho.continuum))⟩

theorem SameReals.all_ties (h : SameReals M N) (hc : CHIn N) (hp : PatternIn M e) :
    PatternIn N ⊥ :=
  ⟨_, h.all_equal hc hp, fun _ => rfl⟩

end TopologyByExample.Forcing.Reflection
