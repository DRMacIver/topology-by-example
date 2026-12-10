/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.CardinalityBounds
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Analysis.Real.Cardinality

/-!
# A Bernstein selection with a condition on pairs

The selection includes both coordinates of a point in every compact relation which has
an edge outside each set of fewer than continuum many vertices. It also leaves out a
point of each compact set of size continuum.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private abbrev P := ℝ × ℝ
private abbrev Idx := BernsteinRecursion.Index
private abbrev Targets := NonemptyCompacts (P × P) × NonemptyCompacts P

/-- A relation has an edge avoiding each forbidden set of fewer than continuum many vertices. -/
def HasFreshPair {A : Type} (R : Set (A × A)) : Prop :=
  ∀ D : Set A, #D < continuum → ∃ p ∈ R, p.1 ∉ D ∧ p.2 ∉ D

private theorem large_univ : #(univ : Set P) = continuum := by
  simp [Cardinal.mk_prod, mk_real]

private theorem exists_new {D T : Set P} (hc : continuum ≤ #T) (hD : #D < continuum) :
    ∃ x ∈ T, x ∉ D := by
  by_contra! hn
  exact hD.not_ge (hc.trans (mk_le_mk_of_subset hn))

private theorem small_insert {D : Set P} (x : P) (hD : #D < continuum) :
    #(insert x D : Set P) < continuum :=
  mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le hD)

private theorem select_stage (e : Idx → Targets) (a : Idx)
    (old : ∀ b, b < a → (P × P) × P) :
    ∃ z : (P × P) × P,
      (HasFreshPair ((e a).1 : Set (P × P)) → z.1 ∈ (e a).1) ∧
      (continuum ≤ #((e a).2 : Set P) → z.2 ∈ (e a).2) ∧
      z.1.1 ≠ z.2 ∧ z.1.2 ≠ z.2 ∧ ∀ b (hb : b < a),
        z.1.1 ≠ (old b hb).2 ∧ z.1.2 ≠ (old b hb).2 ∧
          z.2 ≠ (old b hb).1.1 ∧ z.2 ≠ (old b hb).1.2 := by
  classical
  let V (b : Iio a) := old b b.property
  let D := range fun b ↦ (V b).2
  have hd : #D < continuum := mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a)
  obtain ⟨p, hp, h₁, h₂⟩ : ∃ p : P × P,
      (HasFreshPair ((e a).1 : Set (P × P)) → p ∈ (e a).1) ∧ p.1 ∉ D ∧ p.2 ∉ D := by
    by_cases H : HasFreshPair ((e a).1 : Set (P × P))
    · obtain ⟨p, hp, h₁, h₂⟩ := H D hd
      exact ⟨p, fun _ ↦ hp, h₁, h₂⟩
    · obtain ⟨x, _, hx⟩ := exists_new large_univ.ge hd
      exact ⟨(x, x), fun h ↦ (H h).elim, hx, hx⟩
  let E := range (fun b ↦ (V b).1.1) ∪ range (fun b ↦ (V b).1.2)
  have hE : #E < continuum := (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a))
    (mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a)))
  let G := insert p.1 (insert p.2 E)
  have hG : #G < continuum := small_insert _ (small_insert _ hE)
  obtain ⟨w, hw, hwe⟩ : ∃ w : P, (continuum ≤ #((e a).2 : Set P) → w ∈ (e a).2) ∧
      w ∉ G := by
    by_cases H : continuum ≤ #((e a).2 : Set P)
    · obtain ⟨w, hw, hwe⟩ := exists_new H hG
      exact ⟨w, fun _ ↦ hw, hwe⟩
    · obtain ⟨w, _, hwe⟩ := exists_new large_univ.ge hG
      exact ⟨w, fun h ↦ (H h).elim, hwe⟩
  refine ⟨(p, w), hp, hw, fun h ↦ hwe (Or.inl h.symm),
    fun h ↦ hwe (Or.inr (Or.inl h.symm)), fun b hb ↦ ?_⟩
  exact ⟨fun h ↦ h₁ ⟨⟨b, hb⟩, h.symm⟩, fun h ↦ h₂ ⟨⟨b, hb⟩, h.symm⟩,
    fun h ↦ hwe (Or.inr (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩))),
    fun h ↦ hwe (Or.inr (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)))⟩

/-- There is a planar subset whose square hits every compact relation with plentiful fresh
pairs and whose complement hits every compact set of size continuum. -/
theorem exists_pair_selection : ∃ X : Set (ℝ × ℝ),
    (∀ R : NonemptyCompacts ((ℝ × ℝ) × (ℝ × ℝ)),
      HasFreshPair (R : Set ((ℝ × ℝ) × (ℝ × ℝ))) →
      ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∈ X) ∧
    ∀ K : NonemptyCompacts (ℝ × ℝ), continuum ≤ #(K : Set (ℝ × ℝ)) → ∃ x ∈ K, x ∉ X := by
  classical
  have hcard : #Targets ≤ #Idx := by
    rw [BernsteinRecursion.cardinal_index]
    exact cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨emb⟩ := hcard
  let e := Function.invFun emb
  have hsur : Surjective e := (leftInverse_invFun emb.injective).surjective
  let v : Idx → (P × P) × P := wellFounded_lt.fix fun a old ↦ (select_stage e a old).choose
  have hv (a : Idx) : (HasFreshPair ((e a).1 : Set (P × P)) → (v a).1 ∈ (e a).1) ∧
      (continuum ≤ #((e a).2 : Set P) → (v a).2 ∈ (e a).2) ∧
      (v a).1.1 ≠ (v a).2 ∧ (v a).1.2 ≠ (v a).2 ∧ ∀ b < a,
        (v a).1.1 ≠ (v b).2 ∧ (v a).1.2 ≠ (v b).2 ∧
        (v a).2 ≠ (v b).1.1 ∧ (v a).2 ≠ (v b).1.2 := by
    have he : v a = (select_stage e a (fun b _ ↦ v b)).choose := by
      dsimp only [v]
      rw [WellFounded.fix_eq]
    simpa only [← he] using (select_stage e a (fun b _ ↦ v b)).choose_spec
  let X := range (fun a ↦ (v a).1.1) ∪ range (fun a ↦ (v a).1.2)
  have havoid (a) : (v a).2 ∉ X := by
    rintro (⟨b, hb⟩ | ⟨b, hb⟩)
    · rcases lt_trichotomy b a with h | rfl | h
      · exact ((hv a).2.2.2.2 b h).2.2.1 hb.symm
      · exact (hv b).2.2.1 hb
      · exact ((hv b).2.2.2.2 a h).1 hb
    · rcases lt_trichotomy b a with h | rfl | h
      · exact ((hv a).2.2.2.2 b h).2.2.2 hb.symm
      · exact (hv b).2.2.2.1 hb
      · exact ((hv b).2.2.2.2 a h).2.1 hb
  refine ⟨X, fun R hR ↦ ?_, fun K hK ↦ ?_⟩
  · obtain ⟨a, ha⟩ := hsur (R, {0})
    have hr : (e a).1 = R := congrArg Prod.fst ha
    exact ⟨(v a).1, hr ▸ (hv a).1 (hr ▸ hR), Or.inl ⟨a, rfl⟩, Or.inr ⟨a, rfl⟩⟩
  · obtain ⟨a, ha⟩ := hsur ({0}, K)
    have hk : (e a).2 = K := congrArg Prod.snd ha
    exact ⟨(v a).2, hk ▸ (hv a).2.1 (hk ▸ hK), havoid a⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
