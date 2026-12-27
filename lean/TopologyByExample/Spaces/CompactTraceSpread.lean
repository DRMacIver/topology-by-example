/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceOrdinary
public import TopologyByExample.Spaces.MooreTraceDevelopment
public import TopologyByExample.Theorems.CountableSpread

/-!
# Spread and closed discrete sets in ordinal trace extensions

The old copy is scattered and nonseparable, hence contains an uncountable
discrete subspace. When it fails the extent test the discrete subspace
can be taken closed. Cardinal bounds then constrain separation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.OrdinalData

open Set Topology TopologicalSpace Cardinal

variable (M : OrdinalData)

theorem not_countable_spread : ¬CountableSpread M.Space := by
  intro h
  have := countableSpread_of_embedding M.data.embedding.isEmbedding
  have := M.patches.scattered
  exact M.patches.not_separable
    (CompactHausdorff.scattered_ccc_separable ccc_of_countableSpread)

theorem discrete_size {D : Set M.Space} (h : ¬D.Countable) : #D = ℵ₁ :=
  le_antisymm (mk_set_le D |>.trans_eq M.cardinality)
    (aleph_one_le_iff.mpr (lt_of_not_ge (fun he ↦ h (le_aleph0_iff_set_countable.mp he))))

theorem large_discrete : ∃ D : Set M.Space, IsDiscrete D ∧ #D = ℵ₁ := by
  by_contra hn
  exact M.not_countable_spread ⟨fun D hd ↦ by_contra fun hc ↦
    hn ⟨D, hd, M.discrete_size hc⟩⟩

theorem complete_bound (h : CompletelyNormalSpace M.Space) :
    2 ^ (ℵ₁ : Cardinal.{0}) ≤ 𝔠 := by
  obtain ⟨D, hd, hs⟩ := M.large_discrete
  have := isDiscrete_iff_discreteTopology.mp hd
  rw [← hs]
  exact two_pow_mk_le_continuum_of_completelyNormalSpace

theorem not_completely_normal (hc : continuum.{0} = ℵ₁) : ¬CompletelyNormalSpace M.Space :=
  fun h ↦ (cantor ℵ₁).not_ge ((M.complete_bound h).trans_eq hc)

theorem closed_discrete (h : ¬M.patches.Catches) :
    ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ #D = ℵ₁ := by
  by_contra hn
  exact h (M.extent_iff.mp (countableExtent_iff.mpr fun D hc hd ↦
    by_contra fun he ↦ hn ⟨D, hc, hd, M.discrete_size he⟩))

theorem obstruction (h : ¬M.patches.Catches) (hc : continuum.{0} = ℵ₁) :
    ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, hd, hi, hs⟩ := M.closed_discrete h
  exact ⟨D, hd, hi, hc.le.trans_eq hs.symm⟩

theorem moore (h : ∃ A, M.patches.Carrier A ∧ A.Countable) : Develop.Moore M.Space := by
  obtain ⟨A, ha, hc⟩ := h
  have := ha.metrizable hc
  have : Develop.Moore M.patches.Space :=
    ⟨⟨inferInstance, inferInstance⟩, Develop.metric⟩
  exact M.data.moore

theorem gdelta (h : ∃ A, M.patches.Carrier A ∧ A.Countable) : GDeltaSpace M.Space := by
  obtain ⟨_, ha, hc⟩ := h
  exact M.data.gdelta_space_iff.mpr (ha.gdelta_iff.mpr hc)

theorem not_gdelta (h : ∃ A, M.patches.Carrier A ∧ ¬A.Countable) : ¬GDeltaSpace M.Space := by
  obtain ⟨_, ha, hc⟩ := h
  exact fun he ↦ hc (ha.gdelta_iff.mp (M.data.gdelta_space_iff.mp he))

end TopologyByExample.CompactTraces.OrdinalData
