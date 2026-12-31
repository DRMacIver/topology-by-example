/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Words
public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Evaluation
import Mathlib.Tactic

/-!
# An open presentation by a group of words

Embed the words using their totals in the compact completion and the
Bohr embeddings of all their truncations. For openness, change the total
by a letter added sufficiently far out. Its position goes to infinity
independently of the new total.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

variable {G K : Type} [CommGroup G] [CommGroup K] (e : G →* K)

/-- Ambient group of a presentation. -/
abbrev Room (G K : Type) [CommGroup G] := K × (OmegaOne → Cube (Word G))

/-- The completion coordinate and all the truncated words. -/
def record : Word G →* Room G K :=
  (e.comp (total G)).prod (MonoidHom.pi fun i ↦ (ev (Word G)).comp (truncation G i))

theorem record_injective : Function.Injective (record e) := by
  intro x y h
  obtain ⟨i, hx, hy⟩ := ((large_truncation x).and (large_truncation y)).exists
  rw [← hx, ← hy]
  exact ev_injective _ (congrFun (congrArg Prod.snd h) i)

variable [TopologicalSpace G] [TopologicalSpace K]

/-- The topology given by the presentation. -/
abbrev wordTopology := TopologicalSpace.induced (record e) inferInstance

theorem total_continuous (he : IsEmbedding e) :
    @Continuous (Word G) G (wordTopology e) _ (total G) := by
  let _ := wordTopology e
  exact he.isInducing.continuous_iff.mpr
    (continuous_fst.comp (show Continuous (record e) from continuous_induced_dom))

theorem total_open (he : Continuous e) : @IsOpenMap (Word G) G (wordTopology e) _ (total G) := by
  let _ := wordTopology e
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  let L : Filter (G × OmegaOne) := 𝓝 (total G x) ×ˢ atTop
  let a (p : G × OmegaOne) := x * letter G p.2 ((total G x)⁻¹ * p.1)
  have ha (p) : total G (a p) = p.1 := by
    simp [a, total_letter]
  have ht : Tendsto (record e ∘ a) L (𝓝 (record e x)) := by
    refine Tendsto.prodMk_nhds (mx := fun p ↦ (record e (a p)).1)
      (my := fun p ↦ (record e (a p)).2) ?_ (tendsto_pi_nhds.mpr fun i ↦ ?_)
    · exact ((he.tendsto _).comp tendsto_fst).congr fun p ↦ congrArg e (ha p).symm
    · exact tendsto_const_nhds.congr' (by
        filter_upwards [tendsto_snd.eventually (eventually_gt_atTop i)] with p hp
        change ev (Word G) (truncation G i x) = ev _ (truncation G i (x * letter _ p.2 _))
        rw [map_mul, truncate_letter hp, mul_one])
  have ha' : Tendsto a L (𝓝 x) := (IsEmbedding.induced
    (record_injective e)).isInducing.tendsto_nhds_iff.mpr ht
  have hm : ∀ᶠ p in 𝓝 (total G x) ×ˢ (atTop : Filter OmegaOne), a p ∈ U :=
    ha'.eventually (hu.eventually_mem hx)
  filter_upwards [hm.curry] with g hg
  obtain ⟨i, hi⟩ := hg.exists
  exact ⟨a (g, i), hi, ha _⟩

end TopologyByExample.OpenProblems.Resolved.CompactHulls
