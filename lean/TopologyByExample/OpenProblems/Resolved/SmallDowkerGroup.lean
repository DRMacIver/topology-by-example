/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.FortSpaces
import Mathlib.SetTheory.Cardinal.Free
import TopologyByExample.Spaces.CarvalhoRodriguesDowker
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.TinyBundle011

/-!
# A small topological group which is neither normal nor countably metacompact

Take the product of the Carvalho–Rodrigues Dowker space with a convergent
sequence and its limit. The product contains the Dowker space as a closed
subspace, and by Dowker's argument normality of the product would force
countable paracompactness of the Dowker space. Markov's free topological group
on the product contains the product as a closed subspace, so inherits both
failures. Its cardinality is still ℵ₂.

The theorems assume the statement certified by `Forcing.twoGapsConsistentWithZFC`.
Only its consequence ℵ₂ < 𝔠 is used.

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, Theorem D.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal Topology Function Filter
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined Spaces.CarvalhoRodriguesDowker

variable (h : continuum.{0} = aleph 7 ∧ aleph.{0} ω ≤ 2 ^ continuum.{0})

include h

private theorem dowker_small : #CarvalhoRodriguesDowkerPSpace < 𝔠 := by
  rw [card_eq_aleph_two, h.1]
  exact aleph_lt_aleph.mpr (by exact_mod_cast (show (2 : ℕ) < 7 by decide))

/-- A completely regular example failing countable metacompactness. -/
public theorem op8688_of_two_gaps : Curated100Frontier8688 := by
  have := normalSpace
  exact ⟨CarvalhoRodriguesDowkerPSpace, inferInstance, dowker_small h, inferInstance,
    not_countablyMetacompactSpace⟩

/-- The regular version. -/
public theorem op8962_of_two_gaps : Curated100Frontier8962 := by
  obtain ⟨X, t, hc, _, hn⟩ := op8688_of_two_gaps h
  exact ⟨X, t, hc, inferInstance, hn⟩

private theorem small_dowker_group :
    ∃ (G : Type) (_ : TopologicalSpace G), AdmitsTopologicalGroupStructure G ∧ #G < 𝔠 ∧
      ¬ CountablyMetacompactSpace G ∧ ¬ NormalSpace G := by
  let X := CarvalhoRodriguesDowkerPSpace
  let Y := X × OnePoint ℕ
  have := normalSpace
  have he : IsClosedEmbedding (FreeTopGroup.ι : Y → FreeTopGroup Y) :=
    FreeTopGroup.isClosedEmbedding_ι
  have hi : LeftInverse Prod.fst (fun x : X ↦ (x, (OnePoint.infty : OnePoint ℕ))) := fun _ ↦ rfl
  refine ⟨FreeTopGroup Y, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, ?_, ?_, ?_⟩
  · have ho : #(OnePoint ℕ) ≤ ℵ₀ := mk_le_aleph0 (α := Option ℕ)
    have hx : ℵ₀ ≤ #X := by
      rw [card_eq_aleph_two]
      exact aleph0_le_aleph _
    have hy : #Y ≤ #X := by
      rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le hx le_rfl (ho.trans hx)
    exact (mk_freeGroup Y).trans_le (max_le hy hx) |>.trans_lt (dowker_small h)
  · intro _
    exact not_countablyMetacompactSpace
      (he.comp (hi.isClosedEmbedding continuous_fst
        (continuous_id.prodMk continuous_const))).countablyMetacompactSpace
  · intro _
    have : NormalSpace (X × OnePoint ℕ) := he.normalSpace
    have ht := OnePoint.tendsto_coe_infty (X := ℕ)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
    have : CountablyParacompactSpace X :=
      countablyParacompactSpace_of_normalSpace_prod_of_tendsto OnePoint.coe_ne_infty ht
    exact not_countablyMetacompactSpace inferInstance

/-- A group below the continuum failing countable metacompactness. -/
public theorem op8698_of_two_gaps : Curated100Frontier8698 := by
  obtain ⟨G, t, hg, hc, hn, -⟩ := small_dowker_group h
  exact ⟨G, t, hg, hc, hn⟩

/-- The same group fails countable paracompactness. -/
public theorem op9047_of_two_gaps : Curated100Frontier9047 := by
  obtain ⟨G, t, hg, hc, hn⟩ := op8698_of_two_gaps h
  exact ⟨G, t, hg, hc, fun _ ↦ hn inferInstance⟩

/-- The same group fails metacompactness. -/
public theorem op9600_of_two_gaps : Curated100Frontier9600 := by
  obtain ⟨G, t, hg, hc, hn⟩ := op8698_of_two_gaps h
  exact ⟨G, t, hg, hc, fun _ ↦ hn inferInstance⟩

/-- The same group fails hereditary paracompactness. -/
public theorem op9315_of_two_gaps : Curated100Frontier9315 := by
  obtain ⟨G, t, hg, hc, hn⟩ := op9600_of_two_gaps h
  refine ⟨G, t, hg, hc, fun _ ↦ ?_⟩
  have := CompactHausdorff.hereditarilyParacompact_paracompact (X := G)
  exact hn inferInstance

/-- A nonnormal group below the continuum. -/
public theorem op9510_of_two_gaps : Curated100Frontier9510 := by
  obtain ⟨G, t, hg, hc, -, hn⟩ := small_dowker_group h
  exact ⟨G, t, hg, hc, hn⟩

/-- The same group fails complete normality. -/
public theorem op9669_of_two_gaps : Curated100Frontier9669 := by
  obtain ⟨G, t, hg, hc, hn⟩ := op9510_of_two_gaps h
  exact ⟨G, t, hg, hc, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
