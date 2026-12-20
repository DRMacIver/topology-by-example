/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import all TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
import TopologyByExample.Theorems.CompactHausdorffClasses
import all TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.TinyBundle061

/-!
# Embeddings in the remainder of the integers under CH

Apply the closed P-set embedding theorem to a singleton and the ordinary embedding
theorem to basically disconnected compacta. A clopen partition of a punctured
remainder supplies a bounded continuous function with no extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemainderEmbeddingConsequences

open Solutions.AgySetTheoryWave12C Solutions.AgySetTheoryWave12D2

/-- TBE-OP-0981 has a singleton witness under CH. -/
public theorem op0981 (h : continuum.{0} = ℵ₁) :
    EncyclopediaAndHandbook.ZfcCccClosedPSetInOmegaStar := by
  obtain ⟨e, -, hc, hp⟩ := everyCompactZdFspaceWeightCEmbedsAsPset_of_ch h
    Unit inferInstance inferInstance inferInstance inferInstance CompactHausdorff.finite_t1_fSpace
    ((Solutions.TbeOp3216.topWeight_le_aleph0 Unit).trans aleph0_le_continuum)
  have : Countable (range e) := (countable_range e).to_subtype
  refine ⟨range e, range_nonempty _, ⟨hc, ?_⟩, topCellularity_le_aleph0_of_separableSpace _⟩
  intro G hg he
  obtain ⟨U, ho, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hg
  exact hp U fun n ↦ ⟨ho n, he.trans (iInter_subset U n)⟩

/-- TBE-OP-2555 fails under CH since basic disconnectedness supplies both needed properties. -/
public theorem not_op2555 (h : continuum.{0} = ℵ₁) :
    ¬ Opit1SetTheoretic.HartVanMillBasicallyDisconnectedWeightCNotInBetaNatRemainder := by
  rintro ⟨X, t, hc, ht, hw, hb, hn⟩
  have : BasicallyDisconnectedSpace X := by
    constructor
    intro U hu
    obtain ⟨f, hf⟩ := cozero_repr hu
    exact hb U ⟨f, hf.symm⟩
  have : ZeroSetFSpace X := basicallyDisconnected_zeroSetF
  exact hn (everyCompactZdFspaceWeightCEmbedsBetaNatRemainder_of_ch h X t hc ht
    SatC.zeroDimensional_of_basicallyDisconnected zeroSetF_fSpace hw.le)

/-- TBE-OP-1306 follows from the two wings at any point under CH. -/
public theorem op1306 (h : continuum.{0} = ℵ₁) :
    EncyclopediaAndHandbook.ZfcPointOmegaStarComplementNotCStarEmbedded := by
  obtain ⟨p, -⟩ := exists_free_ultrafilter_mem (A := univ) infinite_univ
  obtain ⟨U, V, hu, hv, hd, he, hpu, hpv⟩ :=
    exists_clopen_partition_punctured_betaNatRemainder_of_ch h p
  let D := ({p}ᶜ : Set BetaNatRemainder)
  let A : Set D := Subtype.val ⁻¹' U
  have ha : IsClopen A := by
    refine ⟨isOpen_compl_iff.mp ?_, hu.preimage continuous_subtypeVal⟩
    have : Aᶜ = (Subtype.val : D → BetaNatRemainder) ⁻¹' V := by
      ext x
      have hx : x.val ∈ U ∪ V := he.symm ▸ x.property
      exact ⟨fun hn ↦ hx.resolve_left hn, fun hy hz ↦ disjoint_left.mp hd hz hy⟩
    rw [this]
    exact hv.preimage continuous_subtypeVal
  let f : C(D, ℝ) := ⟨A.indicator fun _ ↦ 1, ha.continuous_indicator continuous_const⟩
  refine ⟨p, fun hc ↦ ?_⟩
  obtain ⟨g, hg⟩ := hc f ⟨1, fun x ↦ by
    by_cases hx : x ∈ A <;> simp [f, hx]⟩
  have h1 : g p = 1 := by
    refine closure_minimal (t := g ⁻¹' {1}) ?_ (isClosed_singleton.preimage g.continuous) hpu
    intro x hx
    let y : D := ⟨x, by rw [show D = U ∪ V from he.symm]; exact Or.inl hx⟩
    exact (hg y).trans (indicator_of_mem (show y ∈ A from hx) (fun _ ↦ (1 : ℝ)))
  have h0 : g p = 0 := by
    refine closure_minimal (t := g ⁻¹' {0}) ?_ (isClosed_singleton.preimage g.continuous) hpv
    intro x hx
    let y : D := ⟨x, by rw [show D = U ∪ V from he.symm]; exact Or.inr hx⟩
    have hy : y ∉ A := fun hz ↦ disjoint_left.mp hd hz hx
    exact (hg y).trans (indicator_of_notMem hy (fun _ ↦ (1 : ℝ)))
  exact one_ne_zero (h1.symm.trans h0)

end TopologyByExample.OpenProblems.Resolved.RemainderEmbeddingConsequences
