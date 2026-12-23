/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Exists
public import TopologyByExample.Wip.EightModels.Iteration.Chain

/-!
# Mixed iterations along an iteration with guides

An iteration with coherent countable supports is a chain of posets as needed for a mixed iteration.
So it has a mixed iteration for every definable sequence of iterands and every set `Z` of limit
cuts.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

/-- The frame of an iteration with guides. The tails begin at a cut `b` above the base. -/
@[expose] def frameOfGuides {M : CTM.{u}} {D : GuideData M.carrier} (hD : D.IsIteration)
    {Q : ForcingPoset M.carrier} (hQ : D.IsStage D.κ Q) (hQ1 : Q.one = ∅) (S : CSIterSpec M D.κ)
    (hS : DefinablePred M.carrier fun ρ ↦ ρ 3 = S.stageQone (ρ 0) (ρ 1) (ρ 2)) {b Z : ZFSet.{u}}
    (hb : b ∈ D.κ) (hDb : D.b ⊆ b) (hZ : Z ∈ M.carrier)
    (hZl : ∀ ξ ∈ Z, b ∈ ξ ∧ ∀ η ∈ ξ, insert η η ∈ ξ) : Frame M := by
  have hk : D.Cut D.κ := ⟨D.κ_mem, D.κ_ord, fun _ ↦ id⟩
  have hg := hD.good hk
  have hc {p : ZFSet.{u}} (hp : p ∈ Q.P) : p ∈ D.conds D.κ := hQ.P_eq ▸ hp
  have hr {p i : ZFSet.{u}} (hp : p ∈ Q.P) (hi : i ∈ D.κ) : restrict p i ∈ D.conds D.κ :=
    GuideData.conds_mono (D.κ_ord.isTransitive _ hi)
      (GuideData.restrict_mem_conds (D.mem_conds.mp (hc hp)).1 (trans D.κ_mem hi))
  exact
    { κ := D.κ
      b := b
      Z := Z
      P := Q
      S := S
      one_def := hS
      b_mem := hb
      Z_mem := hZ
      limit := hZl
      one := hQ1
      fn := fun p hp ↦ (D.mem_conds.mp (hc hp)).1.isFunction
      dom_subset := fun p hp ↦ (D.mem_conds.mp (hc hp)).2
      le_restrict := fun p hp i hi ↦ (hQ.le_iff _ _).mpr
        ⟨hc hp, hr hp hi, (hg.refl hk (hc hp)).of_subset restrict_subset⟩
      restrict_mono := fun p q hpq i hi ↦ (hQ.le_iff _ _).mpr ⟨hr hpq.mem_left hi,
        hr hpq.mem_right hi, ((hQ.le_iff _ _).mp hpq).2.2.restrict (D.κ_ord.mem hi)⟩
      glue := fun i hi hbi p hp q hq hqi hle ↦ by
        have hq' : q ∈ D.conds i := D.mem_conds.mpr ⟨(D.mem_conds.mp (hc hq)).1, hqi⟩
        obtain ⟨h₁, -, -, h₃⟩ := hg.attach hk (hDb.trans hbi) (D.κ_ord.isTransitive _ hi)
          (trans D.κ_mem hi) (D.κ_ord.mem hi) (hc hp) hq' ((hQ.le_iff _ _).mp hle).2.2
        refine ⟨_, (hQ.le_iff _ _).mpr ⟨h₁, hc hp, h₃⟩, (hQ.le_iff _ _).mpr ⟨h₁, hc hq, ?_⟩⟩
        exact (hg.refl hk h₁).of_subset fun z hz ↦ ZFSet.mem_union.mpr (.inl hz) }

end TopologyByExample.Forcing.EightModels.Mixed

end
