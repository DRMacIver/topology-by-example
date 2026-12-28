/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTopology

/-!
# Completeness of the motion group

Limits in both directions are mutual inverses, and preserve entire curves by local uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Motion

theorem closed_curves : IsClosed {f : C(V, V) | Curves f} := by
  refine isClosed_iff_clusterPt.mpr ?_
  intro f hf
  let s := {f : C(V, V) | Curves f}
  have : (𝓝[s] f).NeBot := hf
  intro γ hγ
  let c : C(ℂ, V) := ⟨γ, hγ.continuous⟩
  have ht : Tendsto (fun g : C(V, V) ↦ g.comp c) (𝓝[s] f) (𝓝 (f.comp c)) :=
    (tendsto_nhdsWithin_of_tendsto_nhds (tendsto_id : Tendsto id (𝓝 f) (𝓝 f))).compCM
      tendsto_const_nhds
  have hu := ContinuousMap.tendsto_iff_tendstoLocallyUniformly.mp ht
  rw [← differentiableOn_univ]
  exact hu.tendstoLocallyUniformlyOn.differentiableOn
    (eventually_mem_nhdsWithin.mono fun g hg ↦ (hg γ hγ).differentiableOn) isOpen_univ

theorem closed_embedding : IsClosedEmbedding pair := by
  refine ⟨embed_pair, ?_⟩
  have h₁ : Continuous fun p : C(V, V) × C(V, V) ↦ p.1.comp p.2 :=
    continuous_fst.compCM continuous_snd
  have h₂ : Continuous fun p : C(V, V) × C(V, V) ↦ p.2.comp p.1 :=
    continuous_snd.compCM continuous_fst
  have e : range pair = {p | Curves p.1 ∧ Curves p.2 ∧
      p.1.comp p.2 = ContinuousMap.id V ∧ p.2.comp p.1 = ContinuousMap.id V} := by
    ext ⟨f, g⟩
    constructor
    · rintro ⟨a, ha⟩
      rw [← ha]
      exact ⟨a.direct, a.backward, ContinuousMap.ext (apply_inv a),
        ContinuousMap.ext (inv_apply a)⟩
    · rintro ⟨hf, hg, hfg, hgf⟩
      let e : V ≃ₜ V :=
        { toFun := f
          invFun := g
          left_inv := fun x ↦ DFunLike.congr_fun hgf x
          right_inv := fun x ↦ DFunLike.congr_fun hfg x }
      exact ⟨⟨e, hf, hg⟩, rfl⟩
  rw [e]
  exact (closed_curves.preimage continuous_fst).inter
    ((closed_curves.preimage continuous_snd).inter
      ((isClosed_eq h₁ continuous_const).inter (isClosed_eq h₂ continuous_const)))

theorem map_complete : IsCompletelyMetrizableSpace C(V, V) :=
  IsCompletelyMetrizableSpace.of_completeSpace_metrizable

instance : IsCompletelyMetrizableSpace Motion := by
  have := map_complete
  exact closed_embedding.IsCompletelyMetrizableSpace

end Motion

end TopologyByExample.VerticalBernstein
