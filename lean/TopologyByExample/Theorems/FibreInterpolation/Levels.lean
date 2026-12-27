/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Projection

/-!
# Continuous partitions near the top Whitney level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension
open OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
  {w : NonemptyCompacts X → ℝ}

/-- Every neighbourhood of the largest compactum contains whole intermediate levels. -/
theorem high_level (hw : Continuous w) (hm : StrictMono w) (ht : 0 < w ⊤)
    {p : NonemptyCompacts X → Prop} (hp : ∀ᶠ K in 𝓝 ⊤, p K) :
    ∃ t, 0 < t ∧ t < w ⊤ ∧ ∀ K, w K = t → p K := by
  obtain ⟨V, hv, ho, htop⟩ := mem_nhds_iff.mp hp
  rcases (Vᶜ).eq_empty_or_nonempty with he | he
  · obtain ⟨t, ht₀, ht₁⟩ := exists_between ht
    exact ⟨t, ht₀, ht₁, fun K _ ↦ hv (Classical.byContradiction fun h ↦
      (show K ∉ Vᶜ by rw [he]; simp) h)⟩
  obtain ⟨A, ha, hmax⟩ := ho.isClosed_compl.isCompact.exists_isMaxOn he hw.continuousOn
  have hlt : A < ⊤ := lt_top_iff_ne_top.mpr (fun e ↦ ha (e ▸ htop))
  obtain ⟨t, h₁, h₂⟩ := exists_between (max_lt ht (hm hlt))
  refine ⟨t, (le_max_left _ _).trans_lt h₁, h₂, fun K hK ↦ hv ?_⟩
  by_contra h
  exact ((le_max_right _ _).trans_lt h₁).not_ge (hK.symm.trans_le (hmax h))

omit [CompactSpace X] [ConnectedSpace X] in
/-- Intermediate Whitney levels have no singleton parts. -/
theorem fibre_of_positive (hn : HasNestedSubcontinua X) (hf : FineChains X)
    (hz : ∀ x : X, w {x} = 0) {F : NonemptyCompacts X}
    (hc : IsConnected (F : Set X)) (hp : 0 < w F) : Fibre (F : Set X) := by
  refine ⟨F.isCompact, hc, ?_, hn.of_injective continuous_subtypeVal Subtype.val_injective,
    hf.restrict hc⟩
  obtain ⟨x, hx⟩ := F.nonempty
  by_contra h
  have e : F = {x} := by
    apply le_antisymm _ (NonemptyCompacts.singleton_le_iff.mpr hx)
    intro y hy
    exact (NonemptyCompacts.mem_singleton y x).mpr
      (Classical.byContradiction fun he ↦
        h ⟨⟨⟨y, hy⟩, ⟨x, hx⟩, fun h' ↦ he (congrArg Subtype.val h')⟩⟩)
  exact hp.ne' (e ▸ hz x)

omit [CompactSpace X] [ConnectedSpace X] in
/-- The map to the range of a fixed positive Whitney level is a projection with
nondegenerate fibres. -/
theorem projection_of_level (hn : HasNestedSubcontinua X) (hf : FineChains X)
    (hm : StrictMono w) (hz : ∀ x : X, w {x} = 0) {t : ℝ} (ht : 0 < t)
    (q : X → NonemptyCompacts X) (hq : Continuous q)
    (hl : ∀ x, x ∈ q x ∧ IsConnected (q x : Set X) ∧ w (q x) = t) :
    ∃ d : Projection X (range q), ∀ b, d.part b = b.val := by
  have h (b : range q) : IsConnected (b.val : Set X) ∧ w b.val = t := by
    obtain ⟨_, x, rfl⟩ := b
    exact (hl x).2
  refine ⟨⟨Set.rangeFactorization q, Subtype.val, hq.rangeFactorization,
    continuous_subtypeVal, ?_, ?_, ?_⟩, fun _ ↦ rfl⟩
  · intro x b
    constructor
    · intro hx
      exact Subtype.ext (level_unique hn hm (hl x).2.1 (h b).1
        ⟨x, (hl x).1, hx⟩ ((hl x).2.2.trans (h b).2.symm))
    · rintro rfl
      exact (hl x).1
  · exact fun b ↦ fibre_of_positive hn hf hz (h b).1 (ht.trans_eq (h b).2.symm)
  · exact fun b K hk hc ↦ hn K _ hk hc b.val.isCompact (h b).1.2

end TopologyByExample.FibreInterpolation
