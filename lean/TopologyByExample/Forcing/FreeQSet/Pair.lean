/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Fresh

/-!
# Two filters through any condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

variable {hα : B.Index α}

/-- Put the parameters in a countable model and choose its height as the row whose
bits can be flipped. -/
theorem Setup.frame (h : Setup B R e T A) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ K, (∀ x ∈ l, x ∈ K) ∧ ∃ ξ ∈ aleph1In M.carrier, Frame B e T A θ K ξ := by
  obtain ⟨θ, K, hk, h'⟩ := h.names.inside h.start.table (e :: l)
    (by simpa [h.cohen.mem] using hl)
  simp only [List.forall_mem_cons] at h'
  have hd := hk.inter_aleph1_isOrdinal.2
  exact ⟨θ, K, h'.2, _, hd, hk, h'.1, fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_inter.mpr ⟨h, hd⟩)⟩

/-- Realise the diagonal with two opposite colours through any condition. -/
theorem Strong.pair (hs : Strong B e T A hα) (h : Setup B R e T A)
    (hk : Frame B e T A θ K ξ) {a : ZFSet.{u}} (ha : a ∈ fsDomain M.carrier α) :
    ∃ m ∈ ZFSet.omega, ∃ G : Bool → Set ZFSet.{u},
      Realises B e T A K ξ m id hα (fun _ ↦ a) G ∧ Fresh B T K α G := by
  obtain ⟨q, hq, hd⟩ := h.names.diagonal hk.internal hα ha Bool
  obtain ⟨m, hm, hc⟩ := h.cohen.exists_cutoff (K ∩ aleph1In M.carrier) ξ
    (label_mem hα hq.mem_left ∅)
  obtain ⟨G, hg, hf⟩ := hs hk m Bool id (fun _ ↦ q) (fun _ ↦ hq.mem_left) ⟨hc id, hd⟩
  exact ⟨m, hm, G, { hg with mem := fun i ↦ (hg.generic i).upward (hg.mem i) ha hq }, hf⟩

/-- In particular each prefix has the property used in the blocker argument. -/
theorem Strong.rows (hs : Strong B e T A hα) (h : Setup B R e T A) :
    PairsForRows (B.poset hα) T := by
  intro l hl
  obtain ⟨θ, K, hm, ξ, -, hk⟩ := h.frame l hl
  refine ⟨θ, K, hk.toCountableElemModel, hm, fun p hp ↦ ?_⟩
  obtain ⟨m, -, G, hg, hf⟩ := hs.pair h hk hp
  refine ⟨G false, G true, hg.generic _, hg.generic _, hg.mem _, hg.mem _,
    fun q hq ↦ ⟨hg.agree _ _ q hq, hg.agree _ _ q hq⟩, fun U hu η hη hηk ↦ ?_⟩
  exact hf false true Bool.false_ne_true _ hη hηk _
    (mem_cantorRealsIn.mp (apply_mem_codomain hu.2.1.1 hη)).2 (hu.2.2 _ hη)

end TopologyByExample.Forcing.FreeQSet
