/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Compact

/-!
# Corson compactifications of ladders of cones

If only countably many clopens on each level contain a given point, the same
holds for the clopens used to embed the compactification. Indeed the tips whose
tails contain a given node inject into the labels of the cones containing it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.LadderCones

open Set Sp OnePoint

variable {A I : Type} {G : LSys A I}

private theorem tails_countable (n : I) (x : (G.L n).Pt)
    (h : {w | x ∈ (G.L n).cone w}.Countable) :
    {a | node n x ∈ tail G a 0}.Countable := by
  have hi := G.inj n
  refine countable_of_injective_of_countable_image
    (hi.mono fun _ ha ↦ ha.2.1) (h.mono ?_)
  rintro _ ⟨a, ha, rfl⟩
  exact ha.2.2

/-- A ladder system of point-countable levels gives a Corson compactum. -/
theorem corson (G : LSys A I) (h : ∀ n x, {w | x ∈ (G.L n).cone w}.Countable) :
    CorsonCompactSpace (OnePoint (Sp G)) := by
  obtain ⟨e, he, hs⟩ := embed G
  refine ⟨inferInstance, inferInstance, Index G, e, he, fun z ↦ ?_⟩
  induction z using OnePoint.rec with
  | infty => exact countable_empty.mono fun i hi ↦ (infty_notMem i (hs _ hi)).elim
  | coe x =>
    have hx : {i | e (↑x) i ≠ 0} ⊆ {i | x ∈ patch G i} :=
      fun i hi ↦ (clopens_mem _ _).mp (hs _ hi)
    cases x with
    | tip a => exact (patch_tip a).countable.mono hx
    | node n x =>
      have hu := ((tails_countable n x (h n x)).image (Sum.inl (β := I × G.Label))).union
        ((h n x).image (fun w ↦ Sum.inr (n, w)))
      exact hu.mono (hx.trans (patch_node n x))

end TopologyByExample.LadderCones
