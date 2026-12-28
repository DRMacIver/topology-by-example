/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guard
public import TopologyByExample.Forcing.MeasuredTrees.PointFusion
import Mathlib.Tactic.Linarith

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
  obtain ⟨E, he, hes, her⟩ := K.readers h hp
  let B := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ p ∈ E, z = ZFSet.pair i p ∧
    ∃ a ∈ (measured hV).P, ZFSet.pair i a ∈ r ∧ ZFSet.pair p a ∈ (measured hV).le)
    (ZFSet.prod ZFSet.omega (measured hV).P)
  have hb : B ∈ N := sep_mem_model hm (hm.prod_mem ho hp) (by bdef hne)
  obtain ⟨f, hfn, hfs, hfc, hfu⟩ := exists_uniformization hm ho hp hb
  have h1 (i : ℕ) : ∃ p ∈ N, p ∈ (measured hV).P ∧ ZFSet.pair (zfNat i) p ∈ f := by
    have hi := zfNat_mem_omega.{u} i
    have ha := apply_mem_codomain hf hi
    have ha' := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)
    obtain ⟨a, han, ha⟩ := hm.pick (hm.section_mem hp hr (h.nat i))
      ⟨_, ZFSet.mem_sep.mpr ⟨ha, ha'⟩⟩
    obtain ⟨ha, ha'⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨p, -, hpa, hpr⟩ := K.exists_reader h hp hl han ha
    obtain ⟨q, hq, hq'⟩ := hfc _ hi _ hpa.mem_left (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hpa.mem_left⟩, _, hi, p, (her _ hpa.mem_left).mpr hpr,
        rfl, _, ha, ha', hpa⟩)
    obtain ⟨p, hn, hp⟩ := hm.pick (hm.section_mem hp hfn (h.nat i))
      ⟨_, ZFSet.mem_sep.mpr ⟨hq, hq'⟩⟩
    exact ⟨p, hn, ZFSet.mem_sep.mp hp⟩
  choose p hn hp' hf' using h1
  obtain ⟨i, hi, hi'⟩ := K.exists_guard h hp hp' (R := fun i p ↦ ZFSet.pair i p ∈ f)
    (fun _ _ ↦ by bdef hne) (fun i q hq ↦ ⟨fun hq' ↦
      hfu _ (zfNat_mem_omega i) _ hq _ (hp' i) hq' (hf' i), fun e ↦ e.symm ▸ hf' i⟩) hy c 2
  obtain ⟨-, j, -, q, hq, e, a, -, ha, h'⟩ := ZFSet.mem_sep.mp (hfs _ (hf' i))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  refine ⟨i, p i, hn i, ?_, (her _ (hp' i)).mp hq, hi, fun n ↦ ?_⟩
  · rwa [apply_eq_of_mem (isFunction_of_isFunc hf) ha]
  unfold share
  norm_num
  linarith [hi' n]

end TopologyByExample.MeasuredTrees.Rows
