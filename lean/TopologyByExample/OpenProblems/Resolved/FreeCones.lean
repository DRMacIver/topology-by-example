/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenFreeTree

/-!
# Branches and pairs of cones of a free Souslin tree

A maximal branch of a free tree of functions has countable length. Every set of pairs of nodes has
a countable subset which captures the same pairs of maximal branches among those which differ
below a fixed level. This is the combinatorial form of the statement that the product of two
disjoint cones of the space of maximal branches is hereditarily Lindelöf.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

variable {f : Ω₁ → Row}

theorem InTree.congr {α : Ω₁} {x y : Ω₁ → ℤ} (h : InTree f α x) (hx : Agree α x y) :
    InTree f α y := by
  obtain ⟨m, hm⟩ := h
  exact ⟨m, hx.symm.trans hm⟩

theorem inTree_row (α : Ω₁) (n : ℕ) : InTree f α (f α n) := ⟨n, fun _ _ => rfl⟩

theorem On.inTree {u : Node} {x : Ω₁ → ℤ} (h : On f u x) : InTree f u.1 x := ⟨u.2, h⟩

theorem Free.mono (hf : Free f) {α β : Ω₁} {x : Ω₁ → ℤ} (h : InTree f α x) (hβ : β ≤ α) :
    InTree f β x := by
  rcases hβ.eq_or_lt with rfl | hβ
  · exact h
  · obtain ⟨m, hm⟩ := h
    exact (hf.initial α m β hβ).congr (Agree.mono hm hβ.le).symm

/-- Every node lies on a function which belongs to the tree at a given level. -/
theorem Free.exists_inTree (hf : Free f) (u : Node) (α : Ω₁) : ∃ x, InTree f α x ∧ On f u x := by
  rcases le_or_gt α u.1 with h | h
  · exact ⟨f u.1 u.2, hf.mono (inTree_row _ _) h, fun _ _ => rfl⟩
  · obtain ⟨n, hn⟩ := hf.extend α u.1 h u.2
    exact ⟨f α n, inTree_row _ _, hn⟩

/-- A set of nodes is reflected at arbitrarily high levels. -/
theorem Free.reflect_one (hf : Free f) (𝒱 : Set Node) (α₀ : Ω₁) : ∃ α > α₀, ∀ y, InTree f α y →
    ∀ b ∈ 𝒱, On f b y → ∃ b' ∈ 𝒱, b'.1 < α ∧ On f b' y := by
  obtain ⟨α, hα, h⟩ := hf.reflect {p | p.2 ∈ 𝒱} α₀
  refine ⟨α, hα, fun y hy b hb hby => ?_⟩
  obtain ⟨m, hm⟩ := hf.mono hy hα.le
  obtain ⟨α', n, h1, h2, h3⟩ := hf.split α₀ m (y α₀ + 1)
  obtain ⟨x, hx, hx'⟩ := hf.exists_inTree (α', n) α
  have hxy : ¬ Agree α x y := fun H => by
    have h4 : x α₀ = f α' n α₀ := hx' α₀ h1
    have h5 := H α₀ hα
    lia
  obtain ⟨k, hk⟩ := hf.mono hx hα.le
  obtain ⟨q, hq, h4, h5, h6⟩ := h x y hx hy hxy ((α₀, k), b) hb hk hby
  exact ⟨q.2, hq, h4.2, h6⟩

/-- No function belongs to the tree at all levels. -/
theorem Free.exists_not_inTree (hf : Free f) (x : Ω₁ → ℤ) : ∃ α, ¬ InTree f α x := by
  by_contra! H
  obtain ⟨α, -, h⟩ := hf.reflect_one {b | ¬ On f b x} (Classical.arbitrary Ω₁)
  obtain ⟨m, hm⟩ := H α
  obtain ⟨α', n, h1, h2, h3⟩ := hf.split α m (x α + 1)
  have h4 : InTree f α (f α' n) := hf.mono (inTree_row _ _) h1.le
  obtain ⟨b, hb, hbα, hby⟩ := h _ h4 (α', n)
    (fun h5 => by have : x α = f α' n α := h5 α h1; lia) fun _ _ => rfl
  exact hb fun γ hγ => (hm γ (hγ.trans hbα)).trans ((h2 γ (hγ.trans hbα)).symm.trans (hby γ hγ))

/-- A maximal branch, continued by zeros. -/
@[expose] def IsBranch (f : Ω₁ → Row) (x : Ω₁ → ℤ) : Prop :=
  ∃ l, ¬ InTree f l x ∧ (∀ ξ < l, InTree f ξ x) ∧ ∀ γ ≥ l, x γ = 0

/-- Every node lies on a maximal branch. -/
theorem Free.exists_isBranch (hf : Free f) (u : Node) : ∃ x, IsBranch f x ∧ On f u x := by
  classical
  obtain ⟨l, hl, hmin⟩ := (wellFounded_lt (α := Ω₁)).has_min {α | ¬ InTree f α (f u.1 u.2)}
    (hf.exists_not_inTree _)
  have h1 : u.1 < l := not_le.mp fun h => hl (hf.mono (inTree_row _ _) h)
  let x : Ω₁ → ℤ := fun γ => if γ < l then f u.1 u.2 γ else 0
  have hx : Agree l x (f u.1 u.2) := fun γ hγ => ite_eq_left hγ
  refine ⟨x, ⟨l, fun h => hl (h.congr hx), fun ξ hξ => ?_, fun γ hγ => ite_eq_right hγ.not_gt⟩,
    hx.mono h1.le⟩
  exact (not_not.mp fun h => hmin ξ h hξ : InTree f ξ (f u.1 u.2)).congr (hx.mono hξ.le).symm

/-- A maximal branch has no last level. -/
theorem Free.exists_gt (hf : Free f) {x : Ω₁ → ℤ} {ξ : Ω₁} (h : InTree f ξ x) :
    ∃ α > ξ, InTree f α x := by
  obtain ⟨m, hm⟩ := h
  obtain ⟨α, n, h1, h2, h3⟩ := hf.split ξ m (x ξ)
  obtain ⟨β, hβ⟩ := exists_covBy_of_wellFoundedLT (not_isMax_iff.mpr ⟨α, h1⟩)
  refine ⟨β, hβ.lt, (hf.mono (inTree_row α n) (not_lt.mp fun h => hβ.2 h1 h)).congr
    fun γ hγ => ?_⟩
  rcases (not_lt.mp fun h => hβ.2 h hγ : γ ≤ ξ).eq_or_lt with rfl | h
  · exact h3
  · exact (h2 γ h).trans (hm γ h).symm

/-- Two different maximal branches split at a level which belongs to both. -/
theorem exists_split {x y : Ω₁ → ℤ} (hx : IsBranch f x) (hy : IsBranch f y) (h : x ≠ y) :
    ∃ δ, Agree δ x y ∧ x δ ≠ y δ ∧ InTree f δ x := by
  obtain ⟨δ, hδ, hmin⟩ := (wellFounded_lt (α := Ω₁)).has_min {γ | x γ ≠ y γ}
    (Function.ne_iff.mp h)
  have h1 : Agree δ x y := fun γ hγ => not_not.mp fun h' => hmin γ h' hγ
  refine ⟨δ, h1, hδ, ?_⟩
  obtain ⟨l, h2, h3, h4⟩ := hx
  obtain ⟨l', h2', h3', h4'⟩ := hy
  by_contra hn
  have h5 : l ≤ δ := not_lt.mp fun h' => hn (h3 δ h')
  have h6 : l' ≤ l := not_lt.mp fun h' => h2 ((h3' l h').congr (h1.mono h5).symm)
  exact hδ ((h4 δ h5).trans (h4' δ (h6.trans h5)).symm)

private theorem countable_below (t : Ω₁) : {u : Node | u.1 < t}.Countable := by
  refine ((to_countable (Iio t)).prod (countable_univ (α := ℕ))).mono ?_
  exact fun u hu => ⟨hu, mem_univ _⟩

/-- A set of nodes has a countable subset which captures the same functions. -/
theorem Free.exists_countable_one (hf : Free f) (𝒱 : Set Node) : ∃ 𝒲 ⊆ 𝒱, 𝒲.Countable ∧
    ∀ x, ∀ b ∈ 𝒱, On f b x → ∃ b' ∈ 𝒲, On f b' x := by
  obtain ⟨α, -, h⟩ := hf.reflect_one 𝒱 (Classical.arbitrary Ω₁)
  refine ⟨{b ∈ 𝒱 | b.1 < α}, sep_subset _ _, (countable_below α).mono fun b hb => hb.2,
    fun x b hb hx => ?_⟩
  by_cases hα : InTree f α x
  · obtain ⟨b', h1, h2, h3⟩ := h x hα b hb hx
    exact ⟨b', ⟨h1, h2⟩, h3⟩
  · exact ⟨b, ⟨hb, not_le.mp fun h' => hα (hf.mono hx.inTree h')⟩, hx⟩

/-- A set of pairs of nodes has a countable subset which captures the same pairs of functions
among those which differ below a fixed level. -/
theorem Free.exists_countable_two (hf : Free f) (𝒰 : Set (Node × Node)) (β : Ω₁) :
    ∃ 𝒲 ⊆ 𝒰, 𝒲.Countable ∧ ∀ x y, ¬ Agree β x y → ∀ p ∈ 𝒰, On f p.1 x → On f p.2 y →
      ∃ q ∈ 𝒲, On f q.1 x ∧ On f q.2 y := by
  obtain ⟨α, hα, h⟩ := hf.reflect 𝒰 β
  choose A hA hAc hA' using fun a => hf.exists_countable_one {b | (a, b) ∈ 𝒰}
  choose B hB hBc hB' using fun b => hf.exists_countable_one {a | (a, b) ∈ 𝒰}
  have hN := countable_below α
  refine ⟨{q ∈ 𝒰 | q.1.1 < α ∧ q.2.1 < α} ∪ ((⋃ a ∈ {u : Node | u.1 < α}, Prod.mk a '' A a) ∪
    ⋃ b ∈ {u : Node | u.1 < α}, (fun a => (a, b)) '' B b), ?_, ?_, ?_⟩
  · refine union_subset (sep_subset _ _) (union_subset ?_ ?_)
    · refine iUnion₂_subset fun a _ => ?_
      rintro _ ⟨b, hb, rfl⟩
      exact hA a hb
    · refine iUnion₂_subset fun b _ => ?_
      rintro _ ⟨a, ha, rfl⟩
      exact hB b ha
  · refine .union ((hN.prod hN).mono fun q hq => hq.2) (.union ?_ ?_)
    · exact hN.biUnion fun a _ => (hAc a).image _
    · exact hN.biUnion fun b _ => (hBc b).image _
  · rintro x y hxy ⟨a, b⟩ hp ha hb
    by_cases hx : InTree f α x
    · by_cases hy : InTree f α y
      · obtain ⟨q, h1, h2, h3⟩ := h x y hx hy (fun H => hxy (H.mono hα.le)) _ hp ha hb
        exact ⟨q, .inl ⟨h1, h2⟩, h3⟩
      · have h1 : b.1 < α := not_le.mp fun h' => hy (hf.mono hb.inTree h')
        obtain ⟨a', h2, h3⟩ := hB' b x a hp ha
        exact ⟨(a', b), .inr (.inr (mem_biUnion (x := b) h1 ⟨a', h2, rfl⟩)), h3, hb⟩
    · have h1 : a.1 < α := not_le.mp fun h' => hx (hf.mono ha.inTree h')
      obtain ⟨b', h2, h3⟩ := hA' a y b hp hb
      exact ⟨(a, b'), .inr (.inl (mem_biUnion (x := a) h1 ⟨b', h2, rfl⟩)), ha, h3⟩

end TopologyByExample.OpenProblems.Resolved.FreeTree
