/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialProducts.Factors
public import TopologyByExample.Theorems.DistributivityCompactum
import all TopologyByExample.Theorems.DistributivityCompactum

/-!
# The product obstruction at the distributivity number

Use the almost disjoint families of the compactum construction in
`DistributivityCompactum`, taking the closure separately in each factor.
A convergent subsequence would have to be almost contained in one member
of each almost disjoint family. This is the upper bound in the theorem
of Nyikos, Pelant and Simon and of Frič and Vojtáš on van Douwen's cardinal.

This file was written by Codex (OpenAI's AI model), adapting an argument formalised by
Claude (Anthropic's AI model), both working under the direction of David R. MacIver.
-/

open Set Filter Topology Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SequentialProducts

open CardinalCharacteristics EncyclopediaAndHandbook

/-- At the distributivity number, even compact Hausdorff sequentially compact
factors can have a product which fails to be sequentially compact. -/
theorem product_obstruction :
    ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
      #I = distributivityNumber ∧
      (∀ i, CompactSpace (X i) ∧ T2Space (X i) ∧ SeqCompactSpace (X i)) ∧
      ¬ SeqCompactSpace (∀ i, X i) := by
  classical
  obtain ⟨C, hC, ⟨Y, hY, hno⟩, hc⟩ := exists_distributivityNumber
  choose M hMG hMd hMi using fun G : C ↦ exists_maximal_almostDisjoint (hC G G.property)
  let e (i : C) (n : ℕ) (s : M i) := decide (n ∈ s.val)
  let K (i : C) := closure (range (e i))
  let X (i : C) := ↥(K i)
  refine ⟨C, X, fun _ ↦ inferInstance, hc, ?_, fun hs ↦ ?_⟩
  · intro i
    refine ⟨isCompact_iff_compactSpace.mp isClosed_closure.isCompact, inferInstance,
      factor_seqCompact (e := e i) ?_⟩
    intro a b hab
    refine (hMd i _ a.property _ b.property (mt Subtype.ext hab)).subset ?_
    exact fun _ h ↦ ⟨of_decide_eq_true h.1, of_decide_eq_true h.2⟩
  let y := hY.natEmbedding
  let x (n : ℕ) (i : C) : X i := ⟨e i (y n), subset_closure (mem_range_self _)⟩
  obtain ⟨z, -, φ, hφ, hz⟩ := isSeqCompact_univ (x := x) fun _ ↦ mem_univ _
  let ψ (n : ℕ) : ℕ := y (φ n)
  have hψ : (range ψ).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp (y.injective.comp hφ.injective))
  obtain ⟨G, hG, hmiss⟩ := hno (range ψ) (range_subset_iff.mpr fun n ↦ (y (φ n)).property) hψ
  let i : C := ⟨G, hG⟩
  obtain ⟨A, hA, hi⟩ := hMi i _ hψ
  let a : M i := ⟨A, hA⟩
  have he : ∀ᶠ n in atTop, e i (ψ n) a = (z i).val a := by
    have ht := (continuous_subtypeVal.tendsto _).comp (tendsto_pi_nhds.mp hz i)
    exact (tendsto_pi_nhds.mp ht a).eventually
      ((isOpen_discrete ({(z i).val a} : Set Bool)).mem_nhds rfl)
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at he
  cases hb : (z i).val a
  · refine hi ((he.image ψ).subset ?_)
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, fun h ↦ ?_, rfl⟩
    rw [hb] at h
    exact of_decide_eq_false h hn
  · refine hmiss ((hC G hG).2.1 A (hMG i hA) _ hψ ((he.image ψ).subset ?_))
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, fun h ↦ ?_, rfl⟩
    rw [hb] at h
    exact hn (of_decide_eq_true h)

end TopologyByExample.OpenProblems.Resolved.SequentialProducts
