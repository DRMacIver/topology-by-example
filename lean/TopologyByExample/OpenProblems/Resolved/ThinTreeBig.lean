/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinTreeSides
public import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Large families of finite extensions

Fix a set `A` of conditions for a tree, a finite coloured set `K` and a number `k`. A side `σ` is
*large* if the sets of `k` coloured nodes that, added to `K` on a side above `σ`, give a condition
above a member of `A` cannot be hit by a countable set of nodes, and if this remains true for all
sides above `σ`. Then these sets can also avoid any finite number of chains, and there is an
ultrafilter on them that contains all these requirements. Consequently finitely many large sides
have such extensions by nodes that are pairwise incomparable across different sides. This is the
combinatorial content of the statement that a countably closed partial order adds no cofinal branch
to the tree.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.ThinTrees

variable {I κ T : Type} [LinearOrder I] [LinearOrder κ] [PartialOrder T] {ht : T → κ}
  {A : Set (Cond I ht)} {σ τ : Side I ht} {K : Set (T × ℕ)} {k : ℕ}

/-- The coloured nodes `L`, added to `K` on some side above `σ`, give a condition above the member
`a` of `A`. -/
def Hit (A : Set (Cond I ht)) (σ : Side I ht) (K : Set (T × ℕ)) (L : Fin k → T × ℕ)
    (a : Cond I ht) : Prop :=
  a ∈ A ∧ ∃ ρ, σ ≤ ρ ∧ ρ.Fits (K ∪ range L) ∧ a.side ≤ ρ ∧ a.colours ⊆ K ∪ range L

theorem Hit.anti {L : Fin k → T × ℕ} {a : Cond I ht} (h : Hit A τ K L a) (hst : σ ≤ τ) :
    Hit A σ K L a :=
  let ⟨ha, ρ, hρ, h'⟩ := h
  ⟨ha, ρ, hst.trans hρ, h'⟩

/-- No countable set of nodes meets all extensions by `k` coloured nodes, even after removing
countably many members of `A`. -/
def Big (A : Set (Cond I ht)) (σ : Side I ht) (K : Set (T × ℕ)) (k : ℕ) : Prop :=
  ∀ E : Set T, E.Countable → ∀ A' : Set (Cond I ht), A'.Countable →
    ∃ (L : Fin k → T × ℕ) (a : Cond I ht), Hit A σ K L a ∧ a ∉ A' ∧ ∀ i, (L i).1 ∉ E

/-- All sides above `σ` are big. -/
def Large (A : Set (Cond I ht)) (σ : Side I ht) (K : Set (T × ℕ)) (k : ℕ) : Prop :=
  ∀ τ, σ ≤ τ → Big A τ K k

theorem Large.mono (h : Large A σ K k) (hst : σ ≤ τ) : Large A τ K k :=
  fun _ hρ ↦ h _ (hst.trans hρ)

/-- On a large side the extensions can avoid finitely many chains, and their new nodes can be
high. -/
theorem Large.exists_avoid (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I]
    (h : Large A σ K k) {E : Set T} (hE : E.Countable) (γ : κ) {ℬ : Set (Set T)} (hf : ℬ.Finite)
    (hℬ : ∀ B ∈ ℬ, IsChain (· ≤ ·) B) :
    ∃ L : Fin k → T × ℕ, (∃ a, Hit A σ K L a) ∧ (∀ i, (L i).1 ∉ E) ∧
      (∀ i, ht (L i).1 ∈ σ.heights ∨ γ < ht (L i).1) ∧ ∀ B ∈ ℬ, ∀ i, (L i).1 ∉ B := by
  obtain ⟨x, hx⟩ := hT.bounded (insert γ σ.heights) (σ.countable_heights.insert _)
  obtain ⟨σ₁, h₁, j, -, hl⟩ := Side.exists_level hI σ
    (fun y hy ↦ hx y (mem_insert_of_mem _ hy)) (Classical.arbitrary I)
  obtain ⟨τ, hτ, hB⟩ := Side.exists_confine_finite hT hI σ₁ hf hℬ
  obtain ⟨L, a, ha, -, hL⟩ := h τ (h₁.trans hτ) (E ∪ ⋃ B ∈ ℬ, {t ∈ B | ht t ∈ τ.heights})
    (hE.union (hf.countable.biUnion fun B hB ↦ hT.countable_chain (hℬ B hB) τ.countable_heights))
    ∅ countable_empty
  refine ⟨L, ⟨a, ha.anti (h₁.trans hτ)⟩, fun i hi ↦ hL i (.inl hi), fun i ↦ ?_, fun B hBℬ i hi ↦ ?_⟩
  · obtain ⟨-, ρ, hρ, hfit, -⟩ := ha
    have hm := hfit.level (L i) (.inr (mem_range_self i))
    rcases Side.mem_heights_or (hτ.trans hρ) hm with h2 | h2
    · obtain ⟨u, hu, hux⟩ := h2
      rw [hl] at hu
      rcases hu with rfl | hu
      · exact .inr (hux ▸ hx γ (mem_insert _ _))
      · exact .inl ⟨u, hu, hux⟩
    · exact .inr ((hx γ (mem_insert _ _)).trans (h2 x ⟨(j, x), hl ▸ mem_insert _ _, rfl⟩))
  · obtain ⟨-, ρ, hρ, hfit, -⟩ := ha
    exact hL i (.inr (mem_iUnion₂.2 ⟨B, hBℬ, hi,
      hB B hBℬ ρ hρ _ hfit (L i) (.inr (mem_range_self i)) hi⟩))

/-- An ultrafilter on the extensions of a side that avoids all countable sets and all chains. -/
structure IsGood (A : Set (Cond I ht)) (σ : Side I ht) (K : Set (T × ℕ))
    (U : Ultrafilter (Fin k → T × ℕ)) : Prop where
  hit : ∀ᶠ L : Fin k → T × ℕ in U, ∃ a, Hit A σ K L a
  avoid : ∀ E : Set T, E.Countable → ∀ᶠ L : Fin k → T × ℕ in U, ∀ i, (L i).1 ∉ E
  high : ∀ γ, ∀ᶠ L : Fin k → T × ℕ in U, ∀ i, ht (L i).1 ∈ σ.heights ∨ γ < ht (L i).1
  chain : ∀ B : Set T, IsChain (· ≤ ·) B → ∀ᶠ L : Fin k → T × ℕ in U, ∀ i, (L i).1 ∉ B

theorem Large.exists_isGood (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I]
    (h : Large A σ K k) : ∃ U : Ultrafilter (Fin k → T × ℕ), IsGood A σ K U := by
  obtain ⟨γ₀, -⟩ := hT.bounded ∅ countable_empty
  let Idx := {E : Set T // E.Countable} × κ × {ℬ : Set (Set T) // ℬ.Finite ∧
    ∀ B ∈ ℬ, IsChain (· ≤ ·) B}
  let S (p : Idx) : Set (Fin k → T × ℕ) := {L | (∃ a, Hit A σ K L a) ∧ (∀ i, (L i).1 ∉ p.1.val) ∧
      (∀ i, ht (L i).1 ∈ σ.heights ∨ p.2.1 < ht (L i).1) ∧ ∀ B ∈ p.2.2.val, ∀ i, (L i).1 ∉ B}
  let p₀ : Idx := (⟨∅, countable_empty⟩, γ₀, ⟨∅, finite_empty, by simp⟩)
  have : Nonempty Idx := ⟨p₀⟩
  have hne : (⨅ p : Idx, 𝓟 (S p)).NeBot := by
    refine iInf_neBot_of_directed' (fun p q ↦ ?_) fun p ↦ principal_neBot_iff.2
      (h.exists_avoid hT hI p.1.property p.2.1 p.2.2.property.1 p.2.2.property.2)
    refine ⟨(⟨p.1.val ∪ q.1.val, p.1.property.union q.1.property⟩, max p.2.1 q.2.1,
      ⟨p.2.2.val ∪ q.2.2.val, p.2.2.property.1.union q.2.2.property.1, ?_⟩),
      principal_mono.2 ?_, principal_mono.2 ?_⟩
    · rintro B (hB | hB)
      exacts [p.2.2.property.2 B hB, q.2.2.property.2 B hB]
    · exact fun L hL ↦ ⟨hL.1, fun i hi ↦ hL.2.1 i (.inl hi),
        fun i ↦ (hL.2.2.1 i).imp id (le_max_left _ _).trans_lt, fun B hB ↦ hL.2.2.2 B (.inl hB)⟩
    · exact fun L hL ↦ ⟨hL.1, fun i hi ↦ hL.2.1 i (.inr hi),
        fun i ↦ (hL.2.2.1 i).imp id (le_max_right _ _).trans_lt, fun B hB ↦ hL.2.2.2 B (.inr hB)⟩
  have hU (p : Idx) : S p ∈ Ultrafilter.of (⨅ p : Idx, 𝓟 (S p)) :=
    Ultrafilter.of_le _ (mem_iInf_of_mem p (mem_principal_self _))
  refine ⟨Ultrafilter.of (⨅ p : Idx, 𝓟 (S p)), ?_, fun E hE ↦ ?_, fun γ ↦ ?_, fun B hB ↦ ?_⟩
  · exact mem_of_superset (hU p₀) fun L hL ↦ hL.1
  · exact mem_of_superset (hU (⟨E, hE⟩, p₀.2)) fun L hL ↦ hL.2.1
  · exact mem_of_superset (hU (p₀.1, γ, p₀.2.2)) fun L hL ↦ hL.2.2.1
  · exact mem_of_superset (hU (p₀.1, γ₀, ⟨{B}, finite_singleton _, by simpa using hB⟩))
      fun L hL ↦ hL.2.2.2 B rfl

/-- The nodes that are almost always below the `j`-th node. -/
def under (U : Ultrafilter (Fin k → T × ℕ)) (j : Fin k) : Set T :=
  {t | ∀ᶠ L : Fin k → T × ℕ in U, t < (L j).1}

theorem isChain_under (hT : IsThinTree ht) (U : Ultrafilter (Fin k → T × ℕ)) (j : Fin k) :
    IsChain (· ≤ ·) (under U j) := by
  intro s hs t ht' _
  obtain ⟨L, h1, h2⟩ := (Filter.Eventually.and hs ht').exists
  exact hT.total h1.le h2.le

/-- A node that is not almost always below one of the nodes is almost always incomparable to all of
them. -/
theorem IsGood.eventually_incomparable (hT : IsThinTree ht) {U : Ultrafilter (Fin k → T × ℕ)}
    (hU : IsGood A σ K U) {t : T} (h : ∀ j, t ∉ under U j) :
    ∀ᶠ L : Fin k → T × ℕ in U, ∀ j, ¬ t ≤ (L j).1 ∧ ¬ (L j).1 ≤ t := by
  have h1 : ∀ᶠ L : Fin k → T × ℕ in U, ∀ j, ¬ t < (L j).1 :=
    eventually_all.2 fun j ↦ Ultrafilter.eventually_not.2 (h j)
  have hc : (insert t {s ∈ Iic t | ht s ∈ σ.heights}).Countable :=
    (hT.countable_chain (fun s hs s' hs' _ ↦ hT.total hs hs') σ.countable_heights).insert _
  filter_upwards [h1, hU.avoid _ hc, hU.high (ht t)] with L h1 h2 h3 j
  refine ⟨fun hle ↦ ?_, fun hle ↦ ?_⟩
  · rcases hle.eq_or_lt with he | hlt
    · exact h2 j (.inl he.symm)
    · exact h1 j hlt
  · rcases h3 j with h4 | h4
    · exact h2 j (.inr ⟨hle, h4⟩)
    · exact (hT.mono hle).not_gt h4

/-- Finitely many large sides have extensions by nodes that are incomparable across different
sides. -/
theorem exists_incomparable (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I]
    {ι : Type} [Finite ι] (σ : ι → Side I ht) (h : ∀ s, Large A (σ s) K k) :
    ∃ L : ι → Fin k → T × ℕ, (∀ s, ∃ a, Hit A (σ s) K (L s) a) ∧
      ∀ s s', s ≠ s' → ∀ i j, ¬ (L s i).1 ≤ (L s' j).1 := by
  classical
  have := Fintype.ofFinite ι
  choose U hU using fun s ↦ (h s).exists_isGood hT hI
  have key (F : Finset ι) : ∃ L : ι → Fin k → T × ℕ, (∀ s ∈ F, (∃ a, Hit A (σ s) K (L s) a) ∧
      ∀ s' j i, (L s i).1 ∉ under (U s') j) ∧
      ∀ s ∈ F, ∀ s' ∈ F, s ≠ s' → ∀ i j, ¬ (L s i).1 ≤ (L s' j).1 := by
    induction F using Finset.induction_on with
    | empty => exact ⟨fun s ↦ ((hU s).hit.exists).choose, by simp, by simp⟩
    | insert s₀ F hs₀ ih =>
      obtain ⟨L, h1, h2⟩ := ih
      have e1 : ∀ᶠ M : Fin k → T × ℕ in U s₀, ∀ s' j i, (M i).1 ∉ under (U s') j :=
        eventually_all.2 fun s' ↦ eventually_all.2 fun j ↦
          (hU s₀).chain _ (isChain_under hT (U s') j)
      have e2 : ∀ᶠ M : Fin k → T × ℕ in U s₀, ∀ s i, s ∈ F → ∀ j,
          ¬ (L s i).1 ≤ (M j).1 ∧ ¬ (M j).1 ≤ (L s i).1 := by
        refine eventually_all.2 fun s ↦ eventually_all.2 fun i ↦ ?_
        by_cases hs : s ∈ F
        · filter_upwards [(hU s₀).eventually_incomparable hT fun j ↦ (h1 s hs).2 s₀ j i]
            with M hM _ using hM
        · exact Eventually.of_forall fun _ h ↦ (hs h).elim
      obtain ⟨M, hM, hM1, hM2⟩ := ((hU s₀).hit.and (e1.and e2)).exists
      have hne {s} (hs : s ∈ F) : s ≠ s₀ := fun h ↦ hs₀ (h ▸ hs)
      refine ⟨Function.update L s₀ M, fun s hs ↦ ?_, fun s hs s' hs' hss ↦ ?_⟩
      · rcases Finset.mem_insert.1 hs with rfl | hs
        · simpa using ⟨hM, hM1⟩
        · simpa [Function.update_of_ne (hne hs)] using h1 s hs
      · rcases Finset.mem_insert.1 hs with h3 | h3 <;>
          rcases Finset.mem_insert.1 hs' with h4 | h4
        · exact (hss (h3.trans h4.symm)).elim
        · intro i j
          rw [h3, Function.update_self, Function.update_of_ne (hne h4)]
          exact (hM2 s' j h4 i).2
        · intro i j
          rw [h4, Function.update_self, Function.update_of_ne (hne h3)]
          exact (hM2 s i h3 j).1
        · intro i j
          rw [Function.update_of_ne (hne h3), Function.update_of_ne (hne h4)]
          exact h2 s h3 s' h4 hss i j
  obtain ⟨L, h1, h2⟩ := key Finset.univ
  exact ⟨L, fun s ↦ (h1 s (Finset.mem_univ _)).1,
    fun s s' ↦ h2 s (Finset.mem_univ _) s' (Finset.mem_univ _)⟩

end TopologyByExample.OpenProblems.Resolved.ThinTrees
