/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.GalwayScale

/-!
# Comparable pairs of finite tuples of rows

In each of finitely many coordinates we may pass to an unbounded set
of indices on which either the row is constant or each row occurs
only boundedly often. In the latter case, past some index, all rows
eventually dominate any prescribed function. Take one representative
of every simultaneous finite prefix and bound the tails of these
representatives. Any sufficiently late tuple dominates one of its
earlier representatives on the whole domain.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Galway.ScaleData

open Set Filter SuccLine
open Cardinal hiding univ

variable {μ : Cardinal.{0}} {I J : Type}

theorem representatives (f : I → J) (P : Set I) :
    ∃ A ⊆ P, #A ≤ #J ∧ ∀ j ∈ P, ∃ i ∈ A, f i = f j := by
  obtain ⟨A, ha, hin, he⟩ := (surjOn_image f P).exists_subset_injOn_image_eq
  refine ⟨A, ha, (mk_image_eq_of_injOn f A hin).symm.le.trans (mk_set_le _), fun j hj ↦ ?_⟩
  exact he.symm.subset (mem_image_of_mem f hj)

/-- An unbounded set of indices in the successor ordinal. -/
def Large (P : Set (Line μ)) : Prop := ∀ a, ∃ i ∈ P, a < i

theorem large_fibre (hμ : ℵ₀ ≤ μ) {P : Set (Line μ)} (hp : Large P)
    (f : Line μ → I) (hi : #I ≤ μ) : ∃ x, Large {i ∈ P | f i = x} := by
  by_contra! hn
  have hb (x : I) : ∃ a, ∀ i ∈ P, f i = x → i ≤ a := by
    by_contra! h
    exact hn x fun a ↦ by
      obtain ⟨i, hi', he, hlt⟩ := h a
      exact ⟨i, ⟨hi', he⟩, hlt⟩
  choose b hb using hb
  obtain ⟨a, ha⟩ := exists_bound hμ hi b
  obtain ⟨i, hi', hi''⟩ := hp a
  exact hi''.not_ge ((hb _ i hi' rfl).trans (ha _).le)

variable (S : ScaleData μ)

private def Stable (f : Line μ → S.Row) (P : Set (Line μ)) : Prop :=
  (∀ i ∈ P, ∀ j ∈ P, f i = f j) ∨
  (∀ x, ∃ a, ∀ i ∈ P, f i = x → i ≤ a)

private theorem stabilize (f : Line μ → J → S.Row) {P : Set (Line μ)}
    (hp : Large P) (T : Finset J) :
    ∃ B ⊆ P, Large B ∧ ∀ t ∈ T, S.Stable (fun i ↦ f i t) B := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨P, Subset.rfl, hp, by simp⟩
  | @insert t T _ ih =>
    obtain ⟨B, hb, hl, hm⟩ := ih
    have hC : ∃ C ⊆ B, Large C ∧ S.Stable (fun i ↦ f i t) C := by
      by_cases h : ∀ x, ∃ a, ∀ i ∈ B, f i t = x → i ≤ a
      · exact ⟨B, Subset.rfl, hl, Or.inr h⟩
      push Not at h
      obtain ⟨x, hx⟩ := h
      refine ⟨{i ∈ B | f i t = x}, fun _ hi ↦ hi.1, ?_,
        Or.inl (fun _ hi _ hj ↦ hi.2.trans hj.2.symm)⟩
      intro a
      obtain ⟨i, hi, he, hlt⟩ := hx a
      exact ⟨i, ⟨hi, he⟩, hlt⟩
    obtain ⟨C, hc, hl', ht⟩ := hC
    refine ⟨C, hc.trans hb, hl', ?_⟩
    intro u hu
    rcases Finset.mem_insert.mp hu with rfl | hu
    · exact ht
    rcases hm u hu with h | h
    · exact Or.inl (fun i hi j hj ↦ h i (hc hi) j (hc hj))
    refine Or.inr fun x ↦ ?_
    obtain ⟨a, ha⟩ := h x
    exact ⟨a, fun i hi ↦ ha i (hc hi)⟩

private theorem tails (f : Line μ → S.Row) {B : Set (Line μ)} (hs : S.Stable f B)
    (A : ℕ → Set (Line μ)) (ha : ∀ n, A n ⊆ B) (hc : ∀ n, #(A n) ≤ S.cf n) :
    ∃ a, ∀ j ∈ B, a < j → ∀ᶠ k in atTop,
      ∀ n, n < k → ∀ i ∈ A n, (f i).val k ≤ (f j).val k := by
  rcases hs with h | h
  · refine ⟨Classical.arbitrary _, fun j hj _ ↦ Eventually.of_forall ?_⟩
    intro k n _ i hi
    rw [h i (ha n hi) j hj]
  obtain ⟨g, hg⟩ := S.envelope (fun n ↦ f '' A n) fun n ↦ mk_image_le.trans (hc n)
  choose b hb using h
  obtain ⟨a, ha'⟩ := exists_bound S.infinite (S.exceptions g) (fun x ↦ b x.val)
  refine ⟨a, fun j hj hlt ↦ ?_⟩
  have hdom : ∀ᶠ k in atTop, g k < (f j).val k := by
    by_contra hn
    exact hlt.not_ge ((hb _ j hj rfl).trans (ha' ⟨f j, hn⟩).le)
  exact hdom.mono fun k hk n hn i hi ↦
    (hg k n hn _ (mem_image_of_mem f hi)).trans hk.le

/-- On any unbounded family of finite tuples one tuple is coordinatewise
below a later one and agrees with it through any prescribed finite prefix. -/
theorem comparable [Finite J] (f : Line μ → J → S.Row) {P : Set (Line μ)}
    (hp : Large P) (N : ℕ) :
    ∃ i ∈ P, ∃ j ∈ P, i < j ∧ ∀ t, (f i t).val ≤ (f j t).val ∧
      S.cut N (f i t) = S.cut N (f j t) := by
  let := Fintype.ofFinite J
  obtain ⟨B, hb, hl, hs⟩ := S.stabilize f hp Finset.univ
  let p (n : ℕ) (i : Line μ) (t : J) := S.cut n (f i t)
  choose A ha hc he using fun n ↦ representatives (p n) B
  have hsize (n : ℕ) := (hc n).trans (S.prefix_power_le n J)
  have hu : #(⋃ n, A n) ≤ μ := (mk_iUnion_le A).trans
    (mul_le_of_le S.infinite (mk_le_aleph0.trans S.infinite)
      (ciSup_le' fun n ↦ (hsize n).trans (S.small n)))
  obtain ⟨a, ha'⟩ := exists_bound S.infinite hu Subtype.val
  choose b hb' using fun t ↦ S.tails (fun i ↦ f i t) (hs t (Finset.mem_univ t)) A ha hsize
  obtain ⟨c, hc'⟩ := exists_bound S.infinite (mk_le_aleph0.trans S.infinite) b
  obtain ⟨j, hj, hj'⟩ := hl (max a c)
  have ht : ∀ᶠ k in atTop, ∀ t, ∀ n, n < k →
      ∀ i ∈ A n, (f i t).val k ≤ (f j t).val k :=
    eventually_all.mpr fun t ↦ hb' t j hj ((hc' t).trans ((le_max_right _ _).trans_lt hj'))
  obtain ⟨n, hn⟩ := eventually_atTop.mp ht
  let m := max n N
  obtain ⟨i, hi, hij⟩ := he m j hj
  have hia : i < a := ha' ⟨i, mem_iUnion.mpr ⟨m, hi⟩⟩
  refine ⟨i, hb (ha _ hi), j, hb hj, hia.trans ((le_max_left _ _).trans_lt hj'), ?_⟩
  intro t
  have het : S.cut m (f i t) = S.cut m (f j t) := congrFun hij t
  exact ⟨S.le_of_cut het (fun k hk ↦ hn k ((le_max_left _ _).trans hk.le) t m hk i hi),
    S.cut_mono (le_max_right _ _) het⟩

end TopologyByExample.OpenProblems.Resolved.Galway.ScaleData
