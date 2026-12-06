/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.generic_branch: extensions of a condition with a single node at each level

The item observes that, for every condition of Shelah's product tree forcing and every level `n`,
there is a stronger condition whose restriction `T|_n` contains exactly one branch. We read "branch" as
a node of the restriction, since `T|_n` is a set of nodes of the product tree. The forcing is taken for
a P-family `V`, which is the standing hypothesis of the section (restored as `IsPFamily V`, see the
dropped-notions file). The statement uses the glossary's `ShelahTreeForcing V`, its order `≤`, and
`treeAtLevel`.

Two points need attention. First, `T|_0` is empty by definition, so at `n = 0` no condition has a
restriction with exactly one node; the book says "for every `n ∈ ω`" but plainly ignores this degenerate case,
and we assume `0 < n`. For `n ≥ 1`, a condition is a nonempty perfect tree and so has nodes at every level, and
a single node at level `n - 1` determines a single branch below it. Second, the book's sentences after this
observation (that a generic filter determines an infinite sequence `η_G` with `η_G(n) ∈ ^n 2`) are not
formalized: they concern generic filters over a model of ZFC, which is a meta-level claim.

The proof takes the node `x₀` of the condition at level `n - 1` and passes to the nodes that are comparable
with `x₀`. This is again a perfect tree, and its restriction at level `n - 1` is `{x₀}`. Its meta-levels at
and above `n` agree with those of the original condition, so the sets `fbt_k` only grow by sets that are
still in the family, which is upward closed and insensitive to finite changes.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Helpers on the order `≼` of product-tree nodes -/

/-- If `a ≼ b` and `b` has no higher level than `a`, then `b ≼ a`. -/
private lemma gb_pcurly_of_le {a b : ProductTreeNode} (h : productPreccurlyeq a b)
    (hl : b.1 ≤ a.1) : productPreccurlyeq b a :=
  ⟨hl, fun _ hb ha => (h.2 _ ha hb).symm⟩

/-- Two nodes that are `≼`-below each other are equal. -/
private lemma gb_pcurly_antisymm {a b : ProductTreeNode} (h1 : productPreccurlyeq a b)
    (h2 : productPreccurlyeq b a) : a = b := by
  obtain ⟨n, f⟩ := a
  obtain ⟨m, g⟩ := b
  have hnm : n = m := le_antisymm h1.1 h2.1
  subst hnm
  congr 1
  funext l
  exact h1.2 l.1 l.2 l.2

/-- Two nodes that have a common `≼`-upper bound are comparable under `≼`. -/
private lemma gb_comparable_of_common_upper {a b c : ProductTreeNode}
    (ha : productPreccurlyeq a c) (hb : productPreccurlyeq b c) :
    productPreccurlyeq a b ∨ productPreccurlyeq b a := by
  have h1 := ha.1
  have h2 := hb.1
  by_cases hab : a.1 ≤ b.1
  · left
    refine ⟨hab, fun l hl hm => ?_⟩
    exact (ha.2 l hl (by omega)).trans (hb.2 l hm (by omega)).symm
  · right
    refine ⟨by omega, fun l hl hm => ?_⟩
    exact (hb.2 l hl (by omega)).trans (ha.2 l hm (by omega)).symm

/-- In a perfect tree, every node has an extension at a strictly higher level. -/
private lemma gb_exists_higher {T : Set ProductTreeNode} (hP : IsPerfectProductTree T)
    {ν : ProductTreeNode} (hν : ν ∈ T) : ∃ μ ∈ T, ν.1 < μ.1 := by
  obtain ⟨ν1, h1, ν2, _, e1, e2, n1, _⟩ := hP.2 ν hν
  by_contra hcon
  have hle : ∀ μ ∈ T, μ.1 ≤ ν.1 := fun μ hμ => by
    by_contra hlt
    exact hcon ⟨μ, hμ, not_le.mp hlt⟩
  exact n1 (productPreccurlyeq_trans (gb_pcurly_of_le e1 (hle ν1 h1)) e2)

/-- In a perfect tree, every node has extensions at every level above its own. -/
private lemma gb_exists_level {T : Set ProductTreeNode} (hP : IsPerfectProductTree T)
    {ν : ProductTreeNode} (hν : ν ∈ T) (j : ℕ) : ∃ μ ∈ T, j ≤ μ.1 := by
  induction j with
  | zero => exact ⟨ν, hν, Nat.zero_le _⟩
  | succ j ih =>
    obtain ⟨μ, hμ, hjμ⟩ := ih
    obtain ⟨μ', hμ', hlt⟩ := gb_exists_higher hP hμ
    exact ⟨μ', hμ', by omega⟩

/-- The restriction of a node `μ` to the level `j ≤ μ.1`. -/
private def gbRestrict (μ : ProductTreeNode) (j : ℕ) (hj : j ≤ μ.1) : ProductTreeNode :=
  ⟨j, fun l => μ.2 ⟨l.1, by have := l.2; omega⟩⟩

/-- The restriction of `μ` to a lower level is `≼`-below `μ`. -/
private lemma gbRestrict_le (μ : ProductTreeNode) (j : ℕ) (hj : j ≤ μ.1) :
    productPreccurlyeq (gbRestrict μ j hj) μ :=
  ⟨hj, fun _ _ _ => rfl⟩

/-- A perfect tree has a node at level `n - 1` when `0 < n`. -/
private lemma gb_exists_node_at {T : Set ProductTreeNode} (hP : IsPerfectProductTree T)
    (hne : T.Nonempty) (n : ℕ) (hn : 0 < n) :
    ∃ x0 ∈ T, x0.1 + 1 = n := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨μ, hμ, hnμ⟩ := gb_exists_level hP hy (n - 1)
  exact ⟨gbRestrict μ (n - 1) hnμ, hP.1 μ hμ _ (gbRestrict_le μ (n - 1) hnμ),
    by show n - 1 + 1 = n; omega⟩

/-! ### The subtree above a node -/

/-- The subtree of a perfect tree of nodes comparable with `x₀` is again a perfect tree. -/
private lemma gb_subtree_perfect {T : Set ProductTreeNode} {x0 : ProductTreeNode}
    (hP : IsPerfectProductTree T) (hx0 : x0 ∈ T) : IsPerfectProductTree (subtreeAt T x0) := by
  refine ⟨?_, ?_⟩
  · intro η hη ν hνη
    obtain ⟨hηT, hηc⟩ := hη
    refine ⟨hP.1 η hηT ν hνη, ?_⟩
    rcases hηc with h | h
    · exact Or.inl (productPreccurlyeq_trans hνη h)
    · exact gb_comparable_of_common_upper hνη h
  · intro η hη
    obtain ⟨hηT, hηc⟩ := hη
    rcases hηc with h | h
    · obtain ⟨ν, hνT, ν', hν'T, e1, e2, n1, n2⟩ := hP.2 x0 hx0
      exact ⟨ν, ⟨hνT, Or.inr e1⟩, ν', ⟨hν'T, Or.inr e2⟩,
        productPreccurlyeq_trans h e1, productPreccurlyeq_trans h e2, n1, n2⟩
    · obtain ⟨ν, hνT, ν', hν'T, e1, e2, n1, n2⟩ := hP.2 η hηT
      exact ⟨ν, ⟨hνT, Or.inr (productPreccurlyeq_trans h e1)⟩,
        ν', ⟨hν'T, Or.inr (productPreccurlyeq_trans h e2)⟩, e1, e2, n1, n2⟩

/-- Above level `n = x₀.1 + 1`, the meta-level sets of the subtree above `x₀` are those of `T`, so
`fbt_k(T)` restricted to the levels at least `n` is contained in `fbt_k` of the subtree. -/
private lemma gb_fbt_subtree {T : Set ProductTreeNode} {x0 : ProductTreeNode} {n : ℕ}
    (hlev : x0.1 + 1 = n) (k : ℕ) :
    fbt k T ∩ Set.Ici n ⊆ fbt k (subtreeAt T x0) := by
  rintro m ⟨hm, hmn⟩
  rw [Set.mem_Ici] at hmn
  rw [mem_fbt_iff] at hm ⊢
  intro x hx
  obtain ⟨hxS, hxm⟩ := hx
  obtain ⟨hxT, hxc⟩ := hxS
  have hup : productPreccurlyeq x0 x := by
    rcases hxc with h | h
    · exact gb_pcurly_of_le h (by omega)
    · exact h
  have hθ : thetaSet (subtreeAt T x0) x = thetaSet T x := by
    ext t
    simp only [mem_thetaSet_iff, subtreeAt, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨h, _⟩
      exact h
    · intro h
      exact ⟨h, Or.inr (productPreccurlyeq_trans hup (productPreccurlyeq_extendNode x t))⟩
  rw [hθ]
  exact hm x ⟨hxT, hxm⟩

/-! ### The family `V` -/

/-- A free family is closed under supersets. -/
private lemma gb_superset {V : Set (Set ℕ)} (hV : IsFreeFamily V) {A B : Set ℕ}
    (hA : A ∈ V) (hAB : A ⊆ B) : B ∈ V := by
  obtain ⟨F, _, rfl⟩ := hV
  have hA' : Aᶜ ∉ F := hA
  show Bᶜ ∉ F
  intro h
  exact hA' (Filter.mem_of_superset h (Set.compl_subset_compl.2 hAB))

/-- A free family is closed under intersection with a final segment `[n, ∞)`. -/
private lemma gb_inter_Ici {V : Set (Set ℕ)} (hV : IsFreeFamily V) {A : Set ℕ} (hA : A ∈ V)
    (n : ℕ) : A ∩ Set.Ici n ∈ V := by
  obtain ⟨F, hF, rfl⟩ := hV
  have hA' : Aᶜ ∉ F := hA
  show (A ∩ Set.Ici n)ᶜ ∉ F
  intro h
  have hIci : Set.Ici n ∈ F := by
    apply ((isFreeFilter_iff F).1 hF).2
    rw [Set.compl_Ici]
    exact Set.finite_Iio n
  apply hA'
  apply Filter.mem_of_superset (Filter.inter_mem h hIci)
  intro x hx hxA
  exact hx.1 ⟨hxA, hx.2⟩

/-! ### The condition -/

/-- The subtree above a node `x₀` at level `n - 1` is a condition, when `x₀` lies in a condition. -/
private lemma gb_condition {V : Set (Set ℕ)} (hV : IsPFamily V) (T : ShelahTreeForcing V)
    {x0 : ProductTreeNode} {n : ℕ} (hx0 : x0 ∈ T.1) (hlev : x0.1 + 1 = n) :
    subtreeAt T.1 x0 ∈ shelahConditions V := by
  have hT : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ k : ℕ, fbt k T.1 ∈ V := T.2
  obtain ⟨hP, -, hfb⟩ := hT
  show IsPerfectProductTree (subtreeAt T.1 x0) ∧ (subtreeAt T.1 x0).Nonempty ∧
    ∀ k : ℕ, fbt k (subtreeAt T.1 x0) ∈ V
  refine ⟨gb_subtree_perfect hP hx0, ⟨x0, hx0, Or.inl (productPreccurlyeq_refl x0)⟩, fun k => ?_⟩
  exact gb_superset hV.1 (gb_inter_Ici hV.1 (hfb k) n) (gb_fbt_subtree hlev k)

/-- Halbeisen 28.S.generic_branch. For every condition `T` of Shelah's product tree forcing over a
P-family `V`, and every level `n ≥ 1`, there is a condition `T'` stronger than `T` whose restriction
`T'|_n` contains exactly one node. -/
theorem exists_stronger_single_node_at_level (V : Set (Set ℕ)) (hV : IsPFamily V)
    (T : ShelahTreeForcing V) (n : ℕ) (hn : 0 < n) :
    ∃ T' : ShelahTreeForcing V, T ≤ T' ∧ ∃! x, x ∈ treeAtLevel T'.1 n := by
  have hT : IsPerfectProductTree T.1 ∧ T.1.Nonempty ∧ ∀ k : ℕ, fbt k T.1 ∈ V := T.2
  obtain ⟨hP, hne, -⟩ := hT
  obtain ⟨x0, hx0T, hx0level⟩ := gb_exists_node_at hP hne n hn
  have hS : subtreeAt T.1 x0 ∈ shelahConditions V := gb_condition hV T hx0T hx0level
  refine ⟨(⟨subtreeAt T.1 x0, hS⟩ : {S : Set ProductTreeNode // S ∈ shelahConditions V}),
    (ShelahTreeForcing.le_iff _ _).2 (fun _ hν => hν.1), ?_⟩
  refine ⟨x0, ⟨⟨hx0T, Or.inl (productPreccurlyeq_refl x0)⟩, hx0level⟩, ?_⟩
  rintro x ⟨⟨hxT, hxc⟩, hxn⟩
  rcases hxc with h | h
  · exact gb_pcurly_antisymm h (gb_pcurly_of_le h (by omega))
  · exact (gb_pcurly_antisymm h (gb_pcurly_of_le h (by omega))).symm

end Halbeisen
