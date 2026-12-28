/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guard
public import TopologyByExample.Forcing.MeasuredTrees.PointFusion
import Mathlib.Tactic.Linarith
import TopologyByExample.Forcing.PartitionTight.Choose

/-!
# Starting the fusion below an interpretation

Choose a sequence of readers below the interpreting conditions, all at once
in the submodel. The point avoids the late part of the tests on a large
fraction of some reader in this sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ r : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool}
  (K : Rows N (measured hV))

theorem start (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    (hr : r ∈ N) (hf : ZFSet.IsFunc ZFSet.omega (measured hV).P r)
    (hy : ∀ S : Set Str, (Ar (reals N) fun s ↦ s ∈ S) → weight S ≠ ⊤ → Passes y S) (c : ℕ) :
    ∃ i p, p ∈ N ∧ (measured hV).Le p (apply r (zfNat i)) ∧ K.Reads p ∧
      (Ar (reals N) fun t : Str × Str ↦ K.guard p c i t.1 t.2) ∧
      Keeps (K.guard p c i) y (mass p) (share 0 * mass p []) := by
  have hne := h.nonempty
  obtain ⟨E, he, -, her⟩ := K.readers h hp
  obtain ⟨p, ⟨hp', f, hfn, hf'⟩, hp''⟩ :=
    select_below h hp hl hr hf he her (fun _ ↦ K.exists_reader h hp hl)
  obtain ⟨i, hi, hi'⟩ := K.exists_guard h hp hp'
    (R := fun i p ↦ ZFSet.pair i p ∈ f) (fun _ _ ↦ by bdef hne) hf' hy c 2
  obtain ⟨hn, hq, h'⟩ := hp'' i
  refine ⟨i, p i, hn, hq, h', hi, fun n ↦ ?_⟩
  unfold share
  norm_num
  linarith [hi' n]

end TopologyByExample.MeasuredTrees.Rows
