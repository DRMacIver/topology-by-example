/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.DiagonalWeight
public import TopologyByExample.Theorems.CompactTests.DoubledPoint

/-!
# Diagonal tests for a doubled point

Over a Hausdorff base a diagonal probe into the doubled space amounts to a probe
into the base for which the fibre of the split point is not open. Its image gives
a compact subspace of no greater weight in which that point is nonisolated.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals WithOrigins Charts

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {κ : Cardinal.{u}}

/-- When the first projection's fibre over the split point is open, coincidence
off that fibre is closed. The remaining coincidence set is closed as well,
being a finite union of intersections of closed fibres. -/
theorem isClosed_equalizer_of_isOpen_fibre {p : X} {K : Type u} [TopologicalSpace K]
    (f g : C(K, WithOrigins X p Bool)) (ho : IsOpen ((proj ∘ f) ⁻¹' {p})) :
    IsClosed {x | f x = g x} := by
  have he : {x | f x = g x} =
      ({x | proj (f x) = proj (g x)} ∩ ((proj ∘ f) ⁻¹' {p})ᶜ) ∪
        ⋃ i : Bool, f ⁻¹' {origin i} ∩ g ⁻¹' {origin i} := by
    ext x
    change f x = g x ↔ (proj (f x) = proj (g x) ∧ proj (f x) ≠ p) ∨ _
    constructor
    · intro h
      by_cases hp : proj (f x) = p
      · obtain ⟨a, i, ha⟩ := exists_mk (f x)
        rw [← ha, proj_mk] at hp
        subst a
        exact Or.inr (mem_iUnion.mpr ⟨i, ha.symm, h.symm.trans ha.symm⟩)
      · exact Or.inl ⟨congrArg proj h, hp⟩
    · rintro (⟨h, hp⟩ | h)
      · obtain ⟨a, i, ha⟩ := exists_mk (f x)
        obtain ⟨b, j, hb⟩ := exists_mk (g x)
        rw [← ha, ← hb, proj_mk, proj_mk] at h
        rw [← ha, proj_mk] at hp
        rw [← ha, ← hb, ← h]
        exact mk_eq_mk_of_ne hp i j
      · obtain ⟨i, hi, hj⟩ := mem_iUnion.mp h
        exact (show f x = origin i from hi).trans (Eq.symm hj)
  rw [he]
  exact ((isClosed_eq (continuous_proj.comp f.continuous)
    (continuous_proj.comp g.continuous)).inter ho.isClosed_compl).union
      (isClosed_iUnion_of_finite fun _ ↦ (isClosed_singleton.preimage f.continuous).inter
        (isClosed_singleton.preimage g.continuous))

/-- Diagonal probes for the doubled space can always be taken as the two sheets
of a single map into the original space. -/
theorem hasDiagonalProbeAtMost_doubled_iff (p : X) :
    HasDiagonalProbeAtMost (WithOrigins X p Bool) κ ↔
      ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K),
        weight K ≤ κ ∧ ∃ f : C(K, X), ¬ IsOpen (f ⁻¹' {p}) := by
  constructor
  · rintro ⟨K, t, hc, ht, hw, f, g, hn⟩
    exact ⟨K, t, hc, ht, hw, ⟨proj ∘ f, continuous_proj.comp f.continuous⟩,
      fun ho ↦ hn (isClosed_equalizer_of_isOpen_fibre f g ho)⟩
  · rintro ⟨K, t, hc, ht, hw, f, hn⟩
    refine ⟨K, t, hc, ht, hw, (sheet p false).comp f, (sheet p true).comp f, ?_⟩
    change ¬ IsClosed (f ⁻¹' {x | (chart false : X → WithOrigins X p Bool) x = chart true x})
    rwa [chart_equalizer Bool.false_ne_true, preimage_compl, isClosed_compl_iff]

/-- The diagonal threshold at a doubled point is determined by the compact
subspaces in which the split point is nonisolated. -/
theorem hasDiagonalProbeAtMost_doubled_iff_compact (p : X) :
    HasDiagonalProbeAtMost (WithOrigins X p Bool) κ ↔
      ∃ A : Set X, IsCompact A ∧ weight A ≤ κ ∧ ¬ IsOpen ((Subtype.val : A → X) ⁻¹' {p}) := by
  rw [hasDiagonalProbeAtMost_doubled_iff]
  constructor
  · rintro ⟨K, _, _, _, hw, f, hn⟩
    have hc := isCompact_range f.continuous
    have := isCompact_iff_compactSpace.mp hc
    exact ⟨range f, hc, (weight_le_of_surjective f.continuous.rangeFactorization
      rangeFactorization_surjective).trans hw, fun ho ↦
        hn (ho.preimage f.continuous.rangeFactorization)⟩
  · rintro ⟨A, hc, hw, hn⟩
    exact ⟨A, inferInstance, isCompact_iff_compactSpace.mp hc, inferInstance, hw,
      ContinuousMap.subtypeVal A, hn⟩

/-- At any nonisolated point, the base itself supplies a diagonal probe. -/
theorem hasDiagonalProbeAtMost_doubled [CompactSpace X] (p : X) [(𝓝[≠] p).NeBot] :
    HasDiagonalProbeAtMost (WithOrigins X p Bool) (weight X) :=
  ⟨X, inferInstance, inferInstance, inferInstance, le_rfl, sheet p false, sheet p true,
    not_isClosed_equalizer Bool.false_ne_true⟩

end TopologyByExample.CondensedTopology.Weight
