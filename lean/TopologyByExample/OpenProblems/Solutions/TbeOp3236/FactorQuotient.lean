/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.MetricFactor
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.OrbitQuotient

/-!
# Metrizable factors of the action of a compact stabilizer

A subgroup given as the zero set of a continuous gauge defines a metrizable orbit space
above the metrizable quotient by the full stabilizer.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- For a compact acting group with metrizable orbit space, a closed subgroup detected by
a single continuous nonnegative gauge has metrizable orbit space. -/
theorem factor_metrizable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G] [T2Space G]
    {K : Set G} (hK : IsCompact K) (H : Subgroup G) (hc : IsCompact (H : Set G))
    (hH : ∀ h ∈ H, ∀ k ∈ K, k * h ∈ K) [MetrizableSpace (OrbitSpace K H)]
    (N : Subgroup H) (d : H → ℝ) (hd : Continuous d) (hpos : ∀ h, 0 ≤ d h)
    (hz : ∀ h, d h = 0 ↔ h ∈ N) : MetrizableSpace (OrbitSpace K (N.map H.subtype)) := by
  let J := N.map H.subtype
  have hJH : J ≤ H := by
    rintro _ ⟨g, -, rfl⟩
    exact g.property
  have hJ : ∀ h ∈ J, ∀ k ∈ K, k * h ∈ K := fun h hh => hH h (hJH hh)
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have hclosed : IsClosed (N : Set H) := by
    have he : (N : Set H) = d ⁻¹' {0} := by ext h; exact (hz h).symm
    rw [he]
    exact isClosed_singleton.preimage hd
  have hcomp : IsCompact (J : Set G) := hclosed.isCompact.image continuous_subtypeVal
  let _ := orbitSpace_t2 hK J hcomp hJ
  have hp := orbitMap_openQuotient J hJ
  let b : OrbitSpace K J → OrbitSpace K H := Quotient.lift (orbitMap H) (by
    rintro x y ⟨g, hg, he⟩
    exact (orbitMap_eq H x y).mpr ⟨g, hJH hg, he⟩)
  have hb : Continuous b :=
    hp.isQuotientMap.continuous_iff.mpr (orbitMap_openQuotient H hH).continuous
  let act (p : K × H) : K := ⟨p.1.val * p.2.val, hH _ p.2.property _ p.1.property⟩
  have ha : Continuous act :=
    ((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  apply metrizable_orbit_factor (orbitMap J) hp.continuous hp.surjective b hb act ha d hd
  · intro x y he
    obtain ⟨h, hh, hxy⟩ := (orbitMap_eq H x y).mp he
    exact ⟨⟨h, hh⟩, congrArg (orbitMap J) (Subtype.ext hxy)⟩
  · intro x h
    have he : orbitMap J x = orbitMap J (act (x, h)) ↔ h ∈ N := by
      rw [orbitMap_eq]
      constructor
      · rintro ⟨_, ⟨v, hv, rfl⟩, ht⟩
        exact (show v = h from Subtype.ext (mul_left_cancel ht)) ▸ hv
      · exact fun hh => ⟨h.val, ⟨h, hh, rfl⟩, rfl⟩
    rw [ne_eq, he, ← hz]
    exact ⟨fun hp => hp.ne', fun hne => (hpos h).lt_of_ne (Ne.symm hne)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
