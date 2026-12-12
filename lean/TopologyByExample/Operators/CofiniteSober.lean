/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Theorems.SmallClasses

/-!
# Sobriety and coherence of cofinite-point extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- An irreducible closed subset meeting the old space has a dense trace there. -/
theorem soberSpace_iff : SoberSpace (CofinitePoint X) ↔ SoberSpace X := by
  constructor
  · intro h
    exact { toQuasiSober := openEmbedding.quasiSober, toT0Space := t0Space_iff.mp h.toT0Space }
  intro h
  refine { toT0Space := t0Space_iff.mpr h.toT0Space, sober := ?_ }
  intro F hir hc
  by_cases hm : (F ∩ range base).Nonempty
  · obtain ⟨x, hx⟩ := QuasiSober.sober (hir.preimage openEmbedding hm)
      (hc.preimage openEmbedding.continuous)
    refine ⟨base x, le_antisymm (hc.closure_subset_iff.mpr (singleton_subset_iff.mpr hx.mem)) ?_⟩
    rw [← image_singleton, ← closure_image_closure openEmbedding.continuous, hx.def,
      image_preimage_eq_inter_range]
    exact subset_closure_inter_of_isPreirreducible_of_isOpen hir.2 openEmbedding.isOpen_range hm
  have hsub : F ⊆ {point} := by
    rintro (_ | x) hx
    · rfl
    · exact (hm ⟨_, hx, x, rfl⟩).elim
  obtain ⟨x, hx⟩ := hir.nonempty
  exact ⟨point, le_antisymm (hc.closure_subset_iff.mpr
    (singleton_subset_iff.mpr ((show x = point from hsub hx) ▸ hx))) (hsub.trans subset_closure)⟩

/-- If the base is KC, coherence forces its compact subsets to be finite. -/
theorem anticompact_of_coherent [KCSpace X] (h : CoherentSpace (CofinitePoint X)) :
    AnticompactSpace X where
  finite_of_isCompact K hk := by
    have : T1Space X := ⟨fun x ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
    have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
    have hd : IsDiscrete K := by
      apply isDiscrete_iff_forall_subset_exists_isOpen.mpr
      intro S hs
      have hc : IsCompact (K \ S) := by
        apply openEmbedding.isEmbedding.isCompact_iff.mpr
        have he : base '' (K \ S) = base '' K ∩ insert point (base '' (K \ S)) := by
          refine Subset.antisymm (subset_inter (image_mono sdiff_subset) (subset_insert _ _)) ?_
          rintro _ ⟨⟨x, _, rfl⟩, hx⟩
          exact hx.resolve_left (by simp)
        rw [he]
        exact h.isCompact_inter _ _ (hk.image openEmbedding.continuous)
          (SmythPowerdomain.isSaturated_of_t1Space _) (compact_of_mem (mem_insert _ _))
          (SmythPowerdomain.isSaturated_of_t1Space _)
      refine ⟨_, (KCSpace.isClosed_of_isCompact _ hc).isOpen_compl, ?_⟩
      grind
    have := isDiscrete_iff_discreteTopology.mp hd
    have := isCompact_iff_compactSpace.mp hk
    exact finite_coe_iff.mp finite_of_compact_of_discrete

/-- The extension is KC exactly when the original space is discrete. -/
theorem kcSpace_iff : KCSpace (CofinitePoint X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    apply discreteTopology_iff_forall_isOpen.mpr
    intro S
    have hc := h.isClosed_of_isCompact (insert point (base '' Sᶜ)) (compact_of_mem (mem_insert _ _))
    have ho := hc.isOpen_compl.preimage openEmbedding.continuous
    simpa [preimage_compl, preimage_image_eq _ openEmbedding.injective,
      show base ⁻¹' insert point (base '' Sᶜ) = Sᶜ by
        ext x
        simp] using ho
  intro h
  have := t2Space_iff.mpr h
  exact ⟨fun _ hk ↦ hk.isClosed⟩

end TopologyByExample.CofinitePoint
