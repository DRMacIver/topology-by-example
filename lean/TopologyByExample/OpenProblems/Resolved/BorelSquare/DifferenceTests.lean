/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.LongTower
public import Mathlib.Topology.Instances.CantorSet

/-!
# Closed obstructions to covering a set of differences

Mark each binary sequence by a point in the shifted Cantor set.
An obstruction remains as long as the initial segment of the sequence
has not yet displayed enough entries. Each infinite support eventually
escapes every fixed row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open GammaPair MichaelTower

/-- A closed copy of Cantor space with positive values. -/
def mark : Bits → ℝ :=
  Homeomorph.addLeft 1 ∘ (Subtype.val : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm

theorem mark_embedding : IsClosedEmbedding mark :=
  (Homeomorph.addLeft (1 : ℝ)).isClosedEmbedding.comp
    (isClosed_cantorSet.isClosedEmbedding_subtypeVal.comp
      cantorSetHomeomorphNatToBool.symm.isClosedEmbedding)

theorem mark_pos (b : Bits) : 0 < mark b :=
  add_pos_of_pos_of_nonneg zero_lt_one
    (cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm b).property).1

/-- Binary sequences with at least n + 1 entries marked through position k. -/
def detected (n k : ℕ) : Set Bits :=
  ⋃ q : Fin (n + 1) ↪ ℕ, ⋂ i, {b | q i ≤ k ∧ b (q i) = true}

private theorem open_detected (n k : ℕ) : IsOpen (detected n k) := by
  refine isOpen_iUnion fun q ↦ isOpen_iInter_of_finite fun i ↦ ?_
  by_cases h : q i ≤ k
  · simp only [h, true_and]
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun b : Bits ↦ b (q i)) from continuous_apply _)
  simp [h]

private theorem mono_detected (n : ℕ) : Monotone (detected n) := by
  intro a b hab c hc
  obtain ⟨q, hq⟩ := mem_iUnion.mp hc
  exact mem_iUnion.mpr ⟨q, mem_iInter.mpr fun i ↦
    ⟨(mem_iInter.mp hq i).1.trans hab, (mem_iInter.mp hq i).2⟩⟩

private theorem eventually_detected {b : Bits} (hb : b ∉ core) (n : ℕ) :
    ∀ᶠ k in atTop, b ∈ detected n k := by
  have hinf : {i | b i = true}.Infinite := by
    intro h
    apply hb
    have h' := h.eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at h'
    filter_upwards [h'] with i hi
    simpa using hi
  let e := hinf.natEmbedding _
  let q : Fin (n + 1) ↪ ℕ := ⟨fun i ↦ (e i).val,
    Subtype.val_injective.comp (e.injective.comp Fin.val_injective)⟩
  filter_upwards [eventually_ge_atTop (Finset.univ.sup q)] with k hk
  refine mem_iUnion.mpr ⟨q, mem_iInter.mpr fun i ↦ ?_⟩
  exact ⟨(Finset.le_sup (f := q) (Finset.mem_univ i)).trans hk, (e i).property⟩

/-- Marked finite supports form the forbidden differences. -/
def forbidden : Set ℝ := mark '' core

theorem countable_forbidden : forbidden.Countable :=
  (variants_countable (fun _ ↦ false)).image _

/-- The closed set of differences whose supports may still be too small. -/
def test (n k : ℕ) : Set ℝ := mark '' (detected n k)ᶜ

theorem closed_test (n k : ℕ) : IsClosed (test n k) :=
  mark_embedding.isClosedMap _ (open_detected n k).isClosed_compl

theorem anti_test (n : ℕ) : Antitone (test n) :=
  fun _ _ h ↦ image_mono (compl_subset_compl.mpr (mono_detected n h))

theorem escape_test {r : ℝ} (hr : r ∉ forbidden) (n : ℕ) :
    ∀ᶠ k in atTop, r ∉ test n k := by
  by_cases h : r ∈ range mark
  · obtain ⟨b, rfl⟩ := h
    have hb : b ∉ core := fun h ↦ hr (mem_image_of_mem _ h)
    filter_upwards [eventually_detected hb n] with k hk
    exact fun h ↦ (mark_embedding.injective.mem_set_image.mp h) hk
  exact Eventually.of_forall fun _ h' ↦ h (image_subset_range _ _ h')

/-- The marked tower member whose support is enumerated late remains
in every one of the prescribed closed sets. -/
theorem late_test {f : ℕ → ℕ} {s : Set ℕ} (hl : Late f s) (n : ℕ) :
    mark (bits s) ∈ test n (f n) := by
  obtain ⟨p, hp, hf, rfl⟩ := hl
  refine mem_image_of_mem _ fun h ↦ ?_
  obtain ⟨q, hq⟩ := mem_iUnion.mp h
  choose j hj using fun i ↦ (bits_apply ..).mp (mem_iInter.mp hq i).2
  have hj' (i) : j i < n := hp.lt_iff_lt.mp
    (((hj i).trans_le (mem_iInter.mp hq i).1).trans_lt (hf n))
  have hi : Injective (fun i ↦ (⟨j i, hj' i⟩ : Fin n)) := by
    intro a b he
    exact q.injective ((hj a).symm.trans ((congrArg p (congrArg Fin.val he)).trans (hj b)))
  simpa using Fintype.card_le_of_injective _ hi

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
