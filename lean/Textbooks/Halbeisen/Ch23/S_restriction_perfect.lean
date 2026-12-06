/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.S.restriction_perfect: restricting a Sacks condition to one of its nodes

The item records that, for a Sacks condition `T` and a node `s` of `T`, the restriction `T[s]` (the nodes of `T`
comparable with `s`) is again a Sacks condition. The statement is a single claim, proved by an easy direct
argument that is omitted in the book. The glossary's `treeRestriction` does not require `s` to be a node of
`T`, so the book's requirement `s ∈ T` is restored as a quantifier over the nodes of `T`.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The restriction of a tree to the nodes comparable with a node is again a tree: an initial segment of a
node comparable with `s` is comparable with `s` as well. -/
private theorem restriction_isTree {T : Set (List (Fin 2))} (hT : IsTree T) (s : List (Fin 2)) :
    IsTree (treeRestriction T s) := by
  intro t ht k hk
  rw [mem_treeRestriction_iff] at ht ⊢
  obtain ⟨htT, hcmp⟩ := ht
  refine ⟨hT t htT k hk, ?_⟩
  rcases hcmp with h | h
  · exact Or.inl ((List.take_prefix k t).trans h)
  · obtain ⟨u, rfl⟩ := h
    by_cases hks : k ≤ s.length
    · exact Or.inl (by rw [List.take_append_of_le_length hks]; exact List.take_prefix _ _)
    · exact Or.inr (by
        rw [List.prefix_iff_eq_take, List.take_take, min_eq_left (show s.length ≤ k by omega)]
        simp)

/-- The perfectness condition for the restriction to `s`. For a node `t` of the restriction, take the node `x`
of `T` that is `s` when `t` is an initial segment of `s`, and `t` otherwise; `x` extends `s` and is
comparable with `t`. Perfectness of `T` at `x` splits `x` into two branches of `T`, and these branches
restrict to `t` as required. -/
private theorem restriction_isPerfectTree {T : Set (List (Fin 2))} (hTp : IsPerfectTree T)
    {s : List (Fin 2)} (hs : s ∈ T) : IsPerfectTree (treeRestriction T s) := by
  intro t ht
  rw [mem_treeRestriction_iff] at ht
  obtain ⟨htT, hcmp⟩ := ht
  obtain ⟨x, hxT, hsx, htx⟩ : ∃ x ∈ T, s <+: x ∧ t <+: x := by
    rcases hcmp with h | h
    · exact ⟨s, hs, List.prefix_refl s, h⟩
    · exact ⟨t, htT, h, List.prefix_refl t⟩
  obtain ⟨n, hxn, t₀, h₀T, t₁, h₁T, h₀len, h₁len, hne, h₀take, h₁take⟩ := hTp x hxT
  have htlen : t.length ≤ x.length := htx.length_le
  -- every node of `T` whose restriction to the length of `x` is `x` extends `x`
  have hxy : ∀ y : List (Fin 2), y.take x.length = x → x <+: y := fun y hy => by
    rw [← hy]
    exact List.take_prefix _ _
  have hmem : ∀ y ∈ T, y.take x.length = x → y ∈ treeRestriction T s := fun y hyT hy =>
    (mem_treeRestriction_iff T s y).mpr ⟨hyT, Or.inr (hsx.trans (hxy y hy))⟩
  have htake : ∀ y : List (Fin 2), y.take x.length = x → y.take t.length = t := by
    intro y hy
    calc y.take t.length = (y.take x.length).take t.length := by
          rw [List.take_take, min_eq_left htlen]
      _ = x.take t.length := by rw [hy]
      _ = t := (List.prefix_iff_eq_take.mp htx).symm
  exact ⟨n, lt_of_le_of_lt htlen hxn, t₀, hmem t₀ h₀T h₀take, t₁, hmem t₁ h₁T h₁take, h₀len, h₁len,
    hne, htake t₀ h₀take, htake t₁ h₁take⟩

/-- Halbeisen 23.S.restriction_perfect. For a Sacks condition `T` and each node `s` of `T`, the restriction
`T[s]` is again a Sacks condition. -/
theorem restriction_isSacksCondition {T : Set (List (Fin 2))} (hT : IsSacksCondition T) :
    ∀ s ∈ T, treeRestriction T s ∈ sacksConditions := by
  intro s hs
  obtain ⟨hTree, hper, _⟩ := (isSacksCondition_iff T).mp hT
  rw [mem_sacksConditions_iff, isSacksCondition_iff]
  exact ⟨restriction_isTree hTree s, restriction_isPerfectTree hper hs, ⟨s, (mem_treeRestriction_iff T s s).mpr
    ⟨hs, Or.inl (List.prefix_refl s)⟩⟩⟩

end Halbeisen
