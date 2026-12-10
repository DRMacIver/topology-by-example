/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.BernsteinSelection
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Separation.GDelta

/-!
# Compact witnesses in uncountable Polish spaces

Countable-to-one coordinate projections ensure that a relation of size continuum has an
edge avoiding any set of fewer than continuum many vertices.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A set intersects every compact subset of cardinality continuum or larger. -/
@[expose] def HitsCompact {A : Type} [TopologicalSpace A] (X : Set A) : Prop :=
  ∀ K : NonemptyCompacts A, continuum ≤ #(K : Set A) → (X ∩ K).Nonempty

/-- Every continuous injection of an uncountable Polish space into a metric space has a
compact set of size continuum in its range. -/
theorem compact_of_uncountable {A Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    [MetricSpace A] {j : Z → A} (hj : Continuous j) (hi : Injective j) (h : ¬Countable Z) :
    ∃ K : NonemptyCompacts A, (K : Set A) ⊆ range j ∧ continuum ≤ #(K : Set A) := by
  have hn : ¬(univ : Set Z).Countable := fun H ↦ h (countable_univ_iff.mp H)
  obtain ⟨e, _, he, hei⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  let k := j ∘ e
  refine ⟨⟨⟨range k, isCompact_range (hj.comp he)⟩, range_nonempty k⟩,
    range_comp_subset_range _ _, ?_⟩
  change continuum ≤ #(range k)
  have hc : #(range k) = #(ℕ → Bool) := by
    simpa only [Cardinal.lift_id] using (mk_range_eq_of_injective (hi.comp hei))
  rw [hc]
  simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]

/-- If the inverse image of a Bernstein hitting set under a continuous injection of a
Polish space is countable, then so is the entire domain. -/
theorem countable_of_hitsCompact {A Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    [MetricSpace A] {X : Set A} (hX : HitsCompact X) {j : Z → A} (hj : Continuous j)
    (hi : Injective j) (hc : (j ⁻¹' X).Countable) : Countable Z := by
  by_contra hn
  let T := (j ⁻¹' X)ᶜ
  have ht : ¬Countable T := by
    intro H
    have hh : (j ⁻¹' X ∪ T).Countable := hc.union H
    rw [← countable_univ_iff] at hn
    exact hn (by simpa [T] using hh)
  let : PolishSpace T := hc.isGδ_compl.polishSpace
  obtain ⟨K, hs, hk⟩ := compact_of_uncountable
    (hj.comp (continuous_subtypeVal (p := (· ∈ T)))) (hi.comp Subtype.val_injective) ht
  obtain ⟨u, hu, huk⟩ := hX K hk
  obtain ⟨t, rfl⟩ := hs huk
  exact t.property hu

/-- Hitting all compact relations with fresh pairs implies hitting all compacta of size
continuum, by applying the pair condition to a diagonal relation. -/
theorem hitsCompact_of_pairs {A : Type} [MetricSpace A] {X : Set A}
    (hX : ∀ R : NonemptyCompacts (A × A), HasFreshPair (R : Set (A × A)) →
      ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∈ X) : HitsCompact X := by
  intro K hK
  let Δ (x : A) := (x, x)
  let R := K.map Δ (continuous_id.prodMk continuous_id)
  have hr : HasFreshPair (R : Set (A × A)) := by
    intro D hd
    obtain ⟨x, hx, hxD⟩ : ∃ x ∈ K, x ∉ D := by
      by_contra! H
      exact hd.not_ge (hK.trans (mk_le_mk_of_subset H))
    exact ⟨(x, x), ⟨x, hx, rfl⟩, hxD, hxD⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxX, _⟩ := hX R hr
  exact ⟨x, hxX, hx⟩

private theorem small_preimage {A B : Type} {f : A → B}
    (hc : ∀ b, (f ⁻¹' {b}).Countable) (D : Set B) (hD : #D < continuum) :
    #(f ⁻¹' D) < continuum := by
  let g (x : f ⁻¹' D) : D := ⟨f x.val, x.property⟩
  have hb (b : D) : #(g ⁻¹' {b}) ≤ aleph0 := by
    apply le_aleph0_iff_set_countable.mpr
    apply ((hc b.val).preimage Subtype.val_injective).mono
    intro x hx
    exact congrArg Subtype.val (show g x = b from hx)
  exact (mk_le_mk_mul_of_mk_preimage_le g hb).trans_lt
    (mul_lt_of_lt aleph0_lt_continuum.le hD aleph0_lt_continuum)

/-- A relation of size continuum with countable vertical and horizontal sections has an
edge disjoint from every vertex set of smaller cardinality. -/
theorem freshPair_of_countable_sections {A : Type} {R : Set (A × A)}
    (hR : continuum ≤ #R) (h₁ : ∀ x, {p ∈ R | p.1 = x}.Countable)
    (h₂ : ∀ x, {p ∈ R | p.2 = x}.Countable) : HasFreshPair R := by
  intro D hd
  let f (z : R) := z.val.1
  let g (z : R) := z.val.2
  have hf x : (f ⁻¹' {x}).Countable := by
    have H : (Subtype.val ⁻¹' {p ∈ R | p.1 = x} : Set R).Countable :=
      (h₁ x).preimage Subtype.val_injective
    apply H.mono
    intro z hz
    change z.val ∈ R ∧ z.val.1 = x
    exact ⟨z.property, hz⟩
  have hg x : (g ⁻¹' {x}).Countable := by
    have H : (Subtype.val ⁻¹' {p ∈ R | p.2 = x} : Set R).Countable :=
      (h₂ x).preimage Subtype.val_injective
    apply H.mono
    intro z hz
    change z.val ∈ R ∧ z.val.2 = x
    exact ⟨z.property, hz⟩
  have hA := small_preimage hf D hd
  have hB := small_preimage hg D hd
  have he : #((f ⁻¹' D) ∪ (g ⁻¹' D) : Set R) < continuum :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le hA hB)
  by_contra! h
  have hall : ((f ⁻¹' D) ∪ (g ⁻¹' D) : Set R) = Set.univ := eq_univ_of_forall fun z ↦ by
    by_cases hz : z.val.1 ∈ D
    · exact Or.inl hz
    · exact Or.inr (h z.val z.property hz)
  rw [hall, mk_univ] at he
  exact he.not_ge hR

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
