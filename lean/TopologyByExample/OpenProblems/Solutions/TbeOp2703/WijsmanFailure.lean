/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Active
public import TopologyByExample.Theorems.Category

/-!
# Failure of the Baire property for the Wijsman sum

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire

private abbrev Bad (i : ℕ) := ↥(range (active i))ᶜ
private abbrev Split (i : ℕ) := VietorisHyperspace (Block i) ⊕ Bad i

private def merge (i : ℕ) : Split i → State i := Sum.elim (active i) Subtype.val

private theorem merge_surj (i : ℕ) : Surjective (merge i) := by
  intro s
  by_cases h : s ∈ range (active i)
  · obtain ⟨F, rfl⟩ := h
    exact ⟨.inl F, rfl⟩
  · exact ⟨.inr ⟨s, h⟩, rfl⟩

private theorem split_test (i : ℕ) {U : Set (Split i)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ W : Set (State i), IsOpen W ∧ ((merge i) ⁻¹' W).Nonempty ∧ (merge i) ⁻¹' W ⊆ U := by
  obtain ⟨v, hv⟩ := hn
  cases v with
  | inl x =>
    obtain ⟨W, hw, ⟨z, hz⟩, sub⟩ := active_inside i (ho.preimage continuous_inl) ⟨x, hv⟩
    refine ⟨W ∩ range (active i), hw.inter (active_clopen i).2,
      ⟨.inl z, hz, mem_range_self z⟩, ?_⟩
    rintro (y | y) hy
    · exact sub hy.1
    · exact (y.property hy.2).elim
  | inr x =>
    let V := Sum.inr ⁻¹' U
    have hv' : IsOpen V := ho.preimage continuous_inr
    refine ⟨Subtype.val '' V, (active_clopen i).1.isOpen_compl.isOpenMap_subtypeVal _ hv',
      ⟨.inr x, mem_image_of_mem _ hv⟩, ?_⟩
    rintro (y | y) ⟨z, hz, eq⟩
    · exact (z.property ⟨y, eq.symm⟩).elim
    · exact (Subtype.ext eq : z = y) ▸ hz

private theorem product_test {U : Set (∀ i, Split i)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ W : Set (∀ i, State i), IsOpen W ∧ ((Pi.map merge) ⁻¹' W).Nonempty ∧
      (Pi.map merge) ⁻¹' W ⊆ U := by
  classical
  obtain ⟨v, hv⟩ := hn
  obtain ⟨I, V, hV, sub⟩ := isOpen_pi_iff.mp ho v hv
  choose W hw ne hs using fun i (hi : i ∈ I) ↦ split_test i (hV i hi).1 ⟨v i, (hV i hi).2⟩
  let O (i : ℕ) : Set (State i) := if h : i ∈ I then W i h else univ
  refine ⟨(I : Set ℕ).pi O, isOpen_set_pi I.finite_toSet (fun i hi ↦ ?_), ?_, ?_⟩
  · change i ∈ I at hi
    simpa [O, hi] using hw i hi
  · let p (i : ℕ) : Split i := if h : i ∈ I then (ne i h).choose else v i
    refine ⟨p, fun i hi ↦ ?_⟩
    change i ∈ I at hi
    change merge i (p i) ∈ O i
    simpa [p, O, hi] using (ne i hi).choose_spec
  · intro p hp
    apply sub
    intro i hi
    apply hs i hi
    have hh := hp i hi
    change i ∈ I at hi
    simpa [O, hi, Pi.map] using hh

private def collapse (i : ℕ) : Split i → Entry i := Sum.map id (fun _ ↦ ())

private theorem collapse_quot (i : ℕ) : IsOpenQuotientMap (collapse i) := by
  refine ⟨?_, continuous_id.sumMap continuous_const, IsOpenMap.sumMap (.id) ?_⟩
  swap
  · exact fun _ _ ↦ isOpen_discrete _
  rintro (x | ⟨⟩)
  · exact ⟨.inl x, rfl⟩
  · let e : State i := ⟨∅, isClosed_empty⟩
    have he : e ∉ range (active i) := by
      rintro ⟨F, hh⟩
      have ne := (hyperIncl F).property.2
      have car := congrArg State.carrier hh
      change (hyperIncl F).val = ∅ at car
      exact ne.ne_empty car
    exact ⟨.inr ⟨e, he⟩, rfl⟩

/-- The four-separated metric sum has a non-Baire Wijsman hyperspace. -/
theorem not_baire_wijsman : ¬ @BaireSpace _ (QagtPartQ2.wijsmanTopology Whole) := by
  intro h
  let : TopologicalSpace (VietorisHyperspace Whole) := QagtPartQ2.wijsmanTopology Whole
  let : BaireSpace (VietorisHyperspace Whole) := h
  let : BaireSpace (∀ i, State i) :=
    baireSpace_of_isInducing_of_denseRange traces_inducing traces_dense
  have cont (i : ℕ) : Continuous (merge i) := (active_cont i).sumElim continuous_subtypeVal
  have surj : Surjective (Pi.map merge) := .piMap merge_surj
  let : BaireSpace (∀ i, Split i) := baireSpace_of_pi_embedding _ (Continuous.piMap cont)
    (surj.range_eq ▸ isOpen_univ) (fun _ ↦ product_test)
  exact not_baire_optional (IsOpenQuotientMap.piMap collapse_quot).baireSpace

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

