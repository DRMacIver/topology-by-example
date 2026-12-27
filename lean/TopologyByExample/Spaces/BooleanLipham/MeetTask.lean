/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Task
public import TopologyByExample.Spaces.BooleanLipham.CutChoice
public import TopologyByExample.Spaces.BooleanLipham.FillSigns

/-!
# A generator and a ban for each task

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable [IsTopologicalAddGroup X] [PolishSpace X] [LocallyConnectedSpace X] [ConnectedSpace X]

/-- At a diagonal stage the test only mentions a countable support and
the output coordinate. Signs can be assigned on all other coordinates. -/
theorem step_exists (w : Wall f) (hm : meagreCoveringNumber = 𝔠)
    (hd : DenseRange d) (hw : WallDense f d m) (hD : D.Countable)
    (hH : #H < 𝔠) (hB : #B < 𝔠) (h : ∀ n, d n ∈ H) (t : Task D) (a : Stage) :
    ∃ x b, Step f d t a H B x b := by
  obtain ⟨p, _, hpf, hps⟩ := fill_signs w hm hH hB a countable_empty
    (z := 0) (by simp)
  rcases t with C | ⟨c,i⟩
  · by_cases he : ∃ y ∈ H, y ∉ C.left ∪ C.right
    · exact ⟨p, 0, hpf, hps, by rintro _ h'; cases h'; exact .inl he, by rintro _ _ h'; cases h'⟩
    have hmiss : ∀ y ∈ H, y ∈ C.left ∨ y ∈ C.right := fun y hy ↦
      Classical.byContradiction fun he' ↦ he ⟨y,hy,he'⟩
    obtain ⟨z,hz,hf⟩ := cut_choice w hm hH hB hd h hw hmiss
    obtain ⟨x,hx,hfx,hxs⟩ := fill_signs w hm hH hB a (C.essential_countable hd) hf
    refine ⟨x, 0, hfx, hxs, ?_, by rintro _ _ h'; cases h'⟩
    rintro _ ⟨⟩
    refine .inr fun hu ↦ hz (hu.imp (fun hl ↦ C.left_mem hl hx)
      (fun hr ↦ C.swap.left_mem hr ?_))
    rintro j ⟨v,hv,u,hu,heq⟩
    exact hx ⟨u, hu, v, hv, fun k hk ↦ (heq k hk).symm⟩
  · by_cases he : ∃ z : Coordinate → X,
        (∀ k, Fresh f H B k (z k)) ∧ Absent H z i (decode d c z)
    · obtain ⟨z,hz,hb⟩ := he
      obtain ⟨J,hJ,heq⟩ := decode_support hD hd c
      obtain ⟨x,hx,hfx,hxs⟩ := fill_signs w hm hH hB a (hJ.insert i) (z := z) (fun k _ ↦ hz k)
      refine ⟨x, decode d c z, hfx, hxs, (by rintro _ h'; cases h'), ?_⟩
      rintro _ _ ⟨⟩
      refine .inr ⟨(heq x z (hx.mono (subset_insert _ _))).symm, ?_⟩
      intro y hy
      rw [hx (mem_insert _ _)]
      exact hb y hy
    · refine ⟨p, 0, hpf, hps, (by rintro _ h'; cases h'), ?_⟩
      rintro _ _ ⟨⟩
      exact .inl fun z hz h' ↦ he ⟨z,hz,h'⟩

end TopologyByExample.BooleanLipham
