/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier
public import TopologyByExample.Theorems.WellFoundedCoherentChoice

/-!
# Coherent transfinite choice of stage topologies

An actual extension construction for every coherent earlier family determines
a coherent family on all countable stages. The existing well-founded coherent
choice theorem retains both the local control predicate and all earlier open
inclusions. The extension construction is a proved input; no geometric
extension is asserted here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.GoodManifold

/-- Coherence of a family of topologies strictly before one stage. -/
def CoherentBefore (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b)) : Prop :=
  ∀ b c (hb : b < a) (hc : c < a) (hbc : b ≤ c),
    @IsOpenEmbedding (stage b) (stage c) (t b hb) (t c hc)
      (fun p ↦ ⟨p.val, monotone_stage hbc p.property⟩)

/-- The exact constructive extension obligation for a chosen local control predicate. -/
def HasStageExtension (P : ∀ a : Index, TopologicalSpace (stage a) → Prop) : Prop :=
  ∀ (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b)),
    (∀ b (hb : b < a), P b (t b hb)) → CoherentBefore a t →
      ∃ s : TopologicalSpace (stage a), P a s ∧
        ∀ b (hb : b < a), @IsOpenEmbedding (stage b) (stage a) (t b hb) s
          (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩)

namespace HasStageExtension

variable {P : ∀ a : Index, TopologicalSpace (stage a) → Prop} (H : HasStageExtension P)

include H

/-- A supplied extension construction yields actual globally coherent controlled topologies. -/
theorem exists_coherent_topologies :
    ∃ t : ∀ a : Index, TopologicalSpace (stage a), (∀ a, P a (t a)) ∧
      ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
        (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩) := by
  let Q (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b))
      (s : TopologicalSpace (stage a)) : Prop := P a s ∧
    ∀ b (hb : b < a), @IsOpenEmbedding (stage b) (stage a) (t b hb) s
      (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩)
  obtain ⟨t, ht⟩ := exists_wellFounded_recursive_choice Q (by
    intro a t ih
    apply H a t (fun b hb ↦ (ih b hb).1)
    intro b c hb hc hbc
    rcases hbc.eq_or_lt with rfl | hbc
    · let := t b hb
      exact IsOpenEmbedding.id
    · exact (ih c hc).2 b hbc)
  refine ⟨t, fun a ↦ (ht a).1, ?_⟩
  intro a b hab
  rcases hab.eq_or_lt with rfl | hab
  · let := t a
    exact IsOpenEmbedding.id
  · exact (ht b).2 a hab

end HasStageExtension

end TopologyByExample.GoodManifold
