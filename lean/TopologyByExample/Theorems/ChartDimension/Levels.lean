/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Fibres
public import Mathlib.Topology.UrysohnsLemma

/-!
# A partition with sparse projection and sparse selected slices

Closed pairs have at most countably many common points of their
projected closures. A continuous function is consequently constant
on all but countably many fibres. Its level sets can therefore
avoid all fibres at a dense set of abscissae, and avoid a dense
set of levels on each of countably many prescribed fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open TopologicalSpace

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J] {p : X → J}

/-- The closures of the projections of disjoint closed sets meet in
at most countably many points. -/
def CountableTraces (p : X → J) : Prop :=
  ∀ {A B : Set X}, IsClosed A → IsClosed B → Disjoint A B →
    (closure (p '' A) ∩ closure (p '' B)).Countable

/-- A continuous real function is constant on almost all fibres,
where the exceptional set is countable. -/
theorem CountableTraces.variation (h : CountableTraces p) {f : X → ℝ} (hf : Continuous f) :
    {a : J | ∃ x y, p x = a ∧ p y = a ∧ f x < f y}.Countable := by
  let R := {r : ℚ × ℚ // r.1 < r.2}
  have hb (r : R) := h (isClosed_Iic.preimage hf : IsClosed (f ⁻¹' Iic (r.val.1 : ℝ)))
    (isClosed_Ici.preimage hf : IsClosed (f ⁻¹' Ici (r.val.2 : ℝ)))
    (disjoint_left.mpr fun _ hx hy ↦
      (show (r.val.1 : ℝ) < r.val.2 by exact_mod_cast r.property).not_ge (le_trans hy hx))
  refine (countable_iUnion hb).mono ?_
  rintro a ⟨x, y, hx, hy, hxy⟩
  obtain ⟨s, hs, hs'⟩ := exists_rat_btwn hxy
  obtain ⟨t, ht, ht'⟩ := exists_rat_btwn hs'
  exact mem_iUnion.mpr ⟨⟨(s, t), by change s < t; exact_mod_cast ht⟩,
    subset_closure ⟨x, hs.le, hx⟩, subset_closure ⟨y, ht'.le, hy⟩⟩

omit [TopologicalSpace J] in
/-- The two coordinates together distinguish points, even if the second
one is only continuous along fibres. -/
theorem Coordinate.pair {q : X → ℝ} (hq : Coordinate p q) :
    Injective fun x ↦ (p x, q x) := by
  intro x y he
  have hy : p y = p x := (congrArg Prod.fst he).symm
  exact congrArg Subtype.val ((hq (p x)).injective
    (a₁ := ⟨x, rfl⟩) (a₂ := ⟨y, hy⟩) (congrArg Prod.snd he))

private theorem countable_levels (h : CountableTraces p) {i : J → ℝ} (hi : Injective i)
    {f : X → ℝ} (hf : Continuous f) :
    ∃ D : Set ℝ, Dense D ∧ (f '' (i ∘ p) ⁻¹' D).Countable := by
  let B := {a : J | ∃ x y, p x = a ∧ p y = a ∧ f x < f y}
  obtain ⟨D, hd, hc, ho⟩ := (((h.variation hf).image i).dense_compl ℝ).exists_countable_dense_subset
  have step (a : J) (ha : a ∈ i ⁻¹' D) : (f '' p ⁻¹' {a}).Countable := by
    have hn : a ∉ B := fun hb ↦ hd ha (mem_image_of_mem i hb)
    apply Set.Subsingleton.countable
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact le_antisymm (le_of_not_gt fun he ↦ hn ⟨y, x, hy, hx, he⟩)
      (le_of_not_gt fun he ↦ hn ⟨x, y, hx, hy, he⟩)
  refine ⟨D, ho, ((hc.preimage hi).biUnion step).mono ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iUnion₂.mpr ⟨p x, hx, x, rfl, rfl⟩

/-- For any prescribed countable family of fibres one partition
simultaneously has thin projection and thin slices on that family. -/
theorem CountableTraces.level [NormalSpace X] (h : CountableTraces p)
    {i : J → ℝ} (hi : Injective i) {q : X → ℝ} (hq : Coordinate p q)
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    {T : Set J} (ht : T.Countable) :
    ∃ P : Set X, IsPartitionBetween P A B ∧ Dense ((i ∘ p) '' P)ᶜ ∧
      Dense (q '' (P ∩ p ⁻¹' T))ᶜ := by
  obtain ⟨f, ha', hb', -⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  obtain ⟨D, hD, h₁⟩ := countable_levels h hi f.continuous
  obtain ⟨E, he, hE⟩ := exists_countable_dense ℝ
  have h₂ := ((ht.prod he).preimage hq.pair).image f
  obtain ⟨t, ht', hl, hr⟩ := ((h₁.union h₂).dense_compl ℝ).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr zero_lt_one)
  let P := {x | f x = t}
  refine ⟨P, ⟨isClosed_eq f.continuous continuous_const, {x | f x < t}, {x | t < f x},
    isOpen_lt f.continuous continuous_const, isOpen_lt continuous_const f.continuous,
    disjoint_left.mpr (fun x hx hy ↦ lt_asymm (show f x < t from hx) hy), ?_, ?_, ?_⟩,
    hD.mono ?_, hE.mono ?_⟩
  · exact fun x hx ↦ show f x < t from (ha' hx).trans_lt hl
  · exact fun x hx ↦ show t < f x from hr.trans_eq (hb' hx).symm
  · ext x
    change (f x < t ∨ t < f x) ↔ f x ≠ t
    exact ne_iff_lt_or_gt.symm
  · rintro _ hx ⟨x, hx', rfl⟩
    exact ht' (Or.inl ⟨x, hx, hx'⟩)
  rintro _ hx ⟨x, ⟨hx', hp⟩, rfl⟩
  exact ht' (Or.inr ⟨x, ⟨hp, hx⟩, hx'⟩)

end TopologyByExample.ChartDimension
