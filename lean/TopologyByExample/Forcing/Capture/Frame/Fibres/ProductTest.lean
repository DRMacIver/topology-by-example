/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Joint

/-!
# Returning a Borel test to the two factors

The two projections separate points, so projecting a test along the
split gives the unique corresponding test of the two blocks. The
bounded existential definition also works inside the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame.TupleSplit

open TransitiveModel CaptureTraces CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X t v : ZFSet.{u}}
  {k l : ℕ} (s : TupleSplit V X k l) {R : ZFSet.{u} → Prop}

/-- Two tuples with the same two blocks coincide. -/
theorem ext (hx : X ∈ V) (ht : t ∈ tuples V X (zfNat (k + l)))
    (hv : v ∈ tuples V X (zfNat (k + l))) (hf : apply s.fst t = apply s.fst v)
    (hg : apply s.snd t = apply s.snd v) : t = v := by
  have hm := zfNat_mem_omega.{u} (k + l)
  refine eq_of_apply_eq ((mem_tuples hx hm).mp ht) ((mem_tuples hx hm).mp hv) fun i hi ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hi
  cases i using Fin.addCases with
  | left i =>
    exact (s.initial _ ht _ (index_mem i)).symm.trans
      ((congrArg (fun f ↦ apply f (zfNat i.val)) hf).trans (s.initial _ hv _ (index_mem i)))
  | right i =>
    exact (s.final _ ht i).symm.trans
      ((congrArg (fun f ↦ apply f (zfNat i.val)) hg).trans (s.final _ hv i))

/-- View a test on the concatenated power as a test of two parameters. -/
def onProduct (R : ZFSet.{u} → Prop) (x z : ZFSet.{u}) : Prop :=
  ∃ v ∈ tuples V X (zfNat (k + l)), apply s.fst v = x ∧ apply s.snd v = z ∧ R v

theorem onProduct_iff (hx : X ∈ V) (ht : t ∈ tuples V X (zfNat (k + l))) :
    s.onProduct R (apply s.fst t) (apply s.snd t) ↔ R t := by
  refine ⟨fun ⟨v, hv, hf, hg, h⟩ ↦ ?_, fun h ↦ ⟨_, ht, rfl, rfl, h⟩⟩
  exact s.ext hx hv ht hf hg ▸ h

/-- Borelness on the concatenated power gives joint Borelness. -/
theorem borel_onProduct (hx : X ∈ V) (h : Test V X (zfNat (k + l)) R) :
    BorelPair V X (zfNat k) (zfNat l) (s.onProduct R) :=
  (s.borel_iff hx).mpr (h.of_iff fun _ ht ↦ (s.onProduct_iff hx ht).symm)

end TopologyByExample.Forcing.CaptureFrame.TupleSplit
