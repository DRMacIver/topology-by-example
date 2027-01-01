/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.PairedImage
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The quotient test for paired limits

On a Hausdorff space the fourth α-property at each collapsed
convergent sequence detects exactly the selection of paired
diagonals for iterated limits. Constant sequences are allowed.
The resulting property holds in every proper image with
first-countable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha


universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X]

private theorem countable_compact_first {K : Set X}
    (hk : IsCompact K) (hc : K.Countable) : FirstCountableTopology K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Countable K := hc
  have : SecondCountableTopology K := secondCountableTopology_of_countable_of_locallyCompact_of_t2
  infer_instance

/-- The map collapsing one compact first-countable subspace is
proper with first-countable fibres. -/
theorem proper_collapse {K : Set X} (hk : IsCompact K) (hb : FirstCountableTopology K) :
    IsProperMap (Collapse.mk K) ∧
      ∀ z, FirstCountableTopology (Collapse.mk K ⁻¹' {z}) := by
  have he (z : Collapse K) :
      IsCompact (Collapse.mk K ⁻¹' {z}) ∧ FirstCountableTopology (Collapse.mk K ⁻¹' {z}) := by
    obtain ⟨x, rfl⟩ := Collapse.surjective_mk z
    by_cases hx : x ∈ K
    · have h : Collapse.mk K ⁻¹' {Collapse.mk K x} = K :=
        Set.ext fun _ ↦ ⟨fun he ↦ Collapse.mem_of_mk_eq_mk_of_mem he hx,
          fun hz ↦ Collapse.mk_eq_mk_of_mem hz hx⟩
      rw [h]
      exact ⟨hk, hb⟩
    have h : Collapse.mk K ⁻¹' {Collapse.mk K x} = {x} :=
      Set.ext fun z ↦ ⟨fun he ↦ (Collapse.eq_of_mk_eq_mk_of_notMem
        (show Collapse.mk K x = Collapse.mk K z from Eq.symm he) hx).symm,
        fun he ↦ congrArg _ (show z = x from he)⟩
    rw [h]
    exact ⟨isCompact_singleton, countable_compact_first isCompact_singleton (countable_singleton x)⟩
  exact ⟨isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨Collapse.continuous_mk, Collapse.isClosedMap_mk hk.isClosed, fun z ↦ (he z).1⟩,
    fun z ↦ (he z).2⟩

/-- The fourth α-property at all collapsed convergent sequences is
equivalent to paired selection for all iterated limits. -/
theorem pairedLimits_iff_sequence_quotient :
    PairedLimits X ↔ ∀ (x : X) (u : ℕ → X), Tendsto u atTop (𝓝 x) →
      Selects .four (Collapse.mk (insert x (range u)) x) := by
  constructor
  · intro h x u ht
    have hk := ht.isCompact_insert_range
    obtain ⟨hp, hb⟩ := proper_collapse hk
      (countable_compact_first hk ((countable_range _).insert _))
    exact (h.proper_image hp Collapse.surjective_mk hb).four.out _
  intro h x s u hs ht
  let K := insert x (range u)
  have he : Collapse.mk K ⁻¹' {Collapse.mk K x} = K :=
    Set.ext fun _ ↦ ⟨fun hz ↦ Collapse.mem_of_mk_eq_mk_of_mem hz (mem_insert _ _),
      fun hz ↦ Collapse.mk_eq_mk_of_mem hz (mem_insert _ _)⟩
  have hk := ht.isCompact_insert_range
  apply paired_of_collapsed_limits Collapse.continuous_mk (Collapse.isClosedMap_mk hk.isClosed)
    _ _ (h x u ht) rfl (fun n ↦ Collapse.mk_eq_mk_of_mem
      (Or.inr (mem_range_self n)) (mem_insert _ _)) hs ht
  · rw [he]
    exact hk
  rw [he]
  exact countable_compact_first hk ((countable_range _).insert _)

/-- Equivalently, test the fourth α-property on all proper images
with first-countable fibres. -/
theorem pairedLimits_iff_proper :
    PairedLimits X ↔ ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y), IsProperMap f →
      Surjective f → (∀ z, FirstCountableTopology (f ⁻¹' {z})) → Space .four Y := by
  refine ⟨fun h _ _ _ hp hs hb ↦ (h.proper_image hp hs hb).four,
    fun h ↦ pairedLimits_iff_sequence_quotient.mpr fun _ _ ht ↦ ?_⟩
  have hk := ht.isCompact_insert_range
  obtain ⟨hp, hb⟩ := proper_collapse hk
    (countable_compact_first hk ((countable_range _).insert _))
  exact (h _ _ hp Collapse.surjective_mk hb).out _

end TopologyByExample.Alpha
