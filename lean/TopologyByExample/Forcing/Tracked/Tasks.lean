/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Separable
public import TopologyByExample.Forcing.Tracked.Fibre
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A countable list of basic sets meeting a high fibre

Countable tightness along a path gives a countable part of the fibre whose
closure contains the path. Combining local bases at the points of this part
gives a list of tasks for the forcing constructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

namespace Space

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {p δ X : ZFSet.{u}}

/-- A sequence enumerating the given nonempty countable set. -/
theorem enumerate (hX : X ∈ V) (hc : IsCountableIn V X) (hn : ∃ x, x ∈ X) :
    ∃ e ∈ V, ∃ f : ℕ → ZFSet.{u}, (∀ i, f i ∈ X) ∧
      (∀ i x, ZFSet.pair (zfNat i) x ∈ e ↔ x = f i) ∧ ∀ x ∈ X, ∃ i, f i = x := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hX omega_mem hx hc
  have hfun := isFunction_of_isFunc hef
  refine ⟨e, he, fun i ↦ apply e (zfNat i), fun i ↦ apply_mem_codomain hef (zfNat_mem_omega i),
    fun i x ↦ ⟨fun h ↦ (apply_eq_of_mem hfun h).symm, ?_⟩, fun x hx ↦ ?_⟩
  · rintro rfl
    exact pair_apply_mem hfun ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega i)
  · obtain ⟨i, hi, hix⟩ := hes x hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨i, apply_eq_of_mem hfun hix⟩

/-- A countable family of basic sets meeting the fibre and refining each
neighbourhood of the path. -/
theorem task_family (h : T.Good V) (hc : T.Close V) (hp : p ∈ T.R) (hδ : δ ∈ aleph1In V) :
    ∃ F ∈ V, F ⊆ T.B ∧ IsCountableIn V F ∧
      (∀ b ∈ F, ∃ x ∈ T.X, T.At p δ x ∧ x ∈ b) ∧
      ∀ b ∈ T.B, p ∈ b → ∃ c ∈ F, c ⊆ b := by
  obtain ⟨d, hd, hs, hdc, ha, had⟩ := fibre_dense h hc hp hδ
  have hB := h.b_mem
  have hm : Definable2 V fun x C ↦ ∀ b ∈ T.B, x ∈ b → ∃ c ∈ C, x ∈ c ∧ c ⊆ b := by
    zfdef
  obtain ⟨C, hC, hCB, hCc, hcover⟩ := collect hd hdc hB hm fun x hx ↦ by
    obtain ⟨C, hC, hs, hcc, hl⟩ := h.first x (hs hx)
    exact ⟨C, (mem_cntSubsetsIn hB).mpr ⟨hC, hs, hcc⟩, hl⟩
  let F := ZFSet.sep (fun b ↦ ∃ x ∈ d, x ∈ b) C
  have hF : F ∈ V := sep_mem_of_definable (by zfdef) hC
  have hr (b) (hb : b ∈ T.B) (hpb : p ∈ b) : ∃ c ∈ F, c ⊆ b := by
    obtain ⟨x, hx, hxb⟩ := had b hb hpb
    obtain ⟨C', hs, ht⟩ := hcover x hx
    obtain ⟨c, hc, hxc, hcb⟩ := ht b hb hxb
    exact ⟨c, ZFSet.mem_sep.mpr ⟨hs hc, x, hx, hxc⟩, hcb⟩
  refine ⟨F, hF, fun _ hx ↦ hCB (ZFSet.sep_subset hx),
    isCountableIn_of_subset hF hC ZFSet.sep_subset hCc, fun b hb ↦ ?_, hr⟩
  obtain ⟨-, x, hx, hxb⟩ := ZFSet.mem_sep.mp hb
  exact ⟨x, hs hx, ha x hx, hxb⟩

/-- A countable list refining every basic neighbourhood of the path. Each listed set
meets the given fibre. The graph of the list can be used as a parameter in the model. -/
theorem tasks (h : T.Good V) (hc : T.Close V) (hp : p ∈ T.R) (hδ : δ ∈ aleph1In V) :
    ∃ e ∈ V, ∃ f : ℕ → ZFSet.{u}, (∀ i, f i ∈ T.B ∧ ∃ x ∈ T.X, T.At p δ x ∧ x ∈ f i) ∧
      (∀ i b, ZFSet.pair (zfNat i) b ∈ e ↔ b = f i) ∧
      ∀ b ∈ T.B, p ∈ b → ∃ i, f i ⊆ b := by
  obtain ⟨F, hF, hs, hcF, ha, hr⟩ := task_family h hc hp hδ
  have hpK : p ∈ T.K := (ZFSet.mem_sdiff.mp (h.rem ▸ hp)).1
  obtain ⟨b, hb, hpb⟩ := h.cover p hpK
  obtain ⟨c, hc, -⟩ := hr b hb hpb
  obtain ⟨e, he, f, hf, hfe, hall⟩ := enumerate hF hcF ⟨c, hc⟩
  refine ⟨e, he, f, fun i ↦ ?_, hfe, fun B hB hpb ↦ ?_⟩
  · exact ⟨hs (hf i), ha _ (hf i)⟩
  · obtain ⟨c, hc, hcb⟩ := hr B hB hpb
    obtain ⟨i, rfl⟩ := hall c hc
    exact ⟨i, hcb⟩

end Space

end TopologyByExample.Forcing.Tracked
