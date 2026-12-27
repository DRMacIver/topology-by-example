/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Early

/-!
# A single request for a small family of subsets

Enumerate a family of subsets of a small ground set by countable
ordinals. The membership relation of the enumeration fits into a
single subset of the first uncountable ordinal by a ground injection.
Any intermediate model containing that subset contains every member
of the family, even if the enumeration was chosen in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {A T : ZFSet.{u}}

/-- Package all members of a small family into an ordinary request. -/
theorem family_request (h : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (ht : T ∈ V) (hs : SmallIn V T) (ha : A ∈ W) (hsub : ∀ x ∈ A, x ⊆ T)
    (hc : SmallIn W A) :
    ∃ Y ∈ W, Y ⊆ aleph1In V ∧
      ∀ N : Set ZFSet.{u}, ∀ _ : TransitiveModel N, V ⊆ N → Y ∈ N → ∀ x ∈ A, x ∈ N := by
  have hi : HasInjectionIn W A (aleph1In V) := by rw [← ho]; exact hc
  obtain ⟨E, he, hE, hh⟩ := Plan.sections (h ht) (h aleph1In_mem) ha hsub hi
  obtain ⟨b, hb, hbi⟩ := size_product 1 (aleph1In_mem (M := V)) ht
    (hasInjectionIn_refl aleph1In_mem) hs
  let Y := ZFSet.sep (fun j ↦ ∃ p ∈ E, apply b p = j) (aleph1In V)
  have hb' := h hb
  have hy : Y ∈ W := by
    unfold Y
    exact sep_mem_of_definable (by zfdef [apply_def (V := W), apply_internal (V := W)])
      (h aleph1In_mem)
  refine ⟨Y, hy, fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_⟩
  intro N _ hn hY x hx
  obtain ⟨j, hj, hjx⟩ := hh x hx
  have hj' := hn (trans aleph1In_mem hj)
  have hbN := hn hb
  have hxy : x = ZFSet.sep (fun t ↦ apply b (ZFSet.pair j t) ∈ Y) T := by
    rw [hjx]
    ext t
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hu ↦ ?_
    have hp := ZFSet.pair_mem_prod.mpr ⟨hj, hu⟩
    refine ⟨fun ha ↦ ZFSet.mem_sep.mpr ⟨apply_mem_codomain hbi.1 hp, _, ha, rfl⟩, ?_⟩
    intro hm
    obtain ⟨_, p, hpe, heq⟩ := ZFSet.mem_sep.mp hm
    exact (hbi.apply_inj (hE hpe) hp heq) ▸ hpe
  rw [hxy]
  exact sep_mem_of_definable (by zfdef [apply_def (V := N), apply_internal (V := N)]) (hn ht)

end TopologyByExample.Forcing.CaptureWide
