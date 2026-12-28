/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guard
public import TopologyByExample.Forcing.MeasuredTrees.PointFusion
import Mathlib.Tactic.Linarith
import TopologyByExample.Forcing.PartitionTight.Select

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
  have hm := h.model
  have hne := h.nonempty
  have ho := h.omega
  obtain ⟨E, he, -, her⟩ := K.readers h hp
  obtain ⟨f, hfn, p, hp', hf'⟩ := select_in_model hm ho hp zfNat
    (fun i ↦ ⟨zfNat_mem_omega i, h.nat i⟩)
    (R := fun i p ↦ p ∈ E ∧ ∃ a ∈ (measured hV).P, ZFSet.pair i a ∈ r ∧
      ZFSet.pair p a ∈ (measured hV).le) (fun _ _ ↦ by bdef hne) (fun i ↦ by
    have hi := zfNat_mem_omega.{u} i
    have ha := apply_mem_codomain hf hi
    have ha' := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)
    obtain ⟨a, han, ha⟩ := hm.pick (hm.section_mem hp hr (h.nat i))
      ⟨_, ZFSet.mem_sep.mpr ⟨ha, ha'⟩⟩
    obtain ⟨ha, ha'⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨p, -, hpa, hpr⟩ := K.exists_reader h hp hl han ha
    exact ⟨p, hpa.mem_left, (her _ hpa.mem_left).mpr hpr, a, ha, ha', hpa⟩)
  obtain ⟨i, hi, hi'⟩ := K.exists_guard h hp (fun i ↦ (hp' i).1)
    (R := fun i p ↦ ZFSet.pair i p ∈ f) (fun _ _ ↦ by bdef hne) hf' hy c 2
  obtain ⟨hp', hn, hq, a, -, ha, h'⟩ := hp' i
  refine ⟨i, p i, hn, ?_, (her _ hp').mp hq, hi, fun n ↦ ?_⟩
  · rwa [apply_eq_of_mem (isFunction_of_isFunc hf) ha]
  unfold share
  norm_num
  linarith [hi' n]

end TopologyByExample.MeasuredTrees.Rows
