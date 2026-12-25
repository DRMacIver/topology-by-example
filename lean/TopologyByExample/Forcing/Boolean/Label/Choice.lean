/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Relabel
public import TopologyByExample.Forcing.Boolean.Label.Comparison
public import TopologyByExample.Forcing.Boolean.Label.Selection
public import TopologyByExample.Forcing.Cichon.System.Over

/-!
# Recovering the selected order

Over each generic point, the selected stage has a coded dense
projection onto the chosen order. The target labels may depend on
the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L J : GroundLabels M.carrier}
  (F : BooleanStage P J) (e : GroundLabels.Cover L J)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem eval_pull_iff {x y : ZFSet.{u}} (hx : x ∈ L.X) (hy : y ∈ L.X) :
    (F.eval hG).Le (apply e.graph x) (apply e.graph y) ↔
      ((F.pull e).eval hG).Le x y :=
  (F.eval_le hG (e.send ⟨x, hx⟩) (e.send ⟨y, hy⟩)).trans
    ((F.pull e).eval_le hG ⟨x, hx⟩ ⟨y, hy⟩).symm

/-- Remove the repetitions of conditions after evaluation. -/
def projection : CompleteEmbedding ((F.pull e).eval hG) (F.eval hG) :=
  CompleteEmbedding.ofDenseOrder _ _ e.graph (hG.base_subset e.mem) e.func e.weakest
    (fun _ hx _ hy => F.eval_pull_iff e hG hx hy) (by
      intro y hy
      obtain ⟨x, hx, h⟩ := e.onto y hy
      exact ⟨x, hx, by rw [h]; exact .refl hy⟩)

theorem projection_dense : (F.projection e hG).Dense := by
  intro y hy
  obtain ⟨x, hx, h⟩ := e.onto y hy
  exact ⟨x, hx, by change (F.eval hG).Le (apply e.graph x) y; rw [h]; exact .refl hy⟩

/-- A Boolean choice between iterands on unrelated label sets. -/
def choose (b : P.completion) (A : BooleanStage P L) (B : BooleanStage P J) :
    BooleanStage P (L.prod J) :=
  branch b (A.pull (L.fst J)) (B.pull (L.snd J))

variable {b : P.completion} (A : BooleanStage P L) (B : BooleanStage P J)

theorem choose_left (hb : hG.point b) :
    ∃ e : CompleteEmbedding ((choose b A B).eval hG) (A.eval hG), e.Dense := by
  rw [choose, eval_branch_left _ _ hG hb]
  exact ⟨_, A.projection_dense (L.fst J) hG⟩

theorem choose_right (hb : ¬ hG.point b) :
    ∃ e : CompleteEmbedding ((choose b A B).eval hG) (B.eval hG), e.Dense := by
  rw [choose, eval_branch_right _ _ hG hb]
  exact ⟨_, B.projection_dense (L.snd J) hG⟩

end BooleanStage

end TopologyByExample.Forcing
