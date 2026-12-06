/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.bracket_ge: members of a bracket family are stronger conditions

Item 28.S.bracket_ge is a remark: for a condition `T` of Shelah's product tree forcing and a finite set
`s`, every subtree `T_η` in the bracket family `[T | s]` is a condition at least as strong as `T`. The
order of `ShelahTreeForcing V` puts stronger conditions higher, so `T ≤ T_η` means `T_η ⊆ T`. The remark
implicitly asserts that `T_η` is a condition (its comparison with `T` is made in the forcing), so the Lean
statement concludes that `T_η` is a condition together with the comparison. The standing hypothesis that
`V` is a P-family, under which the book works throughout this section, is included.

The subtree `T_η` is a perfect nonempty tree, and its sets `fbt_k` agree with those of `T` above the level of
`η`, so they differ from the `fbt_k` of `T` in finitely many levels, which the positive sets of a free filter
absorb. The comparison is written `T ≤ T_η` with the condition `T_η` ascribed the type `ShelahTreeForcing V`,
so that it is made in the forcing order; it holds because `T_η` is a subset of `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

private theorem bracket_mem_subtreeAt {T : Set ProductTreeNode} {η ν : ProductTreeNode} :
    ν ∈ subtreeAt T η ↔ ν ∈ T ∧ (productPreccurlyeq ν η ∨ productPreccurlyeq η ν) :=
  Iff.rfl

private theorem bracket_mem_treeAtLevel {T : Set ProductTreeNode} {n : ℕ} {x : ProductTreeNode} :
    x ∈ treeAtLevel T n ↔ x ∈ T ∧ x.1 + 1 = n :=
  Iff.rfl

/-- Two nodes below a common node are comparable under `≼`. -/
private theorem bracket_comparable_of_common_upper {a b c : ProductTreeNode}
    (hac : productPreccurlyeq a c) (hbc : productPreccurlyeq b c) :
    productPreccurlyeq a b ∨ productPreccurlyeq b a := by
  obtain ⟨hac1, hac2⟩ := hac
  obtain ⟨hbc1, hbc2⟩ := hbc
  rcases le_total a.1 b.1 with h | h
  · refine Or.inl ⟨h, fun l hl hm => ?_⟩
    have hc : l < c.1 + 1 := by omega
    exact (hac2 l hl hc).trans (hbc2 l hm hc).symm
  · refine Or.inr ⟨h, fun l hl hm => ?_⟩
    have hc : l < c.1 + 1 := by omega
    exact (hbc2 l hl hc).trans (hac2 l hm hc).symm

/-- Every node of `T_η` has two incomparable extensions inside `T_η`. -/
private theorem bracket_split {T : Set ProductTreeNode} (hT : IsPerfectProductTree T)
    {η x : ProductTreeNode} (hη : η ∈ T) (hx : x ∈ subtreeAt T η) :
    ∃ ν ∈ subtreeAt T η, ∃ ν' ∈ subtreeAt T η, productPreccurlyeq x ν ∧ productPreccurlyeq x ν' ∧
      ¬ productPreccurlyeq ν ν' ∧ ¬ productPreccurlyeq ν' ν := by
  obtain ⟨hxT, hcmp⟩ := bracket_mem_subtreeAt.1 hx
  rcases hcmp with h | h
  · obtain ⟨ν, hν, ν', hν', h1, h2, h3, h4⟩ := hT.2 η hη
    exact ⟨ν, bracket_mem_subtreeAt.2 ⟨hν, Or.inr h1⟩, ν',
      bracket_mem_subtreeAt.2 ⟨hν', Or.inr h2⟩, productPreccurlyeq_trans h h1,
      productPreccurlyeq_trans h h2, h3, h4⟩
  · obtain ⟨ν, hν, ν', hν', h1, h2, h3, h4⟩ := hT.2 x hxT
    exact ⟨ν, bracket_mem_subtreeAt.2 ⟨hν, Or.inr (productPreccurlyeq_trans h h1)⟩, ν',
      bracket_mem_subtreeAt.2 ⟨hν', Or.inr (productPreccurlyeq_trans h h2)⟩, h1, h2, h3, h4⟩

/-- The subtree `T_η` of a perfect tree `T` through a node `η ∈ T` is a perfect tree. -/
private theorem bracket_subtreeAt_perfect {T : Set ProductTreeNode} (hT : IsPerfectProductTree T)
    {η : ProductTreeNode} (hη : η ∈ T) : IsPerfectProductTree (subtreeAt T η) := by
  refine ⟨fun y hy ν hν => ?_, fun x hx => bracket_split hT hη hx⟩
  obtain ⟨hyT, hcy⟩ := bracket_mem_subtreeAt.1 hy
  refine bracket_mem_subtreeAt.2 ⟨hT.1 y hyT ν hν, ?_⟩
  rcases hcy with h | h
  · exact Or.inl (productPreccurlyeq_trans hν h)
  · exact bracket_comparable_of_common_upper hν h

/-- For a node `x` of `T_η` strictly above the level of `η`, the node `η` lies below `x`, and the
sequences extending `x` in `T_η` are those extending `x` in `T`. -/
private theorem bracket_thetaSet_eq {T : Set ProductTreeNode} {η x : ProductTreeNode}
    (hηx : productPreccurlyeq η x) : thetaSet (subtreeAt T η) x = thetaSet T x := by
  ext t
  rw [mem_thetaSet_iff, mem_thetaSet_iff, bracket_mem_subtreeAt]
  constructor
  · exact fun h => h.1
  · intro h
    exact ⟨h, Or.inr (productPreccurlyeq_trans hηx (productPreccurlyeq_extendNode x t))⟩

/-- Above the level of `η`, the sets `fbt_k` of `T` are sets `fbt_k` of `T_η`. -/
private theorem bracket_fbt_subset {T : Set ProductTreeNode} {η : ProductTreeNode} (k : ℕ) {n : ℕ}
    (hn : η.1 + 2 ≤ n) (hk : n ∈ fbt k T) : n ∈ fbt k (subtreeAt T η) := by
  rw [mem_fbt_iff] at hk ⊢
  intro x hx
  obtain ⟨hxS, hxn⟩ := bracket_mem_treeAtLevel.1 hx
  obtain ⟨hxT, hcmp⟩ := bracket_mem_subtreeAt.1 hxS
  have hηx : productPreccurlyeq η x := by
    rcases hcmp with h | h
    · exact absurd h.1 (by omega)
    · exact h
  rw [bracket_thetaSet_eq hηx]
  exact hk x (bracket_mem_treeAtLevel.2 ⟨hxT, hxn⟩)

/-- Halbeisen 28.S.bracket_ge. For a P-family `V`, a condition `T` and a finite set `s` of naturals, each
member `S` of the bracket family `[T | s]` is a condition, and it is at least as strong as `T`. -/
theorem bracket_ge (V : Set (Set ℕ)) (hV : IsPFamily V) (T : ShelahTreeForcing V) (s : Finset ℕ)
    (S : Set ProductTreeNode) (hS : S ∈ bracketFamily T.1 s) :
    ∃ hSc : S ∈ shelahConditions V, T ≤ (⟨S, hSc⟩ : ShelahTreeForcing V) := by
  obtain ⟨η, hη, rfl⟩ := (mem_bracketFamily_iff T.1 s _).1 hS
  have hηT : η ∈ T.1 := (bracket_mem_treeAtLevel.1 hη).1
  have hTc : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ k : ℕ, fbt k T.1 ∈ V := T.2
  obtain ⟨hperf, -, hfbt⟩ := hTc
  obtain ⟨F, hF, hVF⟩ := hV.1
  have key : ∀ A : Set ℕ, A ∈ V ↔ Aᶜ ∉ F := fun A => by
    simp only [hVF, positiveSets, Set.mem_ofPred_eq]
  have hSc : subtreeAt T.1 η ∈ shelahConditions V := by
    show IsPerfectProductTree (subtreeAt T.1 η) ∧ (subtreeAt T.1 η).Nonempty ∧
      ∀ k : ℕ, fbt k (subtreeAt T.1 η) ∈ V
    refine ⟨bracket_subtreeAt_perfect hperf hηT, ⟨η, bracket_mem_subtreeAt.2 ⟨hηT,
      Or.inl (productPreccurlyeq_refl η)⟩⟩, fun k => ?_⟩
    rw [key]
    intro hmem
    have hA : (fbt k T.1)ᶜ ∉ F := (key _).1 (hfbt k)
    have hcof : Set.Ici (η.1 + 2) ∈ F := by
      refine ((isFreeFilter_iff F).1 hF).2 _ ?_
      rw [Set.compl_Ici]
      exact Set.finite_Iio _
    refine hA (Filter.mem_of_superset (Filter.inter_mem hmem hcof) ?_)
    rintro x ⟨hxB, hxI⟩ hxA
    exact hxB (bracket_fbt_subset k (Set.mem_Ici.1 hxI) hxA)
  exact ⟨hSc, (ShelahTreeForcing.le_iff _ _).2 fun _ hν => (bracket_mem_subtreeAt.1 hν).1⟩

end Halbeisen
