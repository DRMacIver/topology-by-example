/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Families

/-!
# Acting on the positive parts of the internal algebras

The code map on positive values is itself a complete embedding of forcing
posets in the same ground model. Its reductions can be chosen principal,
using the original reduction property on regular open presentations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  {s t : ZFSet.{u}}

namespace ForcingPoset

theorem positive_regular (hs : s ∈ P.positive) : s ∈ P.regularCodes := (ZFSet.mem_sep.mp hs).1

theorem boolean_compat_openCode {a b : P.Values} (ha : a ∈ P.completion)
    (hb : b ∈ P.completion) :
    P.booleanPoset.Compat (P.openCode a) (P.openCode b) ↔ a ⊓ b ≠ ⊥ := by
  constructor
  · rintro ⟨s, hs, hsa, hsb⟩ h
    obtain ⟨c, _, hc, rfl⟩ := P.mem_positive.mp hs
    have hca := openCode_subset_iff.mp (P.boolean_le.mp hsa).2.2
    have hcb := openCode_subset_iff.mp (P.boolean_le.mp hsb).2.2
    exact hc (bot_unique ((le_inf hca hcb).trans h.le))
  · intro h
    have hca : a ≠ ⊥ := fun he ↦ h (bot_unique (inf_le_left.trans he.le))
    have hcb : b ≠ ⊥ := fun he ↦ h (bot_unique (inf_le_right.trans he.le))
    have hc := P.mem_positive.mpr ⟨_, openCode_inf_mem ha hb, h, rfl⟩
    exact ⟨_, hc,
      P.boolean_le.mpr ⟨hc, P.mem_positive.mpr ⟨_, ha, hca, rfl⟩,
        openCode_subset_iff.mpr inf_le_left⟩,
      P.boolean_le.mpr ⟨hc, P.mem_positive.mpr ⟨_, hb, hcb, rfl⟩,
        openCode_subset_iff.mpr inf_le_right⟩⟩

end ForcingPoset

namespace CompleteEmbedding

open ForcingPoset

variable (i : CompleteEmbedding P Q)

theorem mapCode_subset_iff (hs : s ∈ P.regularCodes) (ht : t ∈ P.regularCodes) :
    i.mapCode s ⊆ i.mapCode t ↔ s ⊆ t := by
  obtain ⟨a, _, rfl⟩ := P.mem_regularCodes.mp hs
  obtain ⟨b, _, rfl⟩ := P.mem_regularCodes.mp ht
  rw [mapCode_openCode, mapCode_openCode, openCode_subset_iff, openCode_subset_iff,
    values_le_iff]

theorem mapCode_compat_iff (hs : s ∈ P.regularCodes) (ht : t ∈ P.regularCodes) :
    Q.booleanPoset.Compat (i.mapCode s) (i.mapCode t) ↔ P.booleanPoset.Compat s t := by
  obtain ⟨a, ha, rfl⟩ := P.mem_regularCodes.mp hs
  obtain ⟨b, hb, rfl⟩ := P.mem_regularCodes.mp ht
  rw [mapCode_openCode, mapCode_openCode,
    boolean_compat_openCode (i.values_mem ha) (i.values_mem hb),
    boolean_compat_openCode ha hb, ← map_inf]
  exact ⟨fun h he ↦ h (by rw [he, map_bot]), i.values_ne_bot⟩

theorem mapCode_one : i.mapCode P.P = Q.P := by
  rw [← P.openCode_top, mapCode_openCode, map_top, Q.openCode_top]

theorem mapCode_reduction (ht : t ∈ Q.positive) :
    ∃ s ∈ P.positive, ∀ u ∈ P.positive, P.booleanPoset.Le u s →
      Q.booleanPoset.Compat (i.mapCode u) t := by
  obtain ⟨b, hb, hb', rfl⟩ := Q.mem_positive.mp ht
  obtain ⟨p, hp⟩ := i.presentation.reduction b hb'
  refine ⟨_, P.mem_positive.mpr ⟨_, principal_mem_completion (OrderDual.ofDual p).property,
    RO.principal_ne_bot _, rfl⟩, ?_⟩
  intro u hu hle
  obtain ⟨a, ha, ha', rfl⟩ := P.mem_positive.mp hu
  have h : a ≤ RO.principal p := openCode_subset_iff.mp (P.boolean_le.mp hle).2.2
  obtain ⟨r, hr⟩ := RO.ne_bot_iff.mp ha'
  obtain ⟨s, hsr, hsp⟩ := RO.mem_principal_iff.mp (RO.le_iff.mp h hr) r le_rfl
  have hs : RO.principal (i.condition s) ≤ i.values a := by
    rw [← values_principal]
    exact OrderHomClass.mono _ (RO.principal_le_iff.mpr (RO.mem_of_le hsr hr))
  rw [mapCode_openCode, boolean_compat_openCode (i.values_mem ha) hb]
  exact fun he ↦ hp s hsp (bot_unique ((inf_le_inf hs le_rfl).trans he.le))

/-- The induced complete embedding on positive internal Boolean values. -/
def onPositive : CompleteEmbedding P.booleanPoset Q.booleanPoset where
  fn := i.graph P.positive Q.positive
  fn_mem := i.graph_mem P.positive_mem Q.positive_mem
  isFunc := i.graph_isFunc i.mapCode_positive
  map_one := (i.graph_apply i.mapCode_positive P.positive_top).trans i.mapCode_one
  mono := by
    intro s hs t ht h
    rw [i.graph_apply i.mapCode_positive hs, i.graph_apply i.mapCode_positive ht]
    exact Q.boolean_le.mpr ⟨i.mapCode_positive hs, i.mapCode_positive ht,
      (i.mapCode_subset_iff (positive_regular hs) (positive_regular ht)).mpr
        (P.boolean_le.mp h).2.2⟩
  incompat := by
    intro s hs t ht h
    rw [i.graph_apply i.mapCode_positive hs, i.graph_apply i.mapCode_positive ht]
    exact fun hc ↦ h ((i.mapCode_compat_iff (positive_regular hs) (positive_regular ht)).mp hc)
  reduction := by
    intro t ht
    obtain ⟨s, hs, h⟩ := i.mapCode_reduction ht
    refine ⟨s, hs, fun u hu hle ↦ ?_⟩
    rw [i.graph_apply i.mapCode_positive hu]
    exact h u hu hle

theorem onPositive_apply (hs : s ∈ P.positive) :
    apply i.onPositive.fn s = i.mapCode s :=
  i.graph_apply i.mapCode_positive hs

end CompleteEmbedding

end TopologyByExample.Forcing
