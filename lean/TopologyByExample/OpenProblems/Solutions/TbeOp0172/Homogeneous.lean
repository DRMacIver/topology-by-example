/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Coordinate
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Interleave

/-!
# Homogeneity of the quotient of the cover limit

Interleave the two pointed systems after collapsing the marked classes,
then lift this interleaving to a homeomorphism on the adjacency quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

theorem CoverTower.homogeneous {T : Tower} (C : CoverTower T) (h : T.Generic)
    (h0 : Subsingleton (T.obj 0).V) (hc : C.Cofinal) :
    IsHomogeneousSpace (C.seq.Space (C.adj_trans h)) := by
  intro a b
  obtain ⟨x, rfl⟩ := C.seq.surjective_q (C.adj_trans h) a
  obtain ⟨y, rfl⟩ := C.seq.surjective_q (C.adj_trans h) b
  obtain ⟨M⟩ := h.mark (C.proj x)
  obtain ⟨N⟩ := h.mark (C.proj y)
  obtain ⟨F, hF, hf, hg⟩ := (M.pointed h).interleave (N.pointed h)
    (M.subsingleton h0) (N.subsingleton h0)
  let f : CoverTower.Action C (x := x) (y := y) M N := ⟨F, hF, hf⟩
  let g : CoverTower.Action C (x := y) (y := x) N M :=
    ⟨F.symm, F.symm_apply_eq.mpr hF.symm, hg⟩
  exact CoverTower.Action.lift_homeo f g F.symm_apply_apply F.apply_symm_apply h hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
