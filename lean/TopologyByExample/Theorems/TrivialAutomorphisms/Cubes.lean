/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.OcaTrivial

/-!
# Two predicates tied by an intersection and a union

Let `a` and `b` be predicates of sets of natural numbers. If the conjunction of `a x` and `b w`
depends only on `x ∩ w`, and the disjunction only on `x ∪ w`, when `x` and `w` run through the
finite changes of two given sets, then `a` is constant or `a x` says that a fixed number belongs
to `x`. This is the finite combinatorics behind the fact that an automorphism of `P(ℕ)/Fin` which
is computed by a name on a generic set is induced by a function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

/-- Almost equality in terms of a filter. -/
theorem almostEq_iff_eventually {X Y : Set ℕ} :
    X =* Y ↔ ∀ᶠ n in atTop, n ∈ X ↔ n ∈ Y := by
  rw [UnionH.almostEq_iff_eventually, eventually_atTop]

/-- The predicates `a` and `b` on the subsets of `G` are tied over `E`: the conjunction depends only
on the trace of the intersection on `E`, the disjunction only on that of the union. -/
structure Tied (E G : Set ℕ) (a b : Set ℕ → Prop) : Prop where
  /-- The conjunction depends on the intersection. -/
  and : ∀ u ⊆ G, ∀ v ⊆ G, ∀ u' ⊆ G, ∀ v' ⊆ G, u ∩ v ∩ E = u' ∩ v' ∩ E →
    (a u ∧ b v ↔ a u' ∧ b v')
  /-- The disjunction depends on the union. -/
  or : ∀ u ⊆ G, ∀ v ⊆ G, ∀ u' ⊆ G, ∀ v' ⊆ G, (u ∪ v) ∩ E = (u' ∪ v') ∩ E →
    (a u ∨ b v ↔ a u' ∨ b v')

private theorem prop_tied {P Q A B A' B' : Prop} (k1 : A' ∧ B ↔ A ∧ B') (k2 : A' ∧ B ↔ A' ∧ B')
    (k3 : A' ∨ B ↔ A ∨ B') (l1 : P ∧ B ↔ P ∧ Q) (l2 : P ∧ Q ↔ A ∧ Q)
    (l3 : P ∨ B' ↔ P ∨ Q) (l4 : P ∨ Q ↔ A' ∨ Q) :
    (P ↔ A') ∨ (A ∧ B ∧ ¬ A' ∧ ¬ B' ∧ (P ↔ Q)) := by
  by_cases P <;> by_cases Q <;> by_cases A <;> by_cases B <;> by_cases A' <;> by_cases B' <;>
    simp_all only [and_true, and_false, or_true, or_false, not_true, not_false_eq_true, iff_true,
      iff_false, and_self, or_self]

/-- A tied predicate on the subsets of a finite set is constant or the membership of a point. -/
theorem Tied.const_or_eval {E G : Set ℕ} {a b : Set ℕ → Prop} (h : Tied E G a b)
    (hG : G.Finite) :
    (∀ u ⊆ G, a u ↔ a ∅) ∨ ∃ i ∈ G, i ∈ E ∧ ∀ u ⊆ G, a u ↔ i ∈ u := by
  have e : ∅ ⊆ G := empty_subset G
  have f : G ⊆ G := Subset.rfl
  have k1 := h.and ∅ e G f G f ∅ e (by simp)
  have k2 := h.and ∅ e G f ∅ e ∅ e (by simp)
  have k3 := h.or ∅ e G f G f ∅ e (by simp)
  have k (u : Set ℕ) (hu : u ⊆ G) := prop_tied k1 k2 k3
    (h.and u hu G f u hu u hu (by rw [inter_eq_left.mpr hu, inter_self]))
    (h.and u hu u hu G f u hu (by rw [inter_eq_right.mpr hu, inter_self]))
    (h.or u hu ∅ e u hu u hu (by simp)) (h.or u hu u hu ∅ e u hu (by simp))
  by_cases hc : a G ∧ b G ∧ ¬ a ∅ ∧ ¬ b ∅
  · obtain ⟨h1, h2, h3, h4⟩ := hc
    have hab (u : Set ℕ) (hu : u ⊆ G) : a u ↔ b u := by
      rcases k u hu with h' | h'
      · have h5 := h.or u hu ∅ e u hu u hu (by simp)
        have h6 : ¬ a u := fun h ↦ h3 (h'.mp h)
        simpa [h6, h4] using h5
      · exact h'.2.2.2.2
    have hi : ∃ i ∈ G, a {i} := by
      by_contra! hn
      have : ∀ u : Set ℕ, u.Finite → u ⊆ G → ¬ a u := fun u hu ↦ by
        induction u, hu using Set.Finite.induction_on with
        | empty => exact fun _ ↦ h3
        | @insert i s _ _ ih =>
          intro hs h'
          have hi : {i} ⊆ G := singleton_subset_iff.mpr (hs (mem_insert i s))
          have hs' := (subset_insert i s).trans hs
          have := h.or (insert i s) hs (insert i s) hs {i} hi s hs'
            (by rw [union_self, insert_eq])
          rcases this.mp (.inl h') with h' | h'
          · exact hn i (hi rfl) h'
          · exact ih hs' ((hab s hs').mpr h')
      exact this G hG f h1
    obtain ⟨i, hi, hai⟩ := hi
    have hi' : {i} ⊆ G := singleton_subset_iff.mpr hi
    refine .inr ⟨i, hi, by_contra fun hE ↦ ?_, fun u hu ↦ ⟨fun hu' ↦ by_contra fun hn ↦ ?_,
      fun hu' ↦ ?_⟩⟩
    · have := h.and {i} hi' {i} hi' ∅ e ∅ e (by grind)
      exact h3 (this.mp ⟨hai, (hab _ hi').mp hai⟩).1
    · have := h.and u hu {i} hi' ∅ e ∅ e (by grind)
      exact h3 (this.mp ⟨hu', (hab _ hi').mp hai⟩).1
    · have h5 := h.or u hu u hu u hu {i} hi' (by
        rw [union_self, union_eq_left.mpr (singleton_subset_iff.mpr hu')])
      rcases h5.mpr (.inr ((hab _ hi').mp hai)) with h6 | h6
      exacts [h6, (hab u hu).mpr h6]
  · exact .inl fun u hu ↦ (k u hu).resolve_right fun h ↦ hc ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- The set `X'` is a finite change of `X` outside `D`. -/
@[expose] def IsChange (D X X' : Set ℕ) : Prop :=
  (symmDiff X X').Finite ∧ Disjoint (symmDiff X X') D

theorem IsChange.refl (D X : Set ℕ) : IsChange D X X := by simp [IsChange]

private theorem change_cube {E D X W G : Set ℕ} {a b : Set ℕ → Prop}
    (hand : ∀ X₁ X₂ W₁ W₂, IsChange D X X₁ → IsChange D X X₂ → IsChange D W W₁ →
      IsChange D W W₂ → X₁ ∩ W₁ ∩ E = X₂ ∩ W₂ ∩ E → (a X₁ ∧ b W₁ ↔ a X₂ ∧ b W₂))
    (hor : ∀ X₁ X₂ W₁ W₂, IsChange D X X₁ → IsChange D X X₂ → IsChange D W W₁ →
      IsChange D W W₂ → (X₁ ∪ W₁) ∩ E = (X₂ ∪ W₂) ∩ E → (a X₁ ∨ b W₁ ↔ a X₂ ∨ b W₂))
    (hG : G.Finite) (hGD : Disjoint G D) :
    (∀ X₁, symmDiff X X₁ ⊆ G → (a X₁ ↔ a X)) ∨
      ∃ i ∈ G, i ∈ E ∧ ∀ X₁, symmDiff X X₁ ⊆ G → (a X₁ ↔ i ∈ X₁) := by
  have hm (Z u : Set ℕ) (hu : u ⊆ G) : IsChange D Z (Z \ G ∪ u) := by
    have : symmDiff Z (Z \ G ∪ u) ⊆ G := fun n hn ↦ by
      have := @hu n
      simp only [mem_symmDiff, mem_union, Set.mem_sdiff] at hn
      tauto
    exact ⟨hG.subset this, hGD.mono_left this⟩
  have ht : Tied E G (fun u ↦ a (X \ G ∪ u)) (fun v ↦ b (W \ G ∪ v)) := by
    refine ⟨fun u hu v hv u' hu' v' hv' he ↦ hand _ _ _ _ (hm _ _ hu) (hm _ _ hu') (hm _ _ hv)
      (hm _ _ hv') ?_, fun u hu v hv u' hu' v' hv' he ↦ hor _ _ _ _ (hm _ _ hu) (hm _ _ hu')
        (hm _ _ hv) (hm _ _ hv') ?_⟩ <;>
    · ext n
      have h1 := Set.ext_iff.mp he n
      by_cases hn : n ∈ G
      · simpa only [mem_inter_iff, mem_union, Set.mem_sdiff, hn, not_true, and_false,
          false_or] using h1
      · have h2 := notMem_subset hu hn
        have h3 := notMem_subset hv hn
        have h4 := notMem_subset hu' hn
        have h5 := notMem_subset hv' hn
        simp only [mem_inter_iff, mem_union, Set.mem_sdiff, h2, h3, h4, h5]
  have hX {X₁ : Set ℕ} (h : symmDiff X X₁ ⊆ G) : X \ G ∪ X₁ ∩ G = X₁ := by
    ext n
    have := @h n
    simp only [mem_symmDiff, mem_union, Set.mem_sdiff, mem_inter_iff] at this ⊢
    tauto
  have h0 : symmDiff X X ⊆ G := by simp
  rcases ht.const_or_eval hG with h | ⟨i, hi, hiE, h⟩
  · refine .inl fun X₁ h1 ↦ ?_
    have h2 := (h (X₁ ∩ G) inter_subset_right).trans (h (X ∩ G) inter_subset_right).symm
    simpa only [hX h1, hX h0] using h2
  · refine .inr ⟨i, hi, hiE, fun X₁ h1 ↦ ?_⟩
    have h2 := h (X₁ ∩ G) inter_subset_right
    simpa only [hX h1, mem_inter_iff, hi, and_true] using h2

/-- If the conjunction of `a X₁` and `b W₁` depends only on the trace of `X₁ ∩ W₁` on `E`, and the
disjunction only on that of `X₁ ∪ W₁`, for all finite changes `X₁` of `X` and `W₁` of `W` outside
`D`, then `a` is constant on the finite changes of `X`, or it is the membership of a fixed point. -/
theorem const_or_eval {E D X W : Set ℕ} {a b : Set ℕ → Prop}
    (hand : ∀ X₁ X₂ W₁ W₂, IsChange D X X₁ → IsChange D X X₂ → IsChange D W W₁ →
      IsChange D W W₂ → X₁ ∩ W₁ ∩ E = X₂ ∩ W₂ ∩ E → (a X₁ ∧ b W₁ ↔ a X₂ ∧ b W₂))
    (hor : ∀ X₁ X₂ W₁ W₂, IsChange D X X₁ → IsChange D X X₂ → IsChange D W W₁ →
      IsChange D W W₂ → (X₁ ∪ W₁) ∩ E = (X₂ ∪ W₂) ∩ E → (a X₁ ∨ b W₁ ↔ a X₂ ∨ b W₂)) :
    (∀ X₁, IsChange D X X₁ → (a X₁ ↔ a X)) ∨
      ∃ i ∈ E, i ∉ D ∧ ∀ X₁, IsChange D X X₁ → (a X₁ ↔ i ∈ X₁) := by
  by_cases hc : ∀ X₁, IsChange D X X₁ → (a X₁ ↔ a X)
  · exact .inl hc
  obtain ⟨X₁, h2⟩ := not_forall.mp hc
  obtain ⟨h1, h2⟩ := Classical.not_imp.mp h2
  obtain ⟨i, hi, hiE, h⟩ := (change_cube hand hor h1.1 h1.2).resolve_left
    fun h ↦ h2 (h X₁ Subset.rfl)
  refine .inr ⟨i, hiE, disjoint_left.mp h1.2 hi, fun X₂ h3 ↦ ?_⟩
  obtain ⟨j, hj, hjE, h'⟩ := (change_cube hand hor (h1.1.union h3.1)
    (disjoint_union_left.mpr ⟨h1.2, h3.2⟩)).resolve_left fun h ↦ h2 (h X₁ subset_union_left)
  obtain rfl : i = j := by
    by_contra hne
    have hs : symmDiff X (symmDiff X {i}) = {i} := symmDiff_symmDiff_cancel_left X {i}
    have hs' : symmDiff X (symmDiff X {i}) ⊆ symmDiff X X₁ := by
      rw [hs]
      exact singleton_subset_iff.mpr hi
    have k1 := (h _ hs').symm.trans (h' _ (hs'.trans subset_union_left))
    have k2 := (h X (by simp)).symm.trans (h' X (by simp))
    have hji : ¬ j = i := fun h ↦ hne h.symm
    simp only [mem_symmDiff, mem_singleton_iff, hji, not_false_eq_true, and_true, false_and,
      or_false, not_true, and_false, false_or, true_and] at k1
    exact iff_not_self (k2.trans k1.symm)
  exact h' X₂ subset_union_right

end TopologyByExample.TrivialAutomorphisms
