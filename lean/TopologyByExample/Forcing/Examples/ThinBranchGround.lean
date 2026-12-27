/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchAmbient
public import TopologyByExample.Forcing.Examples.ThinBranchSyntax
public import TopologyByExample.Spaces.ThinBranchAlphabet
public import TopologyByExample.Spaces.ThinBranchCollision

/-!
# The ground model and dense failure of injections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry TopologyByExample.ThinBranch

variable {I : Type} {a P : ZFSet.{0}} (e : Coding I a) (d : Coding (Condition I) P)

theorem obstructions (hc : 𝔠 ≤ #I) (hl : #I < #(candidates I)) :
    Obstructs a (pool e) P (strength d) (marked e d) Set.univ := by
  intro Z _
  let G (p : ZFSet.{0}) :=
    Missing a (pool e) P (strength d) (marked e d) Z p ∨
    Repeated a (pool e) P (strength d) Z p
  refine ⟨P.sep G, Set.mem_univ _, fun x hx ↦ ?_, fun _ hy ↦ (ZFSet.mem_sep.mp hy).2⟩
  let f (q : Condition I) (b : Set I) (i : I) := Assign Z (d.enc q) (e.image b) (e.enc i)
  obtain ⟨p, rfl⟩ := d.onto _ hx
  obtain ⟨q, hq, h⟩ := Condition.dense f hc hl p
  refine ⟨d.enc q, ZFSet.mem_sep.mpr ⟨d.mem _, ?_⟩, (mem_strength d _ _).mpr hq⟩
  rcases h with ⟨b, hb, hn⟩ | ⟨b, hb, c, hc, hne, i, r, s, hr, hs, hf, hg⟩
  · refine Or.inl ⟨_, e.power.mem_image.mpr (q.good hb), (mem_marked e d q b).mpr hb,
      fun y hy h z hz ↦ ?_⟩
    obtain ⟨r, rfl⟩ := d.onto _ hy
    obtain ⟨i, rfl⟩ := e.onto _ hz
    exact hn r ((mem_strength d _ _).mp h) i
  exact Or.inr ⟨_, e.power.mem_image.mpr hb, _, e.power.mem_image.mpr hc,
    e.power.inj.ne hne, _, e.mem i, _, d.mem r, _, d.mem s,
    (mem_strength d _ _).mpr hr, (mem_strength d _ _).mpr hs, hf, hg⟩

/-- A countable transitive ground model with the required countably
closed forcing and its two systems of dense sets. -/
theorem ground : ∃ M : CTM.{0}, Frame M.carrier ZFSet.omega := by
  obtain ⟨I, hi, hc, hl⟩ := alphabet
  obtain ⟨a, ⟨e⟩⟩ := coding I
  obtain ⟨P, ⟨d⟩⟩ := coding (Condition I)
  exact ground_of_frame ⟨a, Set.mem_univ _, pool e, Set.mem_univ _, P, Set.mem_univ _,
    strength d, Set.mem_univ _, d.enc ⊤, Set.mem_univ _, marked e d, Set.mem_univ _,
    (candidates_iff e _).mpr ⟨hi, Set.Subset.rfl⟩, encoded_order d, mark_preservation e d,
    closure d, commitments e d, obstructions e d hc hl⟩

end TopologyByExample.Forcing.ThinBranch
