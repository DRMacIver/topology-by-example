/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Closed
import Mathlib.Tactic

/-!
# Continuous bijections and open quotients of groups in class S

The Bohr topology refines every precompact Hausdorff abelian group
topology and, under the continuum hypothesis, gives a group in class S.
For an open quotient, instead use the total map on the group of words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

open Opit2Ch38To55

/-- Question 30(iii) under CH, using the same abstract group. -/
theorem op2396 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    DikranjanShakhmatovPrecompactAbelianBijectiveImageOfClassS := by
  intro G _ t h ht
  let s := TopologicalSpace.induced (ev G) inferInstance
  have he : @IsEmbedding G (Cube G) s _ (ev G) := .induced (ev_injective G)
  refine ⟨G, _, s, MonoidHom.id _, isTopologicalGroup_induced (ev G), he.t2Space,
    (bohr_exact hCH G).classS he, ?_, Function.bijective_id⟩
  exact @continuous_via_ev G _ G s t ht h id he.continuous

/-- Question 30(ii) under CH. -/
theorem op3943 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    DikranjanShakhmatovPrecompactAbelianHomImageOfClassS := by
  intro G _ _ h ht
  obtain ⟨H, _, _, f, hg, hh, hs, hc, hb⟩ := op2396 hCH G h ht
  exact ⟨H, _, _, f, hg, hh, hs, hc, hb.surjective⟩

/-- Question 30(i) under CH. The group of words is in class S and its
total homomorphism is a quotient map onto the given group. -/
theorem op3269 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    DikranjanShakhmatovPrecompactAbelianQuotientOfClassS := by
  intro G _ _ h ht
  obtain ⟨K, _, _, _, _, _, e, he, -⟩ := Characters.exists_compact h
  let _ := wordTopology e
  have hr : IsEmbedding (record e) := .induced (record_injective e)
  exact ⟨Word G, _, wordTopology e, total G, isTopologicalGroup_induced (record e),
    hr.t2Space, (record_exact e h he.continuous hCH).classS hr, total_continuous e he,
    total_open e he.continuous, fun g ↦ ⟨letter G ⊥ g, total_letter _ _⟩⟩

end TopologyByExample.OpenProblems.Resolved.CompactHulls
