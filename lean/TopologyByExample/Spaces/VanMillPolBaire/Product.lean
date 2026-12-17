/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Theorems.EngelkingIntegration
import Mathlib.Tactic.TypeStar

/-!
# Products of sequence spaces with disjoint supremum sets are not Baire

Let `S` and `T` be disjoint unbounded subsets of `ω₁`. We show that the product
`SupSpace S × SupSpace T` is not a Baire space. The open sets
`D n = {(f, g) | g n < f i for some i, and f n < g j for some j}` are dense, but a pair in every
`D n` would have `sup g ≤ sup f` and `sup f ≤ sup g`, so the common supremum would lie in
`S ∩ T`.

Consequently, writing `X = SupSpace S ⊕ SupSpace T`, the countable power `ℕ → X` is not a Baire
space. The map `x ↦ (x 0, x 1)` is an open quotient map onto `X × X`, and `X × X` contains
`SupSpace S × SupSpace T` as an open subspace.

W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240, constructed a
Baire space whose square is not Baire (as recorded by J. van Mill and R. Pol, Topology Appl. 22
(1986), which was read); the Fleissner–Kunen paper was not read. The argument here was worked out by
the agents and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.StationaryBaire

open DOmega

/-- The interleaving sets: each sequence eventually exceeds the `n`-th term of the other. -/
def interleave (S T : Set OmegaOne) (n : ℕ) : Set (SupSpace S × SupSpace T) :=
  {p | (∃ i, toOmega (p.snd.val n) < toOmega (p.fst.val i)) ∧
    ∃ j, toOmega (p.fst.val n) < toOmega (p.snd.val j)}

theorem isOpen_interleave (S T : Set OmegaOne) (n : ℕ) : IsOpen (interleave S T n) := by
  have hq : IsOpen {q : DOmega × DOmega | toOmega q.fst < toOmega q.snd} := isOpen_discrete _
  have hv : ∀ k, Continuous fun p : SupSpace S × SupSpace T ↦ p.fst.val k := fun k ↦
    (continuous_apply k).comp (continuous_subtypeVal.comp continuous_fst)
  have hw : ∀ k, Continuous fun p : SupSpace S × SupSpace T ↦ p.snd.val k := fun k ↦
    (continuous_apply k).comp (continuous_subtypeVal.comp continuous_snd)
  have h1 : ∀ i, IsOpen {p : SupSpace S × SupSpace T | toOmega (p.snd.val n) <
      toOmega (p.fst.val i)} := fun i ↦ hq.preimage ((hw n).prodMk (hv i))
  have h2 : ∀ j, IsOpen {p : SupSpace S × SupSpace T | toOmega (p.fst.val n) <
      toOmega (p.snd.val j)} := fun j ↦ hq.preimage ((hv n).prodMk (hw j))
  have : interleave S T n = (⋃ i, {p : SupSpace S × SupSpace T |
      toOmega (p.snd.val n) < toOmega (p.fst.val i)}) ∩
      ⋃ j, {p : SupSpace S × SupSpace T | toOmega (p.fst.val n) < toOmega (p.snd.val j)} := by
    ext p
    simp [interleave]
  rw [this]
  exact (isOpen_iUnion h1).inter (isOpen_iUnion h2)

/-- Modify `f` from position `m` on to the constant sequence `α`; when `α` bounds the first `m`
terms, the supremum becomes `α` and the first `m` terms are kept. -/
theorem exists_modify {f : ℕ → DOmega} {m : ℕ} {S : Set OmegaOne} (hS : Unbounded S)
    (M : OmegaOne) : ∃ f' ∈ cyl (pref f m), seqSup f' ∈ S ∧ M < toOmega (f' m) := by
  obtain ⟨α, hα, hMα, hlt⟩ := hS.exists_gt_list (pref f m) M
  refine ⟨extend (pref f m) α, extend_mem_cyl _ _, ?_, ?_⟩
  · rw [seqSup_extend fun x hx ↦ (hlt x hx).le]
    exact hα
  · have := extend_length (pref f m) α
    rw [length_pref] at this
    rw [this]
    exact hMα

theorem dense_interleave {S T : Set OmegaOne} (hS : Unbounded S) (hT : Unbounded T) (n : ℕ) :
    Dense (interleave S T n) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨⟨⟨f, hf⟩, ⟨g, hg⟩⟩, hpU⟩
  have hemb : IsEmbedding (Prod.map (Subtype.val : SupSpace S → ℕ → DOmega)
      (Subtype.val : SupSpace T → ℕ → DOmega)) :=
    IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  obtain ⟨V, hV, rfl⟩ := hemb.isInducing.isOpen_iff.1 hU
  obtain ⟨A, B, hA, hB, hfA, hgB, hAB⟩ := isOpen_prod_iff.1 hV f g hpU
  obtain ⟨m₁, hm₁⟩ := exists_cyl_subset hA hfA
  obtain ⟨m₂, hm₂⟩ := exists_cyl_subset hB hgB
  set m := max (max m₁ m₂) (n + 1)
  have hm₁m : m₁ ≤ m := (le_max_left _ _).trans (le_max_left _ _)
  have hm₂m : m₂ ≤ m := (le_max_right _ _).trans (le_max_left _ _)
  have hnm : n < m := Nat.lt_of_succ_le (le_max_right _ _)
  obtain ⟨f', hf'c, hf'S, hf'm⟩ := exists_modify (f := f) (m := m) hS (toOmega (g n))
  obtain ⟨g', hg'c, hg'T, hg'm⟩ := exists_modify (f := g) (m := m) hT (toOmega (f n))
  have hfn : toOmega (f' n) = toOmega (f n) := by
    rw [hf'c n (by simpa using hnm), getElem_pref]
  have hgn : toOmega (g' n) = toOmega (g n) := by
    rw [hg'c n (by simpa using hnm), getElem_pref]
  refine ⟨(⟨f', hf'S⟩, ⟨g', hg'T⟩), ?_, ⟨m, ?_⟩, ⟨m, ?_⟩⟩
  · exact hAB ⟨hm₁ (cyl_pref_mono f hm₁m hf'c), hm₂ (cyl_pref_mono g hm₂m hg'c)⟩
  · simp only
    rw [hgn]
    exact hf'm
  · simp only
    rw [hfn]
    exact hg'm

theorem iInter_interleave_eq_empty {S T : Set OmegaOne} (hST : Disjoint S T) :
    ⋂ n, interleave S T n = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun ⟨⟨f, hf⟩, ⟨g, hg⟩⟩ hp ↦ ?_
  simp only [mem_iInter, interleave, mem_ofPred_eq] at hp
  have h1 : seqSup g ≤ seqSup f := seqSup_le fun n ↦ by
    obtain ⟨i, hi⟩ := (hp n).1
    exact hi.le.trans (le_seqSup f i)
  have h2 : seqSup f ≤ seqSup g := seqSup_le fun n ↦ by
    obtain ⟨j, hj⟩ := (hp n).2
    exact hj.le.trans (le_seqSup g j)
  have heq := le_antisymm h1 h2
  exact disjoint_left.1 hST hf (heq ▸ hg)

/-- For disjoint unbounded `S, T ⊆ ω₁`, the product `SupSpace S × SupSpace T` is not Baire. -/
theorem not_baireSpace_prod {S T : Set OmegaOne} (hS : Unbounded S) (hT : Unbounded T)
    (hST : Disjoint S T) : ¬BaireSpace (SupSpace S × SupSpace T) := by
  intro _
  obtain ⟨f, -, hf⟩ := exists_mem_cyl hS []
  obtain ⟨g, -, hg⟩ := exists_mem_cyl hT []
  have : Nonempty (SupSpace S × SupSpace T) := ⟨(⟨f, hf⟩, ⟨g, hg⟩)⟩
  have hd := dense_iInter_of_isOpen_nat (isOpen_interleave S T) (dense_interleave hS hT)
  rw [iInter_interleave_eq_empty hST] at hd
  exact not_nonempty_empty hd.nonempty

/-- The map `x ↦ (x 0, x 1)` from a countable power onto the square is an open quotient map. -/
theorem isOpenQuotientMap_zero_one (X : Type*) [TopologicalSpace X] [Nonempty X] :
    IsOpenQuotientMap fun x : ℕ → X ↦ (x 0, x 1) := by
  refine ⟨fun ⟨a, b⟩ ↦ ?_, by fun_prop, ?_⟩
  · inhabit X
    refine ⟨update (update (fun _ ↦ default) 0 a) 1 b, ?_⟩
    simp
  · intro O hO
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨x, hxO, rfl⟩
    obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hO x hxO
    refine ⟨(⋂ _ : 0 ∈ I, u 0) ×ˢ ⋂ _ : 1 ∈ I, u 1, ?_, ?_, ?_⟩
    · rintro ⟨a, b⟩ ⟨ha, hb⟩
      simp only [mem_iInter] at ha hb
      refine ⟨update (update x 0 a) 1 b, hIu fun i hi ↦ ?_, by simp⟩
      rcases eq_or_ne i 1 with rfl | h1
      · simpa using hb hi
      rcases eq_or_ne i 0 with rfl | h0
      · simpa using ha hi
      simpa [h0, h1] using (hu i hi).2
    · exact (isOpen_iInter_of_finite fun h ↦ (hu 0 h).1).prod
        (isOpen_iInter_of_finite fun h ↦ (hu 1 h).1)
    · simp only [mem_prod, mem_iInter]
      exact ⟨fun h ↦ (hu 0 h).2, fun h ↦ (hu 1 h).2⟩

/-- For disjoint unbounded `S, T ⊆ ω₁`, the countable power of `SupSpace S ⊕ SupSpace T` is not
a Baire space. -/
theorem not_baireSpace_pi_sum {S T : Set OmegaOne} (hS : Unbounded S) (hT : Unbounded T)
    (hST : Disjoint S T) : ¬BaireSpace (ℕ → SupSpace S ⊕ SupSpace T) := by
  intro h
  obtain ⟨f, -, hf⟩ := exists_mem_cyl hS []
  have : Nonempty (SupSpace S ⊕ SupSpace T) := ⟨Sum.inl ⟨f, hf⟩⟩
  have : BaireSpace ((SupSpace S ⊕ SupSpace T) × (SupSpace S ⊕ SupSpace T)) :=
    (isOpenQuotientMap_zero_one _).baireSpace
  exact not_baireSpace_prod hS hT hST
    ((IsOpenEmbedding.inl (X := SupSpace S) (Y := SupSpace T)).prodMap
      (IsOpenEmbedding.inr (X := SupSpace S) (Y := SupSpace T))).baireSpace

end TopologyByExample.OpenProblems.Solutions.StationaryBaire
