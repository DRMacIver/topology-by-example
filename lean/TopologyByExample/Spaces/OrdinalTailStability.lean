/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailFirstHit
public import TopologyByExample.Spaces.OrdinalTailImages

/-!
# The exact stability threshold for arbitrary images

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

/-- The network bound on Tychonoff images admitting a lighter Tychonoff topology. -/
def ImageStable (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] (f : X → Y) (g : Y → Z),
    T35Space Y → T35Space Z → Continuous f → Function.Surjective f →
    Continuous g → Function.Bijective g → weight Z ≤ κ → networkWeight Y ≤ κ

variable {I : Type} [LinearOrder I] [Nonempty I] {κ : Cardinal.{0}}

theorem middle_unstable (h : Middle I) : ¬ImageStable (Space I) ℵ₀ := by
  obtain ⟨e⟩ := alternating h.1 h.2
  obtain ⟨D, _, hd, he⟩ := e.closed_discrete
  have := isDiscrete_iff_discreteTopology.mp hd
  obtain ⟨u⟩ := Cardinal.eq.mp (omega_card.trans he.symm)
  obtain ⟨f, hf, ht⟩ := e.hit_map u
  have hs : Function.Surjective f := by
    intro y
    exact ⟨_, (ht _).trans (u.apply_symm_apply y)⟩
  obtain ⟨g⟩ := (Cardinal.le_def D ℝ).mp
    (he.trans_le (aleph_one_le_continuum.trans_eq mk_real.symm))
  intro hw
  have hn := hw D (range g) f (Set.rangeFactorization g) inferInstance inferInstance hf hs
    continuous_of_discreteTopology
    ⟨fun _ _ hy ↦ g.injective (congrArg Subtype.val hy), rangeFactorization_surjective⟩
    (weight_eq_aleph0_iff.mpr inferInstance).le
  exact aleph0_lt_aleph_one.not_ge (he.symm.trans_le (network_discrete.trans hn))

variable [WellFoundedLT I]

theorem stability (hk : ℵ₀ ≤ κ) : ImageStable (Space I) κ ↔ Testable I κ := by
  constructor
  · intro hs
    by_contra hn
    unfold Testable at hn
    push Not at hn
    have he : κ = ℵ₀ := le_antisymm (le_of_not_gt (mt aleph_one_le_iff.mpr hn.2.2.not_ge)) hk
    exact middle_unstable ⟨hn.1, hn.2.1⟩ (he ▸ hs)
  intro ht Y Z _ _ f g _ _ hf hs hg hb hw
  have hm := image_bound ht (hg.comp hf) hw
  rw [(hb.2.comp hs).range_eq, mk_univ] at hm
  exact (networkWeight_le_card Y).trans (max_le hk ((mk_le_of_injective hb.1).trans hm))

end TopologyByExample.OrdinalTail
