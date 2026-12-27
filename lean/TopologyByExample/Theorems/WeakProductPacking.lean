/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductTests
public import Mathlib.Topology.Separation.Regular

/-!
# Packing a product of a face and a binary weak product

Use two distinct values on each coordinate off the given face.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {J : Type} {Q : Set I} (a d : ∀ i, X i) (hq : Q.Finite) (e : ↥(Qᶜ) ≃ J)

/-- Two values in a factor encode a bit. -/
def bit (i : I) (v : Bool) : X i := if v then d i else a i

theorem bit_embedding [∀ i, T1Space (X i)] (hd : ∀ i, d i ≠ a i) (i : I) :
    IsEmbedding (bit a d i) := by
  have hc : IsClosedEmbedding (bit a d i) := by
    refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
      ⟨continuous_of_discreteTopology, ?_, fun s _ ↦ ((Set.toFinite s).image _).isClosed⟩
    rintro (_ | _) (_ | _) h <;> simp [bit, hd i, (hd i).symm] at h ⊢
  exact hc.isEmbedding

open Classical in
/-- Fill the remaining coordinates using a binary mask. -/
def pack (hq : Q.Finite) (z : Face X Q × Mask J) : Space a :=
  ⟨fun i ↦ if hi : i ∈ Q then z.1 ⟨i, hi⟩ else bit a d i (z.2.val (e ⟨i, hi⟩)), by
    refine (hq.union ((supp_finite z.2).image (Subtype.val ∘ e.symm))).subset ?_
    intro i hi
    by_cases h : i ∈ Q
    · exact Or.inl h
    refine Or.inr ⟨e ⟨i, h⟩, fun he ↦ hi ?_, ?_⟩
    · simp only [dite_eq_right h, he, bit, Bool.false_eq_true, ite_false]
    simp⟩

omit [∀ i, TopologicalSpace (X i)] in
theorem pack_in (z : Face X Q × Mask J) {i : I} (h : i ∈ Q) :
    (pack a d e hq z).val i = z.1 ⟨i, h⟩ := dite_eq_left h

omit [∀ i, TopologicalSpace (X i)] in
theorem pack_out (z : Face X Q × Mask J) {i : I} (h : i ∉ Q) :
    (pack a d e hq z).val i = bit a d i (z.2.val (e ⟨i, h⟩)) := dite_eq_right h

theorem continuous_pack : Continuous (pack a d e hq) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases hi : i ∈ Q
  · simp only [dite_eq_left hi]
    exact (continuous_apply _).comp continuous_fst
  simp only [dite_eq_right hi]
  exact (continuous_of_discreteTopology (f := bit a d i)).comp
    ((continuous_coord (e ⟨i, hi⟩)).comp continuous_snd)

theorem pack_embedding [∀ i, T1Space (X i)] (hd : ∀ i, d i ≠ a i) :
    IsEmbedding (pack a d e hq) := by
  let read : Space a → Face X Q × ((j : J) → X (e.symm j)) :=
    fun z ↦ (project Q z, fun j ↦ z.val (e.symm j))
  have hr : Continuous read :=
    (continuous_project Q).prodMk (continuous_pi fun j ↦ continuous_coord (b := a) (e.symm j).val)
  apply IsEmbedding.of_comp (continuous_pack a d hq e) hr
  have he : read ∘ pack a d e hq =
      Prod.map id (Pi.map (fun j : J ↦ bit a d (e.symm j)) ∘ Subtype.val) := by
    funext z
    apply Prod.ext
    · funext i
      exact pack_in a d hq e z i.property
    funext j
    change (pack a d e hq z).val (e.symm j) = bit a d (e.symm j) (z.2.val j)
    rw [pack_out a d hq e z (e.symm j).property]
    simp
  rw [he]
  exact IsEmbedding.id.prodMap
    ((IsEmbedding.piMap fun j ↦ bit_embedding a d hd (e.symm j)).comp
      IsEmbedding.subtypeVal)

end TopologyByExample.WeakProduct
